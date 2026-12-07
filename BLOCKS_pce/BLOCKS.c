/*
 * ============================================================================
 *  PCE / TurboGrafx-16 BLOCKS (Written in C for HuC)
 * ============================================================================
 *  Compile with HuC:
 *      huc blocks.c
 *  Output:
 *      blocks.pce  (Playable in PCE_Emulator.exe / 65C02_IDE / Mesen / real HW)
 *
 *  Controls:
 *      D-Pad Left / Right : Move piece (with DAS auto-repeat)
 *      D-Pad Down         : Soft drop (+1 pt per row)
 *      D-Pad Up           : Hard drop (+2 pts per row)
 *      Button I (Z / J)   : Rotate clockwise (with wall-kick)
 *      Button II (X / K)  : Rotate counter-clockwise (with wall-kick)
 *      RUN (Enter)        : Start / Pause / Restart
 * ============================================================================
 */

#include <huc.h>

/* Playfield dimensions */
#define BOARD_W      10
#define BOARD_H      20
#define BOARD_X      6     /* BAT X offset (tiles) */
#define BOARD_Y      4     /* BAT Y offset (tiles) */

/* Custom tile VRAM addresses (tile_id = vram_addr >> 4) */
#define VRAM_TILE_BLOCK   0x1000  /* Tile 0x100: beveled Blocks tile */
#define VRAM_TILE_BORDER  0x1010  /* Tile 0x101: playfield border brick */
#define VRAM_TILE_EMPTY   0x1020  /* Tile 0x102: subtle dark grid dot */
#define TILE_BLOCK        0x0100
#define TILE_BORDER       0x0101
#define TILE_EMPTY        0x0102

/* HuC6280 PSG Hardware I/O Registers (mapped at $0800 in HuC) */
#define PSG_CH_SELECT  *((unsigned char *)0x0800)
#define PSG_MAIN_VOL   *((unsigned char *)0x0801)
#define PSG_FREQ_LO    *((unsigned char *)0x0802)
#define PSG_FREQ_HI    *((unsigned char *)0x0803)
#define PSG_CTRL       *((unsigned char *)0x0804)
#define PSG_BAL        *((unsigned char *)0x0805)
#define PSG_DATA       *((unsigned char *)0x0806)

/* ----------------------------------------------------------------------------
 * 8x8 4bpp PC Engine Planar Tile Data (16 words = 32 bytes per tile)
 * Format: 8 rows of plane0+plane1 (words 0..7), then plane2+plane3 (words 8..15)
 * ---------------------------------------------------------------------------- */

/* Beveled Blocks Tile: uses color 1 (highlight), color 2 (main), color 3 (shadow) */
const int tile_block[16] = {
    /* Planes 0 & 1 (low bytes = plane 0, high bytes = plane 1) */
    0x00FF, 0x7E81, 0x7E81, 0x7E81, 0x7E81, 0x7E81, 0x7E81, 0xFF00,
    /* Planes 2 & 3 */
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
};

/* Playfield Border Tile: uses color 1, 2, 3 of palette 8 */
const int tile_border[16] = {
    0x00FF, 0x7F80, 0x6D92, 0x7F80, 0x00FF, 0xF708, 0xB649, 0xFF00,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
};

/* Subtle Empty Grid Dot: uses color 1 of palette 8 */
const int tile_empty[16] = {
    0x0000, 0x0000, 0x0000, 0x0008, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
};

/* ----------------------------------------------------------------------------
 * 7 Tetrominoes x 4 Rotations (each 16-bit bitmask = 4x4 grid, MSB = top-left)
 * ---------------------------------------------------------------------------- */
const int shapes[7][4] = {
    /* 0: I */
    { 0x0F00, 0x2222, 0x00F0, 0x4444 },
    /* 1: O */
    { 0x6600, 0x6600, 0x6600, 0x6600 },
    /* 2: T */
    { 0x4E00, 0x4640, 0x0E40, 0x4C40 },
    /* 3: S */
    { 0x6C00, 0x4620, 0x06C0, 0x8C40 },
    /* 4: Z */
    { 0xC600, 0x2640, 0x0C60, 0x4C80 },
    /* 5: J */
    { 0x8E00, 0x6440, 0x0E20, 0x44C0 },
    /* 6: L */
    { 0x2E00, 0x4460, 0x0E80, 0xC440 }
};

/* Drop speed table (frames per 1-row gravity step) by level */
const unsigned char gravity_table[16] = {
    48, 43, 38, 33, 28, 23, 18, 13, 8, 6, 5, 5, 4, 4, 3, 2
};

/* ----------------------------------------------------------------------------
 * Global Game State
 * ---------------------------------------------------------------------------- */
unsigned char board[BOARD_H][BOARD_W];

int cur_type, cur_rot, cur_x, cur_y;
int next_type;
int score, high_score, lines, level;
int gravity_timer;
int das_dir, das_timer;
int game_state; /* 0 = title, 1 = playing, 2 = paused, 3 = game over */
int rng_seed;
int sfx_timer;
int sfx_req_freq;
int sfx_req_frames;
int bgm_pos;
int bgm_tick;
int bgm_env;

/* Korobeiniki (Blocks Theme) Note Period Table (HuC6280 3.58MHz / 32 / Hz)
 * 0=REST, 1=A4, 2=B4, 3=C5, 4=D5, 5=E5, 6=F5, 7=G5, 8=A5, 9=E4, 10=G#4,
 * 11=E2, 12=A2, 13=B2, 14=C3, 15=D3 */
const int bgm_periods[16] = {
    0, 254, 226, 214, 190, 170, 160, 143, 127, 339, 269,
    1357, 1017, 906, 855, 762
};

/* Packed (note_index << 4) | duration_in_8th_notes (38 steps loop) */
const unsigned char bgm_mel[38] = {
    /* Part A */
    0x52, 0x21, 0x31, 0x42, 0x31, 0x21, 0x12, 0x11, 0x31, 0x52, 0x41, 0x31,
    0x23, 0x31, 0x42, 0x52, 0x32, 0x12, 0x14,
    /* Part B */
    0x43, 0x61, 0x82, 0x71, 0x61, 0x53, 0x31, 0x52, 0x41, 0x31,
    0x22, 0x21, 0x31, 0x42, 0x52, 0x32, 0x12, 0x14
};

const unsigned char bgm_bass[38] = {
    /* Part A bass (E2 / A2 / B2 / C3) */
    0xB2, 0xB1, 0xB1, 0xB2, 0xB1, 0xB1, 0xC2, 0xC1, 0xC1, 0xC2, 0xC1, 0xC1,
    0xD3, 0xD1, 0xB2, 0xB2, 0xC2, 0xC2, 0xC4,
    /* Part B bass (D3 / C3 / B2 / A2) */
    0xF3, 0xF1, 0xF2, 0xF1, 0xF1, 0xE3, 0xE1, 0xE2, 0xE1, 0xE1,
    0xD2, 0xD1, 0xD1, 0xB2, 0xB2, 0xC2, 0xC2, 0xC4
};

/* ----------------------------------------------------------------------------
 * Simple 16-bit PRNG (Galois LFSR)
 * ---------------------------------------------------------------------------- */
int next_rand(void)
{
    int bit;
    bit = ((rng_seed >> 0) ^ (rng_seed >> 2) ^ (rng_seed >> 3) ^ (rng_seed >> 5)) & 1;
    rng_seed = ((rng_seed >> 1) & 0x7FFF) | (bit << 15);
    if (rng_seed == 0) rng_seed = 0xACE1;
    return rng_seed & 0x7FFF;
}

int pick_piece(void)
{
    return next_rand() % 7;
}

/* ----------------------------------------------------------------------------
 * PSG Sound Effects (Channel 0 square wave)
 * ---------------------------------------------------------------------------- */
void init_psg(void)
{
    int i;
    PSG_MAIN_VOL = 0xFF;

    /* Channel 0: SFX (50% square wave) */
    PSG_CH_SELECT = 0;
    PSG_CTRL = 0x00;
    PSG_BAL = 0xFF;
    PSG_CTRL = 0x40;
    PSG_CTRL = 0x00;
    for (i = 0; i < 16; i++) PSG_DATA = 0x1A;
    for (i = 0; i < 16; i++) PSG_DATA = 0x04;

    /* Channel 1: BGM Lead (25% bright pulse wave) */
    PSG_CH_SELECT = 1;
    PSG_CTRL = 0x00;
    PSG_BAL = 0xFA;
    PSG_CTRL = 0x40;
    PSG_CTRL = 0x00;
    for (i = 0; i < 8; i++)  PSG_DATA = 0x1C;
    for (i = 0; i < 24; i++) PSG_DATA = 0x04;

    /* Channel 2: BGM Bass (50% warm wave) */
    PSG_CH_SELECT = 2;
    PSG_CTRL = 0x00;
    PSG_BAL = 0xAF;
    PSG_CTRL = 0x40;
    PSG_CTRL = 0x00;
    for (i = 0; i < 16; i++) PSG_DATA = 0x18;
    for (i = 0; i < 16; i++) PSG_DATA = 0x08;

    sfx_timer = 0;
    sfx_req_frames = 0;
    bgm_pos = 0;
    bgm_tick = 0;
    bgm_env = 0;
    poke(0x206C, 1); /* Enable 60Hz IRQ1 BGM/SFX driver */
}

void silence_bgm(void)
{
    PSG_CH_SELECT = 1;
    PSG_CTRL = 0x00;
    PSG_CH_SELECT = 2;
    PSG_CTRL = 0x00;
}

void update_bgm(void)
{
    int m_byte, b_byte, m_idx, b_idx, dur, freq, vol;

    if (game_state != 1) {
        silence_bgm();
        return;
    }

    if (bgm_tick <= 0) {
        m_byte = bgm_mel[bgm_pos];
        b_byte = bgm_bass[bgm_pos];
        m_idx = (m_byte >> 4) & 0x0F;
        b_idx = (b_byte >> 4) & 0x0F;
        dur = m_byte & 0x0F;
        bgm_tick = dur * 10; /* ~180 BPM eighth-note tempo */
        bgm_env = 24;

        /* Play Melody on Channel 1 */
        PSG_CH_SELECT = 1;
        freq = bgm_periods[m_idx];
        if (freq > 0) {
            PSG_FREQ_LO = freq & 0xFF;
            PSG_FREQ_HI = (freq >> 8) & 0x0F;
            PSG_BAL = 0xFA;
            PSG_CTRL = 0x98;
        } else {
            PSG_CTRL = 0x00;
        }

        /* Play Bass on Channel 2 */
        PSG_CH_SELECT = 2;
        freq = bgm_periods[b_idx];
        if (freq > 0) {
            PSG_FREQ_LO = freq & 0xFF;
            PSG_FREQ_HI = (freq >> 8) & 0x0F;
            PSG_BAL = 0xAF;
            PSG_CTRL = 0x94;
        } else {
            PSG_CTRL = 0x00;
        }

        bgm_pos++;
        if (bgm_pos >= 37) bgm_pos = 0;
    } else {
        bgm_tick--;
        /* Gentle staccato envelope decay */
        if ((bgm_tick & 3) == 0 && bgm_env > 14) {
            bgm_env--;
            PSG_CH_SELECT = 1;
            vol = 0x80 | bgm_env;
            PSG_CTRL = vol;
        }
        if (bgm_tick == 1) {
            PSG_CH_SELECT = 1;
            PSG_CTRL = 0x00;
        }
    }
}

void play_sfx(int freq, int frames)
{
    sfx_req_freq = freq;
    sfx_req_frames = frames;
}

void update_sfx(void)
{
    if (sfx_req_frames > 0) {
        PSG_CH_SELECT = 0;
        PSG_FREQ_LO = sfx_req_freq & 0xFF;
        PSG_FREQ_HI = (sfx_req_freq >> 8) & 0x0F;
        PSG_BAL = 0xFF;
        PSG_CTRL = 0x98; /* Enable + volume 24 */
        sfx_timer = sfx_req_frames;
        sfx_req_frames = 0;
    } else if (sfx_timer > 0) {
        sfx_timer--;
        if (sfx_timer == 0) {
            PSG_CH_SELECT = 0;
            PSG_CTRL = 0x00;
        }
    }
}

/* ----------------------------------------------------------------------------
 * Palette & Tile Setup
 * ---------------------------------------------------------------------------- */
void set_piece_pal(int pal, int r, int g, int b)
{
    int base;
    int hr, hg, hb;
    int sr, sg, sb;

    base = pal * 16;
    hr = (r + 2 > 7) ? 7 : r + 2;
    hg = (g + 2 > 7) ? 7 : g + 2;
    hb = (b + 2 > 7) ? 7 : b + 2;

    sr = (r >= 2) ? r - 2 : 0;
    sg = (g >= 2) ? g - 2 : 0;
    sb = (b >= 2) ? b - 2 : 0;

    set_color_rgb(base + 0, 0, 0, 1);
    set_color_rgb(base + 1, hr, hg, hb); /* Highlight */
    set_color_rgb(base + 2, r, g, b);    /* Main body */
    set_color_rgb(base + 3, sr, sg, sb); /* Shadow */
}

void init_graphics(void)
{
    disp_off();

    /* Font for HUD text (Palette 0) */
    load_default_font();
    set_font_pal(0);
    set_color_rgb(0, 0, 0, 1);  /* Deep navy background */
    set_color_rgb(1, 7, 7, 7);  /* White text */
    set_color_rgb(2, 4, 4, 5);

    /* Load custom 8x8 tiles into VRAM */
    load_vram(VRAM_TILE_BLOCK,  tile_block,  16);
    load_vram(VRAM_TILE_BORDER, tile_border, 16);
    load_vram(VRAM_TILE_EMPTY,  tile_empty,  16);

    /* Palettes 1..7 for the 7 Tetrominoes */
    set_piece_pal(1, 0, 6, 7); /* I: Cyan */
    set_piece_pal(2, 7, 6, 0); /* O: Yellow */
    set_piece_pal(3, 5, 1, 7); /* T: Purple */
    set_piece_pal(4, 1, 7, 1); /* S: Green */
    set_piece_pal(5, 7, 1, 1); /* Z: Red */
    set_piece_pal(6, 1, 3, 7); /* J: Blue */
    set_piece_pal(7, 7, 4, 0); /* L: Orange */

    /* Palette 8: Border & Empty Grid */
    set_color_rgb(8 * 16 + 0, 0, 0, 1);
    set_color_rgb(8 * 16 + 1, 2, 2, 4); /* Grid dot / border highlight */
    set_color_rgb(8 * 16 + 2, 4, 4, 5); /* Border body */
    set_color_rgb(8 * 16 + 3, 2, 2, 3); /* Border shadow */

    disp_on();
}

/* Write a single BAT tile word at screen tile (x, y) */
void draw_bat_tile(int x, int y, int tile_id, int pal)
{
    int word;
    int addr;
    word = (pal << 12) | (tile_id & 0x0FFF);
    addr = (y << 5) + x;
    load_vram(addr, &word, 1);
}

/* ----------------------------------------------------------------------------
 * Piece Collision & Board Helpers
 * ---------------------------------------------------------------------------- */
int check_collision(int type, int rot, int px, int py)
{
    int mask;
    int r, c, bx, by;

    mask = shapes[type][rot];
    for (r = 0; r < 4; r++) {
        for (c = 0; c < 4; c++) {
            if (mask & (0x8000 >> (r * 4 + c))) {
                bx = px + c;
                by = py + r;
                if (bx < 0 || bx >= BOARD_W || by >= BOARD_H) {
                    return 1;
                }
                if (by >= 0 && board[by][bx] != 0) {
                    return 1;
                }
            }
        }
    }
    return 0;
}

void lock_piece(void)
{
    int mask;
    int r, c, bx, by;

    mask = shapes[cur_type][cur_rot];
    for (r = 0; r < 4; r++) {
        for (c = 0; c < 4; c++) {
            if (mask & (0x8000 >> (r * 4 + c))) {
                bx = cur_x + c;
                by = cur_y + r;
                if (by >= 0 && by < BOARD_H && bx >= 0 && bx < BOARD_W) {
                    board[by][bx] = cur_type + 1;
                }
            }
        }
    }
}

int clear_lines(void)
{
    int y, x, yy, full, cleared;
    cleared = 0;

    for (y = BOARD_H - 1; y >= 0; y--) {
        full = 1;
        for (x = 0; x < BOARD_W; x++) {
            if (board[y][x] == 0) {
                full = 0;
                break;
            }
        }
        if (full) {
            cleared++;
            for (yy = y; yy > 0; yy--) {
                for (x = 0; x < BOARD_W; x++) {
                    board[yy][x] = board[yy - 1][x];
                }
            }
            for (x = 0; x < BOARD_W; x++) {
                board[0][x] = 0;
            }
            y++; /* Re-check this row after shifting down */
        }
    }
    return cleared;
}

/* ----------------------------------------------------------------------------
 * Rendering
 * ---------------------------------------------------------------------------- */
void draw_frame_border(void)
{
    int x, y;
    for (y = 0; y < BOARD_H + 2; y++) {
        draw_bat_tile(BOARD_X - 1, BOARD_Y - 1 + y, TILE_BORDER, 8);
        draw_bat_tile(BOARD_X + BOARD_W, BOARD_Y - 1 + y, TILE_BORDER, 8);
    }
    for (x = 0; x < BOARD_W; x++) {
        draw_bat_tile(BOARD_X + x, BOARD_Y - 1, TILE_BORDER, 8);
        draw_bat_tile(BOARD_X + x, BOARD_Y + BOARD_H, TILE_BORDER, 8);
    }

    put_string("PCE BLOCKS", 19, 3);
    put_string("NEXT", 20, 6);
    put_string("SCORE", 20, 13);
    put_string("LINES", 20, 17);
    put_string("LEVEL", 20, 21);
}

void draw_board_and_piece(void)
{
    int x, y, r, c, mask, cell;

    /* Draw settled board */
    for (y = 0; y < BOARD_H; y++) {
        for (x = 0; x < BOARD_W; x++) {
            cell = board[y][x];
            if (cell != 0) {
                draw_bat_tile(BOARD_X + x, BOARD_Y + y, TILE_BLOCK, cell);
            } else {
                draw_bat_tile(BOARD_X + x, BOARD_Y + y, TILE_EMPTY, 8);
            }
        }
    }

    /* Draw active falling piece */
    if (game_state == 1) {
        mask = shapes[cur_type][cur_rot];
        for (r = 0; r < 4; r++) {
            for (c = 0; c < 4; c++) {
                if (mask & (0x8000 >> (r * 4 + c))) {
                    y = cur_y + r;
                    x = cur_x + c;
                    if (y >= 0 && y < BOARD_H && x >= 0 && x < BOARD_W) {
                        draw_bat_tile(BOARD_X + x, BOARD_Y + y, TILE_BLOCK, cur_type + 1);
                    }
                }
            }
        }
    }
}

void draw_next_piece(void)
{
    int r, c, mask;
    mask = shapes[next_type][0];
    for (r = 0; r < 4; r++) {
        for (c = 0; c < 4; c++) {
            if (mask & (0x8000 >> (r * 4 + c))) {
                draw_bat_tile(20 + c, 8 + r, TILE_BLOCK, next_type + 1);
            } else {
                draw_bat_tile(20 + c, 8 + r, TILE_EMPTY, 8);
            }
        }
    }
}

void draw_hud(void)
{
    put_number(score, 6, 20, 14);
    put_number(lines, 4, 20, 18);
    put_number(level + 1, 2, 20, 22);
}

/* ----------------------------------------------------------------------------
 * Game Flow
 * ---------------------------------------------------------------------------- */
void spawn_piece(void)
{
    cur_type = next_type;
    next_type = pick_piece();
    cur_rot = 0;
    cur_x = 3;
    cur_y = 0;
    gravity_timer = 0;

    draw_next_piece();

    if (check_collision(cur_type, cur_rot, cur_x, cur_y)) {
        game_state = 3; /* Game Over */
        play_sfx(0x0380, 30);
        put_string("GAME OVER!", BOARD_X, BOARD_Y + 9);
        put_string("PRESS RUN ", BOARD_X, BOARD_Y + 11);
    }
}

void start_new_game(void)
{
    int y, x;
    for (y = 0; y < BOARD_H; y++) {
        for (x = 0; x < BOARD_W; x++) {
            board[y][x] = 0;
        }
    }
    score = 0;
    lines = 0;
    level = 0;
    das_dir = 0;
    das_timer = 0;
    game_state = 1;

    next_type = pick_piece();
    draw_frame_border();
    spawn_piece();
    draw_board_and_piece();
    draw_hud();
    play_sfx(0x00F0, 8);
}

void try_rotate(int dir)
{
    int new_rot;
    int kicks[5];
    int k, kx;

    new_rot = (cur_rot + dir) & 3;
    kicks[0] = 0;
    kicks[1] = -1;
    kicks[2] = 1;
    kicks[3] = -2;
    kicks[4] = 2;

    for (k = 0; k < 5; k++) {
        kx = cur_x + kicks[k];
        if (!check_collision(cur_type, new_rot, kx, cur_y)) {
            cur_rot = new_rot;
            cur_x = kx;
            play_sfx(0x0110, 3);
            return;
        }
    }
}

void step_lock_and_clear(void)
{
    int cleared, pts;
    lock_piece();
    cleared = clear_lines();
    if (cleared > 0) {
        lines += cleared;
        if (cleared == 1) pts = 40;
        else if (cleared == 2) pts = 100;
        else if (cleared == 3) pts = 300;
        else pts = 1200;
        score += pts * (level + 1);
        if (score > high_score) high_score = score;
        level = lines / 10;
        if (level > 15) level = 15;
        play_sfx(cleared == 4 ? 0x0070 : 0x00B0, 12);
    } else {
        play_sfx(0x0220, 4);
    }
    spawn_piece();
    draw_hud();
}

void update_gameplay(void)
{
    int pad, trg;
    int speed, dirty;

    pad = joy(0);
    trg = joytrg(0);
    dirty = 0;

    if (trg & JOY_STRT) {
        game_state = 2;
        put_string("  PAUSED  ", BOARD_X, BOARD_Y + 9);
        return;
    }

    /* Horizontal movement with DAS */
    if (trg & JOY_LEFT) {
        if (!check_collision(cur_type, cur_rot, cur_x - 1, cur_y)) {
            cur_x--;
            dirty = 1;
            play_sfx(0x0180, 2);
        }
        das_dir = -1;
        das_timer = 14;
    } else if (trg & JOY_RGHT) {
        if (!check_collision(cur_type, cur_rot, cur_x + 1, cur_y)) {
            cur_x++;
            dirty = 1;
            play_sfx(0x0180, 2);
        }
        das_dir = 1;
        das_timer = 14;
    } else if ((pad & JOY_LEFT) && das_dir == -1) {
        das_timer--;
        if (das_timer <= 0) {
            das_timer = 4;
            if (!check_collision(cur_type, cur_rot, cur_x - 1, cur_y)) {
                cur_x--;
                dirty = 1;
            }
        }
    } else if ((pad & JOY_RGHT) && das_dir == 1) {
        das_timer--;
        if (das_timer <= 0) {
            das_timer = 4;
            if (!check_collision(cur_type, cur_rot, cur_x + 1, cur_y)) {
                cur_x++;
                dirty = 1;
            }
        }
    } else {
        das_dir = 0;
    }

    /* Rotation */
    if (trg & JOY_A) {
        try_rotate(1);
        dirty = 1;
    }
    if (trg & JOY_B) {
        try_rotate(3);
        dirty = 1;
    }

    /* Hard Drop (UP) */
    if (trg & JOY_UP) {
        while (!check_collision(cur_type, cur_rot, cur_x, cur_y + 1)) {
            cur_y++;
            score += 2;
        }
        step_lock_and_clear();
        draw_board_and_piece();
        return;
    }

    /* Gravity & Soft Drop (DOWN) */
    speed = (pad & JOY_DOWN) ? 3 : gravity_table[level];
    gravity_timer++;
    if (gravity_timer >= speed) {
        gravity_timer = 0;
        if (!check_collision(cur_type, cur_rot, cur_x, cur_y + 1)) {
            cur_y++;
            if (pad & JOY_DOWN) {
                score += 1;
                draw_hud();
            }
            dirty = 1;
        } else {
            step_lock_and_clear();
            dirty = 1;
        }
    }

    if (dirty && game_state == 1) {
        draw_board_and_piece();
    }
}

/* ----------------------------------------------------------------------------
 * Main Entry Point
 * ---------------------------------------------------------------------------- */
void main(void)
{
    int trg;

    rng_seed = 0x1989;
    high_score = 0;
    game_state = 0;

    init_graphics();
    init_psg();

    draw_frame_border();
    put_string("PCE BLOCKS", BOARD_X, BOARD_Y + 7);
    put_string("PRESS RUN!", BOARD_X, BOARD_Y + 10);

    while (1) {
        vsync();

        if (game_state == 0 || game_state == 3) {
            rng_seed++;
            trg = joytrg(0);
            if (trg & JOY_STRT) {
                start_new_game();
            }
        } else if (game_state == 1) {
            update_gameplay();
        } else if (game_state == 2) {
            trg = joytrg(0);
            if (trg & JOY_STRT) {
                game_state = 1;
                draw_board_and_piece();
            }
        }
    }
}
