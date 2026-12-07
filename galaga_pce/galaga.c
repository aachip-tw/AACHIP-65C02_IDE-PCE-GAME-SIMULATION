/*
 * ============================================================================
 *  PCE GALAGA (小蜜蜂) - 16x16 Hardware Sprites + PSG BGM & Collision SFX
 * ============================================================================
 */

#define VDC_AR         *((unsigned char *)0x0000)
#define VDC_DATA_LO    *((unsigned char *)0x0002)
#define VDC_DATA_HI    *((unsigned char *)0x0003)

#define PSG_CH_SELECT  *((unsigned char *)0x0800)
#define PSG_MAIN_VOL   *((unsigned char *)0x0801)
#define PSG_FREQ_LO    *((unsigned char *)0x0802)
#define PSG_FREQ_HI    *((unsigned char *)0x0803)
#define PSG_CTRL       *((unsigned char *)0x0804)
#define PSG_BAL        *((unsigned char *)0x0805)
#define PSG_DATA       *((unsigned char *)0x0806)
#define PSG_NOISE      *((unsigned char *)0x0807)

#define JOY_I      0x01
#define JOY_II     0x02
#define JOY_SEL    0x04
#define JOY_RUN    0x08
#define JOY_UP     0x10
#define JOY_RIGHT  0x20
#define JOY_DOWN   0x40
#define JOY_LEFT   0x80

#define TILE_SPACE 0x0120
#define TILE_STAR  0x0180

/* Sprite VRAM Pattern Numbers (P = vram_addr >> 5, 64 words per 16x16 sprite) */
#define PAT_SHIP     0x0200   /* VRAM $4000 */
#define PAT_BEE_A    0x0202   /* VRAM $4040 */
#define PAT_BEE_B    0x0204   /* VRAM $4080 */
#define PAT_BOSS     0x0206   /* VRAM $40C0 */
#define PAT_LASER    0x0208   /* VRAM $4100 */
#define PAT_EBULLET  0x020A   /* VRAM $4140 */
#define PAT_EXPL     0x020C   /* VRAM $4180 */

#define MAX_ENEMIES  12
#define MAX_PBULLETS 2
#define MAX_EBULLETS 3
#define PLAYER_Y     200

/* Subtle BG Starfield Tile (uses color 1 of BG palette 1) */
const int gfx_star[16] = {
    0x0000, 0x0000, 0x0000, 0x1000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
};

/*
 * 16x16 4bpp Sprite Helper:
 * We store 16 rows x 2 planes (plane 0 = bright/outline, plane 1 = fill/accent)
 * and expand to 64 words in VRAM (planes 2 & 3 = 0, so colors 1, 2, 3 are used).
 */

/* Player Fighter (16x16): Color 1=White, Color 2=Cyan, Color 3=Red */
const int spr_ship_p0[16] = {
    0x0180, 0x0180, 0x03C0, 0x03C0, 0x07E0, 0x07E0, 0x0FF0, 0x1FF8,
    0x3FFC, 0x7FFE, 0xFFFF, 0xFFFF, 0xE7E7, 0xC3C3, 0x8181, 0x0000
};
const int spr_ship_p1[16] = {
    0x0000, 0x0000, 0x0000, 0x0180, 0x0180, 0x03C0, 0x03C0, 0x0FF0,
    0x1FF8, 0x399C, 0x718E, 0x6186, 0x4002, 0x0000, 0x0000, 0x0000
};

/* Bee Frame A (16x16): Wings Up */
const int spr_bee_a_p0[16] = {
    0x1818, 0x0C30, 0x07E0, 0x0FF0, 0x1FF8, 0x7FFE, 0xFFFF, 0xFFFF,
    0x7FFE, 0x3FFC, 0x0FF0, 0x07E0, 0x0DB0, 0x1818, 0x300C, 0x0000
};
const int spr_bee_a_p1[16] = {
    0x0000, 0x0000, 0x0000, 0x0660, 0x0DB0, 0x3C3C, 0x7E7E, 0x6FF6,
    0x3C3C, 0x0FF0, 0x0660, 0x03C0, 0x0000, 0x0000, 0x0000, 0x0000
};

/* Bee Frame B (16x16): Wings Down */
const int spr_bee_b_p0[16] = {
    0x1818, 0x0C30, 0x07E0, 0x0FF0, 0x1FF8, 0x3FFC, 0x7FFE, 0xFFFF,
    0xFFFF, 0x7FFE, 0x3FFC, 0x0FF0, 0x0DB0, 0x1818, 0x300C, 0x0000
};
const int spr_bee_b_p1[16] = {
    0x0000, 0x0000, 0x0000, 0x0660, 0x0DB0, 0x1FF8, 0x3C3C, 0x7E7E,
    0x7E7E, 0x3C3C, 0x0FF0, 0x0660, 0x0000, 0x0000, 0x0000, 0x0000
};

/* Boss Bee (16x16) */
const int spr_boss_p0[16] = {
    0x0C30, 0x1E78, 0x3FFC, 0x7FFE, 0x7FFE, 0xFFFF, 0xFFFF, 0xFFFF,
    0xFFFF, 0x7FFE, 0x3FFC, 0x1FF8, 0x0FF0, 0x1E78, 0x3C3C, 0x0000
};
const int spr_boss_p1[16] = {
    0x0C30, 0x1248, 0x2004, 0x4DB2, 0x5FF2, 0x7FF6, 0x6FF6, 0x4FF2,
    0x7FFE, 0x3FFC, 0x1FF8, 0x0FF0, 0x07E0, 0x0000, 0x0000, 0x0000
};

/* Player Laser (16x16, bright twin-beam / thick bolt) */
const int spr_laser_p0[16] = {
    0x0180, 0x03C0, 0x03C0, 0x03C0, 0x03C0, 0x03C0, 0x03C0, 0x03C0,
    0x03C0, 0x03C0, 0x03C0, 0x03C0, 0x0180, 0x0180, 0x0000, 0x0000
};
const int spr_laser_p1[16] = {
    0x0180, 0x0180, 0x0180, 0x0180, 0x0180, 0x0180, 0x0180, 0x0180,
    0x0180, 0x0180, 0x0180, 0x0180, 0x0000, 0x0000, 0x0000, 0x0000
};

/* Enemy Bullet (16x16, bright plasma orb) */
const int spr_ebullet_p0[16] = {
    0x0000, 0x0000, 0x0180, 0x07E0, 0x0FF0, 0x1FF8, 0x1FF8, 0x1FF8,
    0x1FF8, 0x0FF0, 0x07E0, 0x0180, 0x0000, 0x0000, 0x0000, 0x0000
};
const int spr_ebullet_p1[16] = {
    0x0000, 0x0000, 0x0000, 0x0180, 0x03C0, 0x07E0, 0x07E0, 0x07E0,
    0x07E0, 0x03C0, 0x0180, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
};

/* Explosion Starburst (16x16) */
const int spr_expl_p0[16] = {
    0x8001, 0x4242, 0x2424, 0x1818, 0x0FF0, 0x3FFC, 0x7FFE, 0xFFFF,
    0xFFFF, 0x7FFE, 0x3FFC, 0x0FF0, 0x1818, 0x2424, 0x4242, 0x8001
};
const int spr_expl_p1[16] = {
    0x0000, 0x0000, 0x0420, 0x0810, 0x07E0, 0x1FF8, 0x3FFC, 0x3FFC,
    0x3FFC, 0x3FFC, 0x1FF8, 0x07E0, 0x0810, 0x0420, 0x0000, 0x0000
};

/* Background Music: Upbeat Arcade Lead (32 steps) */
const int bgm_lead[32] = {
    426, 0, 338, 284, 213, 0, 284, 338,
    379, 0, 319, 253, 190, 0, 253, 319,
    426, 338, 284, 213, 190, 0, 213, 253,
    284, 0, 319, 0, 338, 0, 379, 0
};

/* Background Music: Driving Bassline (32 steps) */
const int bgm_bass[32] = {
    851, 851, 426, 851, 851, 426, 851, 426,
    758, 758, 379, 758, 758, 379, 758, 379,
    638, 638, 319, 638, 638, 319, 638, 319,
    568, 568, 284, 568, 638, 638, 758, 758
};

/* Enemy state (pixel coordinates: X=0..240, Y=0..224, unsigned char for fast 8-bit 6502) */
unsigned char enemy_alive[MAX_ENEMIES];
unsigned char enemy_type[MAX_ENEMIES];   /* 0=Blue, 1=Red, 2=Boss */
unsigned char enemy_x[MAX_ENEMIES];
unsigned char enemy_y[MAX_ENEMIES];
unsigned char enemy_diving[MAX_ENEMIES];
unsigned char enemy_home_x[MAX_ENEMIES];
unsigned char enemy_home_y[MAX_ENEMIES];

/* Bullets & Explosion (pixel coordinates) */
unsigned char pb_active[MAX_PBULLETS];
unsigned char pb_x[MAX_PBULLETS];
unsigned char pb_y[MAX_PBULLETS];

unsigned char eb_active[MAX_EBULLETS];
unsigned char eb_x[MAX_EBULLETS];
unsigned char eb_y[MAX_EBULLETS];

unsigned char expl_x[4];
unsigned char expl_y[4];
unsigned char expl_timer[4];

int score;
int high_score;
int wave;
int lives;
int player_x;
int invuln_timer;
int form_dx;
int form_offset;
int anim_frame;
int rng_seed;
int speed_mode; /* 0=NORMAL, 1=FAST, 2=TURBO */
int alive_count;
int last_dyn_spr;
int bees_dirty;
int sway_tick;
int diving_count;

/* Audio state */
int bgm_step;
int bgm_tick;
int bgm_muted;
int sfx_ch0_timer;
int sfx_ch0_freq;
int sfx_ch0_step;
int sfx_noise_timer;

void set_vram_addr(int addr)
{
    VDC_AR = 0x00;
    VDC_DATA_LO = addr & 0xFF;
    VDC_DATA_HI = (addr >> 8) & 0xFF;
    VDC_AR = 0x02;
}

void write_vram_word(int word)
{
    VDC_DATA_LO = word & 0xFF;
    VDC_DATA_HI = (word >> 8) & 0xFF;
}

void draw_tile(int tx, int ty, int tile_word)
{
    set_vram_addr((ty << 5) + tx);
    write_vram_word(tile_word);
}

void clear_vram_words(int vram_addr, int count)
{
    int i;
    set_vram_addr(vram_addr);
    for (i = 0; i < count; i++) write_vram_word(0x0000);
}

void set_sprite(int idx, int sx, int sy, int pat, int pal)
{
    set_vram_addr(0x7F00 + (idx << 2));
    write_vram_word(sy + 64);
    write_vram_word(sx + 32);
    write_vram_word(pat);
    write_vram_word(0x0080 | (pal & 0x0F));
}

void hide_all_sprites(void)
{
    int i;
    set_vram_addr(0x7F00);
    for (i = 0; i < 64; i++)
    {
        write_vram_word(0);
        write_vram_word(0);
        write_vram_word(PAT_SHIP);
        write_vram_word(0);
    }
}

int next_rand(void)
{
    rng_seed = (rng_seed * 251 + 137) & 0x7FFF;
    return rng_seed;
}

/* ----------------------------------------------------------------------------
 * HuC6280 PSG Audio Engine (BGM + Collision/Laser SFX)
 * ---------------------------------------------------------------------------- */
void init_psg(void)
{
    int i;
    PSG_MAIN_VOL = 0xFF;

    PSG_CH_SELECT = 0;
    PSG_CTRL = 0x00;
    PSG_BAL = 0xFF;
    for (i = 0; i < 16; i++) PSG_DATA = 0x1B;
    for (i = 0; i < 16; i++) PSG_DATA = 0x04;

    PSG_CH_SELECT = 1;
    PSG_CTRL = 0x00;
    PSG_BAL = 0xDF;
    for (i = 0; i < 8; i++)  PSG_DATA = 0x1A;
    for (i = 0; i < 24; i++) PSG_DATA = 0x05;

    PSG_CH_SELECT = 2;
    PSG_CTRL = 0x00;
    PSG_BAL = 0xFD;
    for (i = 0; i < 16; i++) PSG_DATA = i * 2;
    for (i = 0; i < 16; i++) PSG_DATA = 31 - (i * 2);

    PSG_CH_SELECT = 4;
    PSG_CTRL = 0x00;
    PSG_BAL = 0xFF;
    PSG_NOISE = 0x00;

    bgm_step = 0;
    bgm_tick = 0;
    bgm_muted = 0;
    sfx_ch0_timer = 0;
    sfx_noise_timer = 0;
}

void sfx_shoot(void)
{
    sfx_ch0_freq = 90;
    sfx_ch0_step = 18;
    sfx_ch0_timer = 9;
}

void sfx_hit_enemy(void)
{
    sfx_noise_timer = 12;
    PSG_CH_SELECT = 4;
    PSG_NOISE = 0x80 | 18;
    PSG_CTRL = 0x9C;

    sfx_ch0_freq = 280;
    sfx_ch0_step = 35;
    sfx_ch0_timer = 10;
}

void sfx_player_crash(void)
{
    sfx_noise_timer = 28;
    PSG_CH_SELECT = 4;
    PSG_NOISE = 0x80 | 8;
    PSG_CTRL = 0x9F;

    sfx_ch0_freq = 450;
    sfx_ch0_step = 24;
    sfx_ch0_timer = 24;
}

void sfx_wave_clear(void)
{
    sfx_ch0_freq = 320;
    sfx_ch0_step = -16;
    sfx_ch0_timer = 18;
}

void stop_all_sound(void)
{
    int c;
    for (c = 0; c < 6; c++)
    {
        PSG_CH_SELECT = c;
        PSG_CTRL = 0x00;
    }
}

void update_audio(void)
{
    int period;
    int vol;

    if (sfx_ch0_timer > 0)
    {
        sfx_ch0_timer--;
        if (sfx_ch0_timer == 0)
        {
            PSG_CH_SELECT = 0;
            PSG_CTRL = 0x00;
        }
        else
        {
            sfx_ch0_freq += sfx_ch0_step;
            if (sfx_ch0_freq < 40) sfx_ch0_freq = 40;
            if (sfx_ch0_freq > 1800) sfx_ch0_freq = 1800;
            vol = 18 + sfx_ch0_timer;
            if (vol > 31) vol = 31;
            PSG_CH_SELECT = 0;
            PSG_FREQ_LO = sfx_ch0_freq & 0xFF;
            PSG_FREQ_HI = (sfx_ch0_freq >> 8) & 0x0F;
            PSG_CTRL = 0x80 | vol;
        }
    }

    if (sfx_noise_timer > 0)
    {
        sfx_noise_timer--;
        PSG_CH_SELECT = 4;
        if (sfx_noise_timer == 0)
        {
            PSG_NOISE = 0x00;
            PSG_CTRL = 0x00;
        }
        else
        {
            vol = 12 + (sfx_noise_timer >> 1);
            if (vol > 31) vol = 31;
            PSG_CTRL = 0x80 | vol;
        }
    }

    if (bgm_muted) return;

    bgm_tick++;
    if (bgm_tick >= 8)
    {
        bgm_tick = 0;

        period = bgm_lead[bgm_step];
        PSG_CH_SELECT = 1;
        if (period > 0)
        {
            PSG_FREQ_LO = period & 0xFF;
            PSG_FREQ_HI = (period >> 8) & 0x0F;
            PSG_CTRL = 0x9E;
        }
        else
        {
            PSG_CTRL = 0x00;
        }

        period = bgm_bass[bgm_step];
        PSG_CH_SELECT = 2;
        if (period > 0)
        {
            PSG_FREQ_LO = period & 0xFF;
            PSG_FREQ_HI = (period >> 8) & 0x0F;
            PSG_CTRL = 0x9C;
        }
        else
        {
            PSG_CTRL = 0x00;
        }

        bgm_step = (bgm_step + 1) & 31;
    }
}

/* ----------------------------------------------------------------------------
 * Graphics, Palettes & 16x16 Sprite Setup
 * ---------------------------------------------------------------------------- */
void init_graphics(void)
{
    disp_off();
    load_default_font();

    /* BG Palette 0: Font & HUD */
    set_color_rgb(0, 0, 0, 1);   /* Deep space blue */
    set_color_rgb(1, 7, 7, 7);   /* White */
    set_color_rgb(2, 2, 6, 7);   /* Cyan */
    set_color_rgb(3, 7, 6, 1);   /* Gold */

    /* BG Palette 1: Starfield */
    set_color_rgb(16, 0, 0, 1);
    set_color_rgb(17, 5, 5, 7);  /* Bright star */

    /* Sprite Palette 0 (VCE 256..271): Player Fighter & Blue Bee */
    set_color_rgb(257, 7, 7, 7); /* Color 1: Pure White */
    set_color_rgb(258, 0, 6, 7); /* Color 2: Bright Cyan */
    set_color_rgb(259, 7, 1, 1); /* Color 3: Bright Red */

    /* Sprite Palette 1 (VCE 272..287): Red Bee & Player Laser */
    set_color_rgb(273, 7, 1, 1); /* Color 1: Bright Red */
    set_color_rgb(274, 7, 7, 0); /* Color 2: Bright Yellow */
    set_color_rgb(275, 7, 7, 7); /* Color 3: White */

    /* Sprite Palette 2 (VCE 288..303): Boss Bee */
    set_color_rgb(289, 1, 7, 1); /* Color 1: Bright Green */
    set_color_rgb(290, 7, 7, 0); /* Color 2: Bright Yellow */
    set_color_rgb(291, 7, 1, 1); /* Color 3: Bright Red */

    /* Sprite Palette 3 (VCE 304..319): Enemy Bullet & Explosion */
    set_color_rgb(305, 7, 3, 0); /* Color 1: Bright Orange */
    set_color_rgb(306, 7, 7, 7); /* Color 2: Flash White */
    set_color_rgb(307, 7, 0, 4); /* Color 3: Hot Pink */

    /* Load BG star tile */
    load_vram(0x1800, gfx_star, 16);

    /* Upload 16x16 Sprite Patterns to VRAM $4000.. (64 words each: 16 p0 + 16 p1 + 32 zero) */
    load_vram(0x4000, spr_ship_p0, 16);    load_vram(0x4010, spr_ship_p1, 16);    clear_vram_words(0x4020, 32);
    load_vram(0x4040, spr_bee_a_p0, 16);   load_vram(0x4050, spr_bee_a_p1, 16);   clear_vram_words(0x4060, 32);
    load_vram(0x4080, spr_bee_b_p0, 16);   load_vram(0x4090, spr_bee_b_p1, 16);   clear_vram_words(0x40A0, 32);
    load_vram(0x40C0, spr_boss_p0, 16);    load_vram(0x40D0, spr_boss_p1, 16);    clear_vram_words(0x40E0, 32);
    load_vram(0x4100, spr_laser_p0, 16);   load_vram(0x4110, spr_laser_p1, 16);   clear_vram_words(0x4120, 32);
    load_vram(0x4140, spr_ebullet_p0, 16); load_vram(0x4150, spr_ebullet_p1, 16); clear_vram_words(0x4160, 32);
    load_vram(0x4180, spr_expl_p0, 16);    load_vram(0x4190, spr_expl_p1, 16);    clear_vram_words(0x41A0, 32);

    hide_all_sprites();

    /* Configure VDC: SATB at $7F00, Auto SATB DMA ON, BG + Sprites + VBlank IRQ ON */
    VDC_AR = 0x13; write_vram_word(0x7F00);
    VDC_AR = 0x0F; write_vram_word(0x0010);
    VDC_AR = 0x05; write_vram_word(0x00C8);
}

void clear_playfield(void)
{
    int x, y;
    for (y = 0; y < 28; y++)
    {
        for (x = 0; x < 32; x++)
        {
            draw_tile(x, y, TILE_SPACE);
        }
    }
}

void draw_starfield(void)
{
    int i, sx, sy;
    for (i = 0; i < 20; i++)
    {
        sx = (i * 7 + 3) & 31;
        sy = 2 + ((i * 5 + 1) % 25);
        draw_tile(sx, sy, (1 << 12) | TILE_STAR);
    }
}

void draw_hud_labels(void)
{
    set_font_pal(0);
    put_string("SCORE", 1, 0);
    put_string("HI", 14, 0);
    put_string("W", 24, 0);
    put_string("L", 28, 0);
    put_number(wave, 2, 25, 0);
    put_number(lives, 1, 29, 0);
}

void draw_hud(void)
{
    set_font_pal(0);
    put_number(score, 6, 7, 0);
    put_number(high_score, 6, 17, 0);
}

void spawn_explosion(int x, int y)
{
    int i;
    for (i = 0; i < 4; i++)
    {
        if (expl_timer[i] == 0)
        {
            expl_x[i] = x;
            expl_y[i] = y;
            expl_timer[i] = 14;
            return;
        }
    }
}

void init_wave(void)
{
    int row, col, idx;
    idx = 0;
    for (row = 0; row < 3; row++)
    {
        for (col = 0; col < 4; col++)
        {
            enemy_alive[idx] = 1;
            enemy_type[idx] = (row == 0) ? 2 : (row == 1) ? 1 : 0;
            enemy_home_x[idx] = 44 + col * 48;
            enemy_home_y[idx] = 28 + row * 24;
            enemy_x[idx] = enemy_home_x[idx];
            enemy_y[idx] = enemy_home_y[idx];
            enemy_diving[idx] = 0;
            idx++;
        }
    }
    for (idx = 0; idx < MAX_PBULLETS; idx++) pb_active[idx] = 0;
    for (idx = 0; idx < MAX_EBULLETS; idx++) eb_active[idx] = 0;
    for (idx = 0; idx < 4; idx++) expl_timer[idx] = 0;
    form_dx = 1;
    form_offset = 0;
    alive_count = MAX_ENEMIES;
    last_dyn_spr = 12;
    bees_dirty = 1;
    diving_count = 0;
}

void render_all_sprites(void)
{
    int s, i, wy, wx;
    unsigned char bee_pat_lo;
    unsigned char et;

    /* 1. Dynamic sprites in SATB[0..11]: Player + Bullets + Explosions */
    s = 0;
    VDC_AR = 0x00;
    VDC_DATA_LO = 0x00;
    VDC_DATA_HI = 0x7F;
    VDC_AR = 0x02;

    if (invuln_timer == 0 || (invuln_timer & 2))
    {
        wx = player_x + 32;
        VDC_DATA_LO = 0x08; VDC_DATA_HI = 0x01; /* PLAYER_Y(200)+64 = 264 = $0108 */
        VDC_DATA_LO = wx & 0xFF; VDC_DATA_HI = (wx >= 256) ? 1 : 0;
        VDC_DATA_LO = 0x00; VDC_DATA_HI = 0x02; /* PAT_SHIP = $0200 */
        VDC_DATA_LO = 0x80; VDC_DATA_HI = 0x00;
        s++;
    }

    for (i = 0; i < MAX_PBULLETS; i++)
    {
        if (pb_active[i])
        {
            wy = pb_y[i] + 64;
            wx = pb_x[i] + 32;
            VDC_DATA_LO = wy & 0xFF; VDC_DATA_HI = (wy >= 256) ? 1 : 0;
            VDC_DATA_LO = wx & 0xFF; VDC_DATA_HI = (wx >= 256) ? 1 : 0;
            VDC_DATA_LO = 0x08; VDC_DATA_HI = 0x02; /* PAT_LASER = $0208 */
            VDC_DATA_LO = 0x81; VDC_DATA_HI = 0x00;
            s++;
        }
    }

    for (i = 0; i < MAX_EBULLETS; i++)
    {
        if (eb_active[i])
        {
            wy = eb_y[i] + 64;
            wx = eb_x[i] + 32;
            VDC_DATA_LO = wy & 0xFF; VDC_DATA_HI = (wy >= 256) ? 1 : 0;
            VDC_DATA_LO = wx & 0xFF; VDC_DATA_HI = (wx >= 256) ? 1 : 0;
            VDC_DATA_LO = 0x0A; VDC_DATA_HI = 0x02; /* PAT_EBULLET = $020A */
            VDC_DATA_LO = 0x83; VDC_DATA_HI = 0x00;
            s++;
        }
    }

    for (i = 0; i < 4; i++)
    {
        if (expl_timer[i] > 0)
        {
            wy = expl_y[i] + 64;
            wx = expl_x[i] + 32;
            VDC_DATA_LO = wy & 0xFF; VDC_DATA_HI = (wy >= 256) ? 1 : 0;
            VDC_DATA_LO = wx & 0xFF; VDC_DATA_HI = (wx >= 256) ? 1 : 0;
            VDC_DATA_LO = 0x0C; VDC_DATA_HI = 0x02; /* PAT_EXPL = $020C */
            VDC_DATA_LO = 0x83; VDC_DATA_HI = 0x00;
            s++;
        }
    }

    i = s;
    while (i < last_dyn_spr)
    {
        VDC_DATA_LO = 0x00; VDC_DATA_HI = 0x00;
        VDC_DATA_LO = 0x00; VDC_DATA_HI = 0x00;
        VDC_DATA_LO = 0x00; VDC_DATA_HI = 0x02;
        VDC_DATA_LO = 0x00; VDC_DATA_HI = 0x00;
        i++;
    }
    last_dyn_spr = s;

    /* 2. Formation Bees in SATB[12..23] */
    bee_pat_lo = ((anim_frame >> 4) & 1) ? 0x02 : 0x04;
    if (bees_dirty || sway_tick == 0 || (anim_frame & 15) == 0)
    {
        bees_dirty = 0;
        VDC_AR = 0x00;
        VDC_DATA_LO = 0x30; /* $7F00 + 12*4 = $7F30 */
        VDC_DATA_HI = 0x7F;
        VDC_AR = 0x02;
        for (i = 0; i < MAX_ENEMIES; i++)
        {
            if (enemy_alive[i])
            {
                et = enemy_type[i];
                wy = enemy_y[i] + 64;
                wx = enemy_x[i] + 32;
                VDC_DATA_LO = wy & 0xFF; VDC_DATA_HI = (wy >= 256) ? 1 : 0;
                VDC_DATA_LO = wx & 0xFF; VDC_DATA_HI = (wx >= 256) ? 1 : 0;
                if (et == 2)
                {
                    VDC_DATA_LO = 0x06; VDC_DATA_HI = 0x02; /* PAT_BOSS = $0206 */
                    VDC_DATA_LO = 0x82; VDC_DATA_HI = 0x00;
                }
                else
                {
                    VDC_DATA_LO = bee_pat_lo; VDC_DATA_HI = 0x02;
                    VDC_DATA_LO = (et == 1) ? 0x81 : 0x80; VDC_DATA_HI = 0x00;
                }
            }
            else
            {
                VDC_DATA_LO = 0x00; VDC_DATA_HI = 0x00;
                VDC_DATA_LO = 0x00; VDC_DATA_HI = 0x00;
                VDC_DATA_LO = 0x00; VDC_DATA_HI = 0x02;
                VDC_DATA_LO = 0x00; VDC_DATA_HI = 0x00;
            }
        }
    }
    else if (diving_count > 0)
    {
        for (i = 0; i < MAX_ENEMIES; i++)
        {
            if (enemy_alive[i] && enemy_diving[i])
            {
                set_sprite(12 + i, enemy_x[i], enemy_y[i], (enemy_type[i] == 2) ? PAT_BOSS : (0x0200 | bee_pat_lo), enemy_type[i]);
            }
        }
    }
}

void main(void)
{
    int i, j, pad, trg;
    int alive_count_unused;
    int fire_cd;
    int dive_tick;
    int e_idx;
    int dx, dy, px, py;

    init_graphics();
    init_psg();
    high_score = 0;
    rng_seed = 1943;
    speed_mode = 1; /* Default: FAST */

    while (1)
    {
        /* --- Title Screen --- */
        stop_all_sound();
        hide_all_sprites();
        clear_playfield();
        draw_starfield();

        set_font_pal(0);
        put_string("PCE GALAGA", 11, 4);
        put_string("LITTLE BEE SHOOTER", 7, 6);
        set_sprite(0, 84,  80, PAT_BOSS,  2);
        put_string("= 300 PTS", 14, 10);
        set_sprite(1, 84, 104, PAT_BEE_A, 1);
        put_string("= 150 PTS", 14, 13);
        set_sprite(2, 84, 128, PAT_BEE_B, 0);
        put_string("= 100 PTS", 14, 16);
        put_string("SPEED:", 8, 19);
        put_string("PRESS I OR START", 8, 22);
        put_string("UP/DN:SPEED I:FIRE", 7, 24);

        while (1)
        {
            if (speed_mode == 0)      put_string("NORMAL", 15, 19);
            else if (speed_mode == 1) put_string("FAST  ", 15, 19);
            else                      put_string("TURBO ", 15, 19);

            vsync();
            rng_seed++;
            trg = joytrg(0);
            if (trg & (JOY_UP | JOY_SEL))
            {
                speed_mode = (speed_mode + 1) % 3;
                sfx_shoot();
            }
            if (trg & JOY_DOWN)
            {
                speed_mode = (speed_mode + 2) % 3;
                sfx_shoot();
            }
            update_audio();
            if (trg & (JOY_I | JOY_II | JOY_RUN)) break;
        }

        /* --- Start New Game --- */
        score = 0;
        wave = 1;
        lives = 3;
        player_x = 120;
        invuln_timer = 0;
        fire_cd = 0;
        sway_tick = 0;
        dive_tick = 0;
        anim_frame = 0;
        bgm_muted = 0;

        hide_all_sprites();
        clear_playfield();
        draw_starfield();
        init_wave();
        draw_hud_labels();
        draw_hud();

        /* --- Main Gameplay Loop --- */
        while (lives > 0)
        {
            vsync();
            anim_frame++;
            update_audio();

            pad = joy(0);
            trg = joytrg(0);

            if (trg & JOY_SEL) bgm_muted = !bgm_muted;
            if (bgm_muted)
            {
                PSG_CH_SELECT = 1; PSG_CTRL = 0;
                PSG_CH_SELECT = 2; PSG_CTRL = 0;
            }

            /* Player Movement scaled by speed_mode (2 / 3 / 4 px/frame) */
            if ((pad & JOY_LEFT)  && player_x > 8)   player_x -= (2 + speed_mode);
            if ((pad & JOY_RIGHT) && player_x < 232) player_x += (2 + speed_mode);

            /* Player Fire (up to 3 lasers) */
            if (fire_cd > 0) fire_cd--;
            if (((pad & (JOY_I | JOY_II)) != 0) && fire_cd == 0)
            {
                for (i = 0; i < MAX_PBULLETS; i++)
                {
                    if (!pb_active[i])
                    {
                        pb_active[i] = 1;
                        pb_x[i] = player_x;
                        pb_y[i] = PLAYER_Y - 10;
                        fire_cd = (speed_mode == 2) ? 6 : (speed_mode == 1) ? 8 : 10;
                        sfx_shoot();
                        break;
                    }
                }
            }

            /* Move Player Lasers (5 / 6 / 8 px/frame) & Check Hit */
            for (i = 0; i < MAX_PBULLETS; i++)
            {
                if (pb_active[i])
                {
                    pb_y[i] -= (speed_mode == 2) ? 8 : (speed_mode == 1) ? 6 : 5;
                    if (pb_y[i] < 8)
                    {
                        pb_active[i] = 0;
                    }
                    else
                    {
                        px = pb_x[i];
                        py = pb_y[i];
                        for (j = 0; j < MAX_ENEMIES; j++)
                        {
                            if (enemy_alive[j])
                            {
                                dy = py - enemy_y[j]; if (dy < 0) dy = -dy;
                                if (dy < 11)
                                {
                                    dx = px - enemy_x[j]; if (dx < 0) dx = -dx;
                                    if (dx < 11)
                                    {
                                        if (enemy_diving[j]) diving_count--;
                                        enemy_alive[j] = 0;
                                        alive_count--;
                                        bees_dirty = 1;
                                        pb_active[i] = 0;
                                        score += (enemy_type[j] == 2) ? 300 : (enemy_type[j] == 1) ? 150 : 100;
                                        if (score > high_score) high_score = score;
                                        spawn_explosion(enemy_x[j], enemy_y[j]);
                                        sfx_hit_enemy();
                                        draw_hud();
                                        break;
                                    }
                                }
                            }
                        }
                    }
                }
            }

            /* Combined Enemy Update (Sway + Diving + Firing) in a single loop */
            sway_tick++;
            if (sway_tick >= 4)
            {
                sway_tick = 0;
                form_offset += form_dx;
                if (form_offset >= 18 || form_offset <= -18) form_dx = -form_dx;
            }

            dive_tick++;
            if (dive_tick >= ((speed_mode == 2 ? 22 : speed_mode == 1 ? 32 : 45) - (wave * 3 < 16 ? wave * 3 : 16)))
            {
                dive_tick = 0;
                e_idx = next_rand() % MAX_ENEMIES;
                if (enemy_alive[e_idx] && !enemy_diving[e_idx])
                {
                    enemy_diving[e_idx] = 1;
                    diving_count++;
                }
            }

            if (invuln_timer > 0) invuln_timer--;

            if (sway_tick == 0 || diving_count > 0)
            {
                for (i = 0; i < MAX_ENEMIES; i++)
                {
                    if (!enemy_alive[i]) continue;
                    if (!enemy_diving[i])
                    {
                        if (sway_tick == 0) enemy_x[i] = enemy_home_x[i] + form_offset;
                    }
                    else
                    {
                        enemy_y[i] += (2 + speed_mode);
                        if ((anim_frame & 1) == 0 || speed_mode == 2)
                        {
                            if (enemy_x[i] < player_x) enemy_x[i]++;
                            else if (enemy_x[i] > player_x) enemy_x[i]--;
                        }

                        if ((enemy_y[i] >= 94 && enemy_y[i] <= 97) || (enemy_y[i] >= 134 && enemy_y[i] <= 137))
                        {
                            for (j = 0; j < MAX_EBULLETS; j++)
                            {
                                if (!eb_active[j])
                                {
                                    eb_active[j] = 1;
                                    eb_x[j] = enemy_x[i];
                                    eb_y[j] = enemy_y[i] + 8;
                                    break;
                                }
                            }
                        }

                        /* Player-diving-bee collision check inline */
                        if (invuln_timer == 0 && enemy_y[i] >= 189 && enemy_y[i] <= 211)
                        {
                            dx = player_x - enemy_x[i]; if (dx < 0) dx = -dx;
                            if (dx < 11)
                            {
                                enemy_alive[i] = 0;
                                enemy_diving[i] = 0;
                                diving_count--;
                                alive_count--;
                                bees_dirty = 1;
                                lives--;
                                invuln_timer = 90;
                                spawn_explosion(player_x, PLAYER_Y);
                                sfx_player_crash();
                                draw_hud_labels();
                                draw_hud();
                                continue;
                            }
                        }

                        if (enemy_y[i] > 224)
                        {
                            enemy_diving[i] = 0;
                            diving_count--;
                            enemy_x[i] = enemy_home_x[i] + form_offset;
                            enemy_y[i] = enemy_home_y[i];
                        }
                    }
                }
            }

            /* Move Enemy Bullets & Check Player Collision */
            for (i = 0; i < MAX_EBULLETS; i++)
            {
                if (eb_active[i])
                {
                    eb_y[i] += (2 + speed_mode);
                    if (eb_y[i] > 224)
                    {
                        eb_active[i] = 0;
                    }
                    else if (invuln_timer == 0 && eb_y[i] >= 191 && eb_y[i] <= 209)
                    {
                        dx = player_x - eb_x[i]; if (dx < 0) dx = -dx;
                        if (dx < 9)
                        {
                            eb_active[i] = 0;
                            lives--;
                            invuln_timer = 90;
                            spawn_explosion(player_x, PLAYER_Y);
                            sfx_player_crash();
                            draw_hud_labels();
                            draw_hud();
                        }
                    }
                }
            }

            /* Update Explosions */
            for (i = 0; i < 4; i++)
            {
                if (expl_timer[i] > 0) expl_timer[i]--;
            }

            render_all_sprites();

            /* Wave Clear */
            if (alive_count <= 0)
            {
                wave++;
                sfx_wave_clear();
                for (i = 0; i < 45; i++)
                {
                    vsync();
                    update_audio();
                }
                init_wave();
                draw_hud_labels();
                draw_hud();
            }
        }

        /* --- Game Over --- */
        stop_all_sound();
        hide_all_sprites();
        set_font_pal(0);
        put_string("GAME OVER", 11, 12);
        put_string("PRESS START", 10, 14);
        for (i = 0; i < 40; i++) vsync();
        while (1)
        {
            vsync();
            trg = joytrg(0);
            if (trg & (JOY_I | JOY_II | JOY_RUN)) break;
        }
    }
}
