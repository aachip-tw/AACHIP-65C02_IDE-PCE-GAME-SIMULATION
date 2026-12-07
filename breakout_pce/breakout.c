/* NEON BREAKER DELUXE - original HuC6280 / PC Engine arcade game.
 * Build with the corrected 65C02_IDE C compiler (CSH = $D4).
 * 256x240, six authored stages, fixed-point ball, four power-ups,
 * three music voices + percussion + independent impact/noise effects.
 * No embedded ROM/SOF changes required. Source is standalone.
 */
#define VDC_AR *((unsigned char *)0x0000)
#define VDC_LO *((unsigned char *)0x0002)
#define VDC_HI *((unsigned char *)0x0003)
#define PSG_CH *((unsigned char *)0x0800)
#define PSG_MAIN *((unsigned char *)0x0801)
#define PSG_LO *((unsigned char *)0x0802)
#define PSG_HI *((unsigned char *)0x0803)
#define PSG_CTRL *((unsigned char *)0x0804)
#define PSG_BAL *((unsigned char *)0x0805)
#define PSG_DATA *((unsigned char *)0x0806)
#define PSG_NOISE *((unsigned char *)0x0807)
#define BTN_I 1
#define BTN_II 2
#define BTN_SELECT 4
#define BTN_RUN 8
#define BTN_RIGHT 32
#define BTN_LEFT 128
#define PAT_PADDLE 0x0200
#define PAT_BALL 0x0202
#define PAT_POWER 0x0208
#define PAT_FLASH 0x0206

const int tile_left[16] = {
    0xFFFF, 0xBFFF, 0x80FF, 0x80FF, 0x80FF, 0x80FF, 0xFF00, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
};
const int tile_mid[16] = {
    0xFFFF, 0x3FFF, 0x00FF, 0x00FF, 0x00FF, 0x00FF, 0xFF00, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
};
const int tile_right[16] = {
    0xFFFE, 0x3FFF, 0x01FE, 0x01FE, 0x01FE, 0x01FE, 0xFF00, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
};
const int tile_wall[16] = {
    0xFF00, 0x807F, 0x807F, 0x807F, 0x807F, 0x807F, 0x807F, 0x807F,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
};
const int tile_grid[16] = {
    0x0080, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
};
const int gfx_paddle[64] = {
    0x0000, 0x0000, 0x0000, 0x0000, 0x7FFE, 0xFFFF, 0xFFFF, 0xFC3F,
    0xFC3F, 0xFFFF, 0xFFFF, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x7FFE, 0xFFFF, 0x0000, 0x03C0,
    0x03C0, 0x0000, 0x0000, 0x7FFE, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
};
const int gfx_ball[64] = {
    0x7C00, 0xFE00, 0xFE00, 0xFC00, 0xF800, 0xF000, 0x6000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x7000, 0xF000, 0xF000, 0xF200, 0x0600, 0x0E00, 0x1C00, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
};
const int gfx_power[64] = {
    0x0000, 0x0000, 0x0000, 0x1E78, 0x1E78, 0x1E78, 0x1E78, 0x0000,
    0x0000, 0x1E78, 0x1E78, 0x1E78, 0x1E78, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x1FF8, 0x1188, 0x1188, 0x1188, 0x1FF8,
    0x1FF8, 0x1188, 0x1188, 0x1188, 0x1FF8, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
};
const int gfx_flash[64] = {
    0x0000, 0x0000, 0x2108, 0x1110, 0x0920, 0x0540, 0x0380, 0x3FF8,
    0x0380, 0x0540, 0x0920, 0x1110, 0x2108, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x2108, 0x1110, 0x0920, 0x0540, 0x0380, 0x3FF8,
    0x0380, 0x0540, 0x0920, 0x1110, 0x2108, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000,
    0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000, 0x0000
};
const int stage_data[252] = {
    0x0001, 0x0001, 0x0001, 0x0001, 0x0001, 0x0001, 0x0001, 0x0002,
    0x0002, 0x0002, 0x0002, 0x0002, 0x0002, 0x0002, 0x0001, 0x0001,
    0x0001, 0x0001, 0x0001, 0x0001, 0x0001, 0x0002, 0x0002, 0x0002,
    0x0002, 0x0002, 0x0002, 0x0002, 0x0001, 0x0001, 0x0001, 0x0001,
    0x0001, 0x0001, 0x0001, 0x0001, 0x0001, 0x0001, 0x0001, 0x0001,
    0x0001, 0x0001, 0x0001, 0x0000, 0x0002, 0x0003, 0x0002, 0x0000,
    0x0001, 0x0001, 0x0001, 0x0000, 0x0002, 0x0000, 0x0001, 0x0001,
    0x0000, 0x0001, 0x0001, 0x0000, 0x0001, 0x0001, 0x0000, 0x0000,
    0x0000, 0x0002, 0x0003, 0x0002, 0x0000, 0x0000, 0x0000, 0x0001,
    0x0001, 0x0000, 0x0001, 0x0001, 0x0000, 0x0001, 0x0001, 0x0000,
    0x0002, 0x0000, 0x0001, 0x0001, 0x0003, 0x0002, 0x0001, 0x0000,
    0x0001, 0x0002, 0x0003, 0x0002, 0x0000, 0x0001, 0x0000, 0x0001,
    0x0000, 0x0002, 0x0001, 0x0001, 0x0003, 0x0009, 0x0003, 0x0001,
    0x0001, 0x0000, 0x0002, 0x0000, 0x0009, 0x0000, 0x0002, 0x0000,
    0x0001, 0x0001, 0x0002, 0x0000, 0x0002, 0x0001, 0x0001, 0x0002,
    0x0000, 0x0001, 0x0000, 0x0001, 0x0000, 0x0002, 0x0009, 0x0001,
    0x0002, 0x0003, 0x0002, 0x0001, 0x0009, 0x0001, 0x0002, 0x0000,
    0x0009, 0x0000, 0x0002, 0x0001, 0x0002, 0x0000, 0x0003, 0x0001,
    0x0003, 0x0000, 0x0002, 0x0003, 0x0002, 0x0001, 0x0000, 0x0001,
    0x0002, 0x0003, 0x0000, 0x0009, 0x0002, 0x0003, 0x0002, 0x0009,
    0x0000, 0x0001, 0x0001, 0x0001, 0x0000, 0x0001, 0x0001, 0x0001,
    0x0003, 0x0003, 0x0009, 0x0003, 0x0009, 0x0003, 0x0003, 0x0002,
    0x0000, 0x0002, 0x0003, 0x0002, 0x0000, 0x0002, 0x0001, 0x0002,
    0x0001, 0x0009, 0x0001, 0x0002, 0x0001, 0x0000, 0x0003, 0x0000,
    0x0002, 0x0000, 0x0003, 0x0000, 0x0002, 0x0001, 0x0003, 0x0000,
    0x0003, 0x0001, 0x0002, 0x0001, 0x0009, 0x0001, 0x0003, 0x0001,
    0x0009, 0x0001, 0x0003, 0x0003, 0x0003, 0x0003, 0x0003, 0x0003,
    0x0003, 0x0003, 0x0009, 0x0002, 0x0009, 0x0002, 0x0009, 0x0003,
    0x0002, 0x0003, 0x0002, 0x0003, 0x0002, 0x0003, 0x0002, 0x0003,
    0x0000, 0x0009, 0x0003, 0x0009, 0x0000, 0x0003, 0x0002, 0x0003,
    0x0002, 0x0009, 0x0002, 0x0003, 0x0002, 0x0003, 0x0002, 0x0003,
    0x0002, 0x0003, 0x0002, 0x0003
};
const int song_lead[32] = {
    0x00D6, 0x00B4, 0x008F, 0x00B4, 0x00A0, 0x00B4, 0x00D6, 0x00F0,
    0x00D6, 0x00B4, 0x008F, 0x0078, 0x008F, 0x00A0, 0x00B4, 0x0000,
    0x00CA, 0x00AA, 0x0087, 0x00AA, 0x0097, 0x00AA, 0x00CA, 0x00E3,
    0x00CA, 0x00AA, 0x0087, 0x0071, 0x0087, 0x0097, 0x00AA, 0x0000
};
const int song_bass[32] = {
    0x0358, 0x0358, 0x0358, 0x0358, 0x0280, 0x0280, 0x0280, 0x0280,
    0x02CE, 0x02CE, 0x02CE, 0x02CE, 0x02F8, 0x02F8, 0x02F8, 0x02F8,
    0x0328, 0x0328, 0x0328, 0x0328, 0x025C, 0x025C, 0x025C, 0x025C,
    0x02A6, 0x02A6, 0x02A6, 0x02A6, 0x02D0, 0x02D0, 0x02D0, 0x02D0
};
const int song_arp[32] = {
    0x01AC, 0x0168, 0x011E, 0x0168, 0x0140, 0x0168, 0x01AC, 0x01E0,
    0x01AC, 0x0168, 0x011E, 0x00F0, 0x011E, 0x0140, 0x0168, 0x01AC,
    0x0194, 0x0154, 0x010E, 0x0154, 0x012E, 0x0154, 0x0194, 0x01C6,
    0x0194, 0x0154, 0x010E, 0x00E2, 0x010E, 0x012E, 0x0154, 0x0194
};
const int power_W[64] = {0x0000,0x0000,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x0000,0x0000,0x0000,0x0000,0x3FFC,0x2004,0x2004,0x2444,0x2444,0x2544,0x2544,0x2284,0x2004,0x2004,0x2004,0x3FFC,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000};
const int power_S[64] = {0x0000,0x0000,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x0000,0x0000,0x0000,0x0000,0x3FFC,0x2004,0x2004,0x27C4,0x2404,0x27C4,0x2044,0x27C4,0x2004,0x2004,0x2004,0x3FFC,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000};
const int power_C[64] = {0x0000,0x0000,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x0000,0x0000,0x0000,0x0000,0x3FFC,0x2004,0x2004,0x23C4,0x2404,0x2404,0x2404,0x23C4,0x2004,0x2004,0x2004,0x3FFC,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000};
const int power_G[64] = {0x0000,0x0000,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x3FFC,0x0000,0x0000,0x0000,0x0000,0x3FFC,0x2004,0x2004,0x23C4,0x2404,0x25C4,0x2444,0x23C4,0x2004,0x2004,0x2004,0x3FFC,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000,0x0000};

unsigned char bricks[42];
int mode, stage, lives, score, best, combo, remaining, destroyed;
int paddle_x, paddle_width, ball_x, ball_y, ball_vx, ball_vy;
int old_x, old_y, trail_x, trail_y, trail2_x, trail2_y;
int wide_timer, slow_timer, sticky_timer, shield;
int drop_x, drop_y, drop_kind, drop_clock, flash_x, flash_y, flash_timer;
int pad, trigger, expert, music_mute, frame, hud_dirty;
int song_tick, song_step, effect_tick, effect_freq, effect_delta, noise_tick;
int clear_timer;

void vram_at(int address) {
    VDC_AR=0; VDC_LO=address & 255; VDC_HI=(address >> 8) & 255; VDC_AR=2;
}
void vram_word(int value) { VDC_LO=value & 255; VDC_HI=(value >> 8) & 255; }
void tile_at(int x,int y,int value) { vram_at((y << 5)+x); vram_word(value); }
void sprite(int n,int x,int y,int pattern,int palette) {
    vram_at(0x7F00+(n << 2));
    vram_word(y+64); vram_word(x+32); vram_word(pattern); vram_word(128|palette);
}
void hide_sprites(void) {
    int i;
    vram_at(0x7F00);
    for(i=0;i<256;i++) vram_word(0);
}
void clear_board(void) {
    int i;
    vram_at(0);
    for(i=0;i<1024;i++) vram_word(0x0120);
}
void audio_note(int ch,int period,int volume) {
    PSG_CH=ch;
    if(period==0) PSG_CTRL=0;
    else { PSG_LO=period & 255; PSG_HI=(period >> 8) & 15; PSG_CTRL=128|volume; }
}
void effect(int kind) {
    effect_tick=5; effect_freq=110; effect_delta=24;
    if(kind==1) { effect_freq=85; effect_delta=18; effect_tick=4; }
    if(kind==2) { effect_freq=145; effect_delta=-13; effect_tick=6; }
    if(kind==3) { effect_freq=360; effect_delta=-34; effect_tick=5; }
    if(kind==4) { effect_freq=420; effect_delta=-28; effect_tick=12; }
    if(kind==5) { effect_freq=200; effect_delta=55; effect_tick=18; }
    if(kind==6) { effect_freq=600; effect_delta=-27; effect_tick=18; }
    if(kind>=3) {
        PSG_CH=5; PSG_NOISE=0x98; PSG_CTRL=0x9A;
        noise_tick=kind==5 ? 14 : 4;
    }
}
void init_audio(void) {
    int ch,i;
    PSG_MAIN=0xFF;
    for(ch=0;ch<4;ch++) {
        PSG_CH=ch; PSG_CTRL=0; PSG_BAL=ch==1 ? 0xFD : (ch==3 ? 0xBF : 0xFF);
        for(i=0;i<32;i++) {
            if(ch<2) PSG_DATA=i<16 ? 25 : 6;
            else PSG_DATA=i<16 ? i*2 : 62-i*2;
        }
    }
    PSG_CH=4; PSG_CTRL=0; PSG_BAL=0xCA; PSG_NOISE=0x9C;
    PSG_CH=5; PSG_CTRL=0; PSG_BAL=0xFF; PSG_NOISE=0;
    song_tick=0; song_step=0; effect_tick=0; noise_tick=0;
}
void audio_update(void) {
    int volume;
    if(effect_tick>0) {
        effect_freq+=effect_delta;
        if(effect_freq<32)effect_freq=32;
        if(effect_freq>1800)effect_freq=1800;
        volume=effect_tick+20; if(volume>29)volume=29;
        audio_note(0,effect_freq,volume);
        effect_tick--;
        if(effect_tick==0) { PSG_CH=0; PSG_CTRL=0; }
    }
    if(noise_tick>0) {
        noise_tick--; PSG_CH=5;
        PSG_CTRL=noise_tick>0 ? (128|(noise_tick+14)) : 0;
    }
    song_tick++;
    if(!music_mute) {
        if(song_tick==1) {
            audio_note(1,song_lead[song_step],25);
            audio_note(2,song_bass[song_step],23);
            audio_note(3,song_arp[song_step],21);
            PSG_CH=4; PSG_NOISE=(song_step & 3)==0 ? 0x88 : 0x9F;
            PSG_CTRL=(song_step & 1)==0 ? 0x96 : 0x93;
        }
        if(song_tick==3) { PSG_CH=4; PSG_CTRL=0; }
        if(song_tick==5) { PSG_CH=1; PSG_CTRL=0x94; PSG_CH=3; PSG_CTRL=0; }
    }
    if(song_tick>=7) { song_tick=0; song_step=(song_step+1)&31; }
}
void toggle_music(void) {
    int ch;
    music_mute=!music_mute;
    if(music_mute)for(ch=1;ch<5;ch++) { PSG_CH=ch; PSG_CTRL=0; }
    song_tick=0;
}
void init_video(void) {
    int p;
    disp_off(); load_default_font(); clear_board();
    set_color_rgb(0,0,0,1); set_color_rgb(1,7,7,7);
    set_color_rgb(2,0,5,7); set_color_rgb(3,7,5,0);
    for(p=1;p<6;p++) {
        set_color_rgb(p*16,0,0,1);
        set_color_rgb(p*16+1,p==1 ? 0 : (p==2 ? 6 : (p==3 ? 5 : 2)),p==1 ? 5 : (p==3 ? 1 : 4),p==2 ? 1 : 7);
        set_color_rgb(p*16+2,1,1,3);
        set_color_rgb(p*16+3,7,7,7);
    }
    set_color_rgb(97,1,1,2);
    for(p=0;p<5;p++) {
        set_color_rgb(257+p*16,p==1 ? 7 : 0,p==1 ? 3 : (p==2 ? 2 : 6),p==1 ? 0 : 7);
        set_color_rgb(258+p*16,1,2,4);
        set_color_rgb(259+p*16,7,7,7);
    }
    load_vram(0x1800,tile_left,16); load_vram(0x1810,tile_mid,16);
    load_vram(0x1820,tile_right,16); load_vram(0x1830,tile_wall,16); load_vram(0x1840,tile_grid,16);
    load_vram(0x4000,gfx_paddle,64); load_vram(0x4040,gfx_ball,64);
    load_vram(0x4080,gfx_power,64); load_vram(0x40C0,gfx_flash,64);
    load_vram(0x4100,power_W,64);load_vram(0x4140,power_S,64);
    load_vram(0x4180,power_C,64);load_vram(0x41C0,power_G,64);
    hide_sprites();
    VDC_AR=0x13; vram_word(0x7F00); VDC_AR=0x0F; vram_word(0x10);
    VDC_AR=5; vram_word(0xC8);
}
void frame_border(void) {
    int y,x;
    for(y=3;y<28;y++) {
        tile_at(1,y,0x4183); tile_at(30,y,0x4183);
        for(x=2;x<30;x++)tile_at(x,y,0x6184);
    }
    for(x=1;x<31;x++)tile_at(x,3,0x4183);
    set_font_pal(0);
    put_string("NEON BREAKER",10,1);
}
void draw_hud(void) {
    put_string("S",2,0);put_number(score,5,4,0);
    put_string("HI",11,0);put_number(best,5,14,0);
    put_string("L",21,0);put_number(lives,1,23,0);
    put_string("R",26,0);put_number(stage+1,1,28,0);
    hud_dirty=0;
}
void footer(void) {
    put_string("I LAUNCH II FOCUS RUN PAUSE",2,29);
}
void draw_brick(int index) {
    int row,col,x,palette;
    row=index/7;col=index-row*7;x=2+(col << 2);
    vram_at(((row+6) << 5)+x);
    if(bricks[index]==0) {
        vram_word(0x6184);vram_word(0x6184);vram_word(0x6184);vram_word(0x6184);
    } else {
        palette=bricks[index];if(palette==9)palette=4;
        palette=palette << 12;
        vram_word(palette|0x0180);vram_word(palette|0x0181);
        vram_word(palette|0x0181);vram_word(palette|0x0182);
    }
}
void ready_ball(void) {
    mode=1;ball_vx=16;ball_vy=-32;
    ball_x=(paddle_x+(paddle_width >> 1)) << 4;
    ball_y=202 << 4;
    trail_x=ball_x >> 4;trail_y=202;trail2_x=trail_x;trail2_y=202;
    combo=0;
}
void load_stage(void) {
    int i;
    clear_board();frame_border();
    remaining=0;destroyed=0;paddle_x=112;paddle_width=32;
    wide_timer=0;slow_timer=0;sticky_timer=0;shield=0;drop_kind=0;flash_timer=0;
    for(i=0;i<42;i++) {
        bricks[i]=stage_data[stage*42+i];
        if(bricks[i]>0 && bricks[i]!=9)remaining++;
        draw_brick(i);
    }
    ready_ball();draw_hud();footer();
    put_string("READY - PRESS I",9,25);
}
void title_screen(void) {
    clear_board();hide_sprites();frame_border();
    put_string("DELUXE ARCADE EDITION",6,6);
    put_string("BREAK THE NEON BARRIER",5,9);
    put_string("6 STAGES  4 POWER UPS",6,12);
    put_string("W WIDE   S SLOW",8,15);
    put_string("C CATCH  G GUARD",8,17);
    put_string("LEFT RIGHT TO MOVE",7,20);
    put_string("SELECT NORMAL EXPERT",6,22);
    put_string("PRESS I OR START",8,25);
    put_string("ORIGINAL HU6280 SOUND",6,27);
    mode=0;expert=0;
}
void lose_ball(void) {
    lives--;hud_dirty=1;effect(5);drop_kind=0;
    wide_timer=0;slow_timer=0;sticky_timer=0;shield=0;paddle_width=32;
    if(lives==0) {
        mode=5;clear_timer=60;hide_sprites();
        put_string("GAME OVER",11,18);put_string("PRESS START TO RETRY",6,21);
    } else {
        ready_ball();put_string("READY - PRESS I",9,25);
    }
}
void catch_power(void) {
    effect(4);
    if(drop_kind==1) { wide_timer=720;paddle_width=48;put_string("WIDE PADDLE                 ",2,27); }
    if(drop_kind==2) { slow_timer=600;put_string("SLOW MOTION                 ",2,27); }
    if(drop_kind==3) { sticky_timer=600;put_string("MAGNET CATCH                ",2,27); }
    if(drop_kind==4) { shield=1;put_string("BOTTOM GUARD                ",2,27); }
    drop_kind=0;
}
int strike_brick(int cx,int cy) {
    int row,col,index,value;
    if(cx<16 || cx>=240 || cy<48 || cy>=96)return 0;
    col=(cx-16) >> 5;row=(cy-48) >> 3;
    index=(row << 3)-row+col;value=bricks[index];
    if(value==0)return 0;
    if(((old_y-48) >> 3)==row)ball_vx=-ball_vx;
    else ball_vy=-ball_vy;
    if(value==9) { effect(3);return 1; }
    bricks[index]=value-1;
    draw_brick(index);
    flash_x=cx;flash_y=cy;flash_timer=5;
    if(value==1) {
        remaining--;destroyed++;combo++;
        if(combo>8)combo=8;
        score+=combo*10;if(score>best)best=score;hud_dirty=1;effect(1);
        if(drop_kind==0 && (destroyed & 3)==0) {
            drop_kind=((destroyed >> 2)+stage)&3;drop_kind++;
            drop_x=16+(col << 5)+8;drop_y=cy;drop_clock=0;
        }
    } else effect(3);
    return 1;
}
void step_ball(void) {
    int nx,ny,edge,hit,center,distance,speed;
    old_x=ball_x >> 4;old_y=ball_y >> 4;
    if(slow_timer>0) {
        if(ball_vx<0)ball_x-=(-ball_vx)/4;else ball_x+=ball_vx/4;
        if(ball_vy<0)ball_y-=(-ball_vy)/4;else ball_y+=ball_vy/4;
    } else {
        if(ball_vx<0)ball_x-=(-ball_vx)/2;else ball_x+=ball_vx/2;
        if(ball_vy<0)ball_y-=(-ball_vy)/2;else ball_y+=ball_vy/2;
    }
    nx=ball_x >> 4;ny=ball_y >> 4;
    if(nx<20) { ball_x=20 << 4;ball_vx=-ball_vx;effect(0); }
    if(nx>235) { ball_x=235 << 4;ball_vx=-ball_vx;effect(0); }
    if(ny<36) { ball_y=36 << 4;ball_vy=-ball_vy;effect(0); }
    if(ball_vy>0 && ny>=207 && old_y<207 && nx>=paddle_x-3 && nx<=paddle_x+paddle_width+3) {
        center=paddle_x+(paddle_width >> 1);distance=nx-center;
        speed=32+stage*3+expert*8;
        ball_vy=-speed;
        if(distance< -9)ball_vx=-32;
        else if(distance< -3)ball_vx=-20;
        else if(distance>9)ball_vx=32;
        else if(distance>3)ball_vx=20;
        else ball_vx=ball_vx<0 ? -10 : 10;
        ball_y=206 << 4;combo=0;effect(2);
        if(sticky_timer>0) { ready_ball();put_string("CAUGHT - PRESS I",8,25); }
        return;
    }
    if(ny>222) {
        if(shield) { shield=0;ball_y=221 << 4;ball_vy=-ball_vy;effect(4);put_string("GUARD USED                  ",2,27); }
        else lose_ball();
        return;
    }
    if(ny>=44 && ny<=99) {
        edge=ball_vy>0 ? ny+3 : ny-4;
        hit=strike_brick(nx-3,edge);
        if(!hit)hit=strike_brick(nx+3,edge);
        if(hit) { ball_x=old_x << 4;ball_y=old_y << 4; }
    }
}
void update_play(void) {
    int movement;
    movement=(pad & BTN_II) ? 2 : 4;
    if(pad & BTN_LEFT)paddle_x-=movement;
    if(pad & BTN_RIGHT)paddle_x+=movement;
    if(paddle_x<16)paddle_x=16;
    if(paddle_x>240-paddle_width)paddle_x=240-paddle_width;
    if(wide_timer>0) { wide_timer--;if(wide_timer==0) { paddle_width=32;put_string("POWER EXPIRED               ",2,27); } }
    if(slow_timer>0)slow_timer--;
    if(sticky_timer>0)sticky_timer--;
    if(mode==1) {
        trail_x=ball_x >> 4;trail_y=ball_y >> 4;trail2_x=trail_x;trail2_y=trail_y;
        ball_x=(paddle_x+(paddle_width >> 1)) << 4;ball_y=202 << 4;
        if(trigger & BTN_I) { mode=2;ball_vy=-(32+stage*3+expert*8);put_string("                  ",7,25);effect(2); }
    } else {
        trail2_x=trail_x;trail2_y=trail_y;trail_x=ball_x >> 4;trail_y=ball_y >> 4;
        step_ball();if(mode==2)step_ball();
    }
    if(drop_kind>0) {
        drop_clock++;if((drop_clock & 1)==0)drop_y++;
        if(drop_y>=201 && drop_y<=216 && drop_x+12>=paddle_x && drop_x<=paddle_x+paddle_width)catch_power();
        if(drop_y>224)drop_kind=0;
    }
    if(remaining==0 && mode==2) {
        mode=4;clear_timer=90;effect(6);score+=100+stage*50;
        if(score>best)best=score;hud_dirty=1;
        put_string("SECTOR COMPLETE",9,18);drop_kind=0;
    }
}
void render_actors(void) {
    if(mode==0 || mode==5 || mode==6)return;
    sprite(0,paddle_x,208,PAT_PADDLE,0);
    sprite(1,paddle_x+16,208,PAT_PADDLE,0);
    sprite(2,paddle_width==48 ? paddle_x+32 : -32,paddle_width==48 ? 208 : -32,PAT_PADDLE,0);
    sprite(3,(ball_x >> 4)-4,(ball_y >> 4)-4,PAT_BALL,1);
    sprite(4,mode==2 ? trail_x-4 : -32,mode==2 ? trail_y-4 : -32,PAT_BALL,2);
    sprite(5,mode==2 ? trail2_x-4 : -32,mode==2 ? trail2_y-4 : -32,PAT_BALL,3);
    sprite(6,drop_kind>0 ? drop_x : -32,drop_kind>0 ? drop_y : -32,PAT_POWER+((drop_kind>0 ? drop_kind-1 : 0) << 1),drop_kind==0 ? 0 : drop_kind-1);
    sprite(7,flash_timer>0 ? flash_x-8 : -32,flash_timer>0 ? flash_y-8 : -32,PAT_FLASH,1);
    if(flash_timer>0)flash_timer--;
}
void main(void) {
    init_video();init_audio();best=0;music_mute=0;frame=0;
    title_screen();
    while(1) {
        vsync();frame=(frame+1)&255;audio_update();
        pad=joy(0);trigger=joytrg(0);
        if(mode==0) {
            if(trigger & BTN_SELECT) { expert=!expert;effect(2); }
            if((frame & 31)==0)put_string(expert ? "< EXPERT >" : "< NORMAL >",11,23);
            if(trigger & (BTN_I|BTN_RUN)) { stage=0;lives=4;score=0;load_stage();effect(6); }
        } else if(mode==5 || mode==6) {
            if(clear_timer>0)clear_timer--;
            else if(trigger & (BTN_I|BTN_RUN))title_screen();
        } else {
            if(trigger & BTN_SELECT)toggle_music();
            if(trigger & BTN_RUN) {
                if(mode==3) { mode=2;put_string("              ",9,18); }
                else if(mode==2) { mode=3;put_string("PAUSED - RUN",10,18); }
            }
            if(mode==1 || mode==2)update_play();
            if(mode==4) {
                clear_timer--;
                if(clear_timer==0) {
                    stage++;
                    if(stage>=6) {
                        mode=6;hide_sprites();clear_board();frame_border();
                        put_string("ALL SECTORS CLEARED",7,10);put_string("NEON MASTER",10,13);
                        put_string("FINAL SCORE",10,17);put_number(score,5,13,19);
                        put_string("PRESS START",10,23);clear_timer=90;effect(6);
                    } else load_stage();
                }
            }
            render_actors();if(hud_dirty)draw_hud();
        }
    }
}
