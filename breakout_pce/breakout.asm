; =============================================================
; Generated 65C02 Assembly by 65C02 C Compiler
; (Supports Multi-Dimensional Arrays, Structs, 16-bit Math)
; =============================================================
    ORG $E000
_crt0_start:
    JMP __pce_boot
    JMP __pce_irq1
__pce_boot:
    SEI
    CLD
    LDX #$FF
    TXS
    CSH               ; HuC6280 7.16 MHz
    LDA #$FF          ; MPR0 = I/O ($0000-$1FFF)
    TAM #%00000001
    LDA #$F8          ; MPR1 = Work RAM ($2000-$3FFF)
    TAM #%00000010
    LDA #$01          ; MPR2 = ROM Bank 1 ($4000-$5FFF)
    TAM #%00000100
    LDA #$02          ; MPR3 = ROM Bank 2 ($6000-$7FFF)
    TAM #%00001000
    LDA #$03          ; MPR4 = ROM Bank 3 ($8000-$9FFF)
    TAM #%00010000
    LDA #$04          ; MPR5 = ROM Bank 4 ($A000-$BFFF)
    TAM #%00100000
    LDA #$05          ; MPR6 = ROM Bank 5 ($C000-$DFFF)
    TAM #%01000000
    STZ $6B
    STZ $6C
    JSR __pce_init_vdc
    LDA #$05          ; Enable IRQ1 (VBlank), disable IRQ2 & Timer
    STA $1402
    CLI
    JSR _main
_halt_loop:
    BRA _halt_loop

    ORG $4000
_vram_at:
;#CLINE:157
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0000
;#CLINE:157
    LDA $D8
    STA $72
    LDA $D9
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$FF
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    STA $0002
;#CLINE:157
    LDA $D8
    STA $72
    LDA $D9
    STA $73
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$FF
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    STA $0003
;#CLINE:157
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0000
    RTS

_vram_word:
;#CLINE:159
    LDA $DA
    STA $72
    LDA $DB
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$FF
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    STA $0002
;#CLINE:159
    LDA $DA
    STA $72
    LDA $DB
    STA $73
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$FF
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    STA $0003
    RTS

_tile_at:
;#CLINE:160
    LDA $DE
    STA $72
    LDA $DF
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $DC
    STA $72
    LDA $DD
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $D8
    LDA $73
    STA $D9
    JSR _vram_at
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:160
    LDA $E0
    STA $72
    LDA $E1
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
    RTS

_sprite:
;#CLINE:162
    LDA #$00
    STA $72
    LDA #$7F
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $E2
    STA $72
    LDA $E3
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $D8
    LDA $73
    STA $D9
    JSR _vram_at
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:163
    LDA $E6
    STA $72
    LDA $E7
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:163
    LDA $E4
    STA $72
    LDA $E5
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:163
    LDA $E8
    STA $72
    LDA $E9
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:163
    LDA #$80
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $EA
    STA $72
    LDA $EB
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    ORA $72
    STA $72
    LDA $75
    ORA $73
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
    RTS

_hide_sprites:
;#CLINE:166
;#CLINE:167
    LDA #$00
    STA $72
    LDA #$7F
    STA $73
    LDA $72
    STA $D8
    LDA $73
    STA $D9
    JSR _vram_at
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:168
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $EC
    LDA $73
    STA $ED
_for_cond_18:
    LDA $EC
    STA $72
    LDA $ED
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$01
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_25
    EOR #$80
_noov_25:
    BMI _rel_t_22
    JMP _rel_f_23
_rel_t_22:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_24
_rel_f_23:
    STZ $72
    STZ $73
_rel_end_24:
    LDA $72
    ORA $73
    BNE _skip_26
    JMP _for_end_21
_skip_26:
    JMP _for_body_20
_for_step_19:
    LDA $EC
    STA $72
    LDA $ED
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $EC
    LDA $73
    STA $ED
    JMP _for_cond_18
_for_body_20:
;#CLINE:168
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _for_step_19
_for_end_21:
    RTS

_clear_board:
;#CLINE:171
;#CLINE:172
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $D8
    LDA $73
    STA $D9
    JSR _vram_at
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:173
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $EE
    LDA $73
    STA $EF
_for_cond_27:
    LDA $EE
    STA $72
    LDA $EF
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$04
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_34
    EOR #$80
_noov_34:
    BMI _rel_t_31
    JMP _rel_f_32
_rel_t_31:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_33
_rel_f_32:
    STZ $72
    STZ $73
_rel_end_33:
    LDA $72
    ORA $73
    BNE _skip_35
    JMP _for_end_30
_skip_35:
    JMP _for_body_29
_for_step_28:
    LDA $EE
    STA $72
    LDA $EF
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $EE
    LDA $73
    STA $EF
    JMP _for_cond_27
_for_body_29:
;#CLINE:173
    LDA #$20
    STA $72
    LDA #$01
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _for_step_28
_for_end_30:
    RTS

_audio_note:
;#CLINE:176
    LDA $222A
    STA $72
    LDA $222B
    STA $73
    LDA $72
    STA $0800
;#CLINE:177
    LDA $222C
    STA $72
    LDA $222D
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_36
    LDA $73
    CMP $75
    BNE _cmp_f_36
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_37
_cmp_f_36:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_37:
    LDA $72
    ORA $73
    BNE _skip_40
    JMP _else_38
_skip_40:
;#CLINE:177
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
    JMP _endif_39
_else_38:
;#CLINE:178
    LDA $222C
    STA $72
    LDA $222D
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$FF
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    STA $0802
;#CLINE:178
    LDA $222C
    STA $72
    LDA $222D
    STA $73
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$0F
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    STA $0803
;#CLINE:178
    LDA #$80
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $222E
    STA $72
    LDA $222F
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    ORA $72
    STA $72
    LDA $75
    ORA $73
    STA $73
    LDA $72
    STA $0804
_endif_39:
    RTS

_effect:
;#CLINE:181
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $CE
    LDA $73
    STA $CF
;#CLINE:181
    LDA #$6E
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $D0
    LDA $73
    STA $D1
;#CLINE:181
    LDA #$18
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $D2
    LDA $73
    STA $D3
;#CLINE:182
    LDA $2230
    STA $72
    LDA $2231
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_41
    LDA $73
    CMP $75
    BNE _cmp_f_41
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_42
_cmp_f_41:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_42:
    LDA $72
    ORA $73
    BNE _skip_45
    JMP _else_43
_skip_45:
;#CLINE:182
    LDA #$55
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $D0
    LDA $73
    STA $D1
;#CLINE:182
    LDA #$12
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $D2
    LDA $73
    STA $D3
;#CLINE:182
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $CE
    LDA $73
    STA $CF
_else_43:
;#CLINE:183
    LDA $2230
    STA $72
    LDA $2231
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_46
    LDA $73
    CMP $75
    BNE _cmp_f_46
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_47
_cmp_f_46:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_47:
    LDA $72
    ORA $73
    BNE _skip_50
    JMP _else_48
_skip_50:
;#CLINE:183
    LDA #$91
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $D0
    LDA $73
    STA $D1
;#CLINE:183
    LDA #$0D
    STA $72
    LDA #$00
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $D2
    LDA $73
    STA $D3
;#CLINE:183
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $CE
    LDA $73
    STA $CF
_else_48:
;#CLINE:184
    LDA $2230
    STA $72
    LDA $2231
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_51
    LDA $73
    CMP $75
    BNE _cmp_f_51
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_52
_cmp_f_51:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_52:
    LDA $72
    ORA $73
    BNE _skip_55
    JMP _else_53
_skip_55:
;#CLINE:184
    LDA #$68
    STA $72
    LDA #$01
    STA $73
    LDA $72
    STA $D0
    LDA $73
    STA $D1
;#CLINE:184
    LDA #$22
    STA $72
    LDA #$00
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $D2
    LDA $73
    STA $D3
;#CLINE:184
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $CE
    LDA $73
    STA $CF
_else_53:
;#CLINE:185
    LDA $2230
    STA $72
    LDA $2231
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_56
    LDA $73
    CMP $75
    BNE _cmp_f_56
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_57
_cmp_f_56:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_57:
    LDA $72
    ORA $73
    BNE _skip_60
    JMP _else_58
_skip_60:
;#CLINE:185
    LDA #$A4
    STA $72
    LDA #$01
    STA $73
    LDA $72
    STA $D0
    LDA $73
    STA $D1
;#CLINE:185
    LDA #$1C
    STA $72
    LDA #$00
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $D2
    LDA $73
    STA $D3
;#CLINE:185
    LDA #$0C
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $CE
    LDA $73
    STA $CF
_else_58:
;#CLINE:186
    LDA $2230
    STA $72
    LDA $2231
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_61
    LDA $73
    CMP $75
    BNE _cmp_f_61
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_62
_cmp_f_61:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_62:
    LDA $72
    ORA $73
    BNE _skip_65
    JMP _else_63
_skip_65:
;#CLINE:186
    LDA #$C8
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $D0
    LDA $73
    STA $D1
;#CLINE:186
    LDA #$37
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $D2
    LDA $73
    STA $D3
;#CLINE:186
    LDA #$12
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $CE
    LDA $73
    STA $CF
_else_63:
;#CLINE:187
    LDA $2230
    STA $72
    LDA $2231
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_66
    LDA $73
    CMP $75
    BNE _cmp_f_66
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_67
_cmp_f_66:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_67:
    LDA $72
    ORA $73
    BNE _skip_70
    JMP _else_68
_skip_70:
;#CLINE:187
    LDA #$58
    STA $72
    LDA #$02
    STA $73
    LDA $72
    STA $D0
    LDA $73
    STA $D1
;#CLINE:187
    LDA #$1B
    STA $72
    LDA #$00
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $D2
    LDA $73
    STA $D3
;#CLINE:187
    LDA #$12
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $CE
    LDA $73
    STA $CF
_else_68:
;#CLINE:188
    LDA $2230
    STA $72
    LDA $2231
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_74
    EOR #$80
_noov_74:
    BPL _rel_t_71
    JMP _rel_f_72
_rel_t_71:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_73
_rel_f_72:
    STZ $72
    STZ $73
_rel_end_73:
    LDA $72
    ORA $73
    BNE _skip_77
    JMP _else_75
_skip_77:
;#CLINE:189
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:189
    LDA #$98
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0807
;#CLINE:189
    LDA #$9A
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:190
    LDA $2230
    STA $72
    LDA $2231
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_78
    LDA $73
    CMP $75
    BNE _cmp_f_78
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_79
_cmp_f_78:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_79:
    LDA $72
    ORA $73
    BNE _skip_82
    JMP _tern_f_80
_skip_82:
    LDA #$0E
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_81
_tern_f_80:
    LDA #$04
    STA $72
    LDA #$00
    STA $73
_tern_end_81:
    LDA $72
    STA $D4
    LDA $73
    STA $D5
_else_75:
    RTS

_init_audio:
;#CLINE:194
;#CLINE:195
    LDA #$FF
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0801
;#CLINE:196
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2232
    LDA $73
    STA $2233
_for_cond_83:
    LDA $2232
    STA $72
    LDA $2233
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_90
    EOR #$80
_noov_90:
    BMI _rel_t_87
    JMP _rel_f_88
_rel_t_87:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_89
_rel_f_88:
    STZ $72
    STZ $73
_rel_end_89:
    LDA $72
    ORA $73
    BNE _skip_91
    JMP _for_end_86
_skip_91:
    JMP _for_body_85
_for_step_84:
    LDA $2232
    STA $72
    LDA $2233
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $2232
    LDA $73
    STA $2233
    JMP _for_cond_83
_for_body_85:
;#CLINE:197
    LDA $2232
    STA $72
    LDA $2233
    STA $73
    LDA $72
    STA $0800
;#CLINE:197
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:197
    LDA $2232
    STA $72
    LDA $2233
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_92
    LDA $73
    CMP $75
    BNE _cmp_f_92
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_93
_cmp_f_92:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_93:
    LDA $72
    ORA $73
    BNE _skip_96
    JMP _tern_f_94
_skip_96:
    LDA #$FD
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_95
_tern_f_94:
    LDA $2232
    STA $72
    LDA $2233
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_97
    LDA $73
    CMP $75
    BNE _cmp_f_97
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_98
_cmp_f_97:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_98:
    LDA $72
    ORA $73
    BNE _skip_101
    JMP _tern_f_99
_skip_101:
    LDA #$BF
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_100
_tern_f_99:
    LDA #$FF
    STA $72
    LDA #$00
    STA $73
_tern_end_100:
_tern_end_95:
    LDA $72
    STA $0805
;#CLINE:198
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2234
    LDA $73
    STA $2235
_for_cond_102:
    LDA $2234
    STA $72
    LDA $2235
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_109
    EOR #$80
_noov_109:
    BMI _rel_t_106
    JMP _rel_f_107
_rel_t_106:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_108
_rel_f_107:
    STZ $72
    STZ $73
_rel_end_108:
    LDA $72
    ORA $73
    BNE _skip_110
    JMP _for_end_105
_skip_110:
    JMP _for_body_104
_for_step_103:
    LDA $2234
    STA $72
    LDA $2235
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $2234
    LDA $73
    STA $2235
    JMP _for_cond_102
_for_body_104:
;#CLINE:199
    LDA $2232
    STA $72
    LDA $2233
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_114
    EOR #$80
_noov_114:
    BMI _rel_t_111
    JMP _rel_f_112
_rel_t_111:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_113
_rel_f_112:
    STZ $72
    STZ $73
_rel_end_113:
    LDA $72
    ORA $73
    BNE _skip_117
    JMP _else_115
_skip_117:
;#CLINE:199
    LDA $2234
    STA $72
    LDA $2235
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_121
    EOR #$80
_noov_121:
    BMI _rel_t_118
    JMP _rel_f_119
_rel_t_118:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_120
_rel_f_119:
    STZ $72
    STZ $73
_rel_end_120:
    LDA $72
    ORA $73
    BNE _skip_124
    JMP _tern_f_122
_skip_124:
    LDA #$19
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_123
_tern_f_122:
    LDA #$06
    STA $72
    LDA #$00
    STA $73
_tern_end_123:
    LDA $72
    STA $0806
    JMP _endif_116
_else_115:
;#CLINE:200
    LDA $2234
    STA $72
    LDA $2235
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_128
    EOR #$80
_noov_128:
    BMI _rel_t_125
    JMP _rel_f_126
_rel_t_125:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_127
_rel_f_126:
    STZ $72
    STZ $73
_rel_end_127:
    LDA $72
    ORA $73
    BNE _skip_131
    JMP _tern_f_129
_skip_131:
    LDA $2234
    STA $72
    LDA $2235
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    JMP _tern_end_130
_tern_f_129:
    LDA #$3E
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $2234
    STA $72
    LDA $2235
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
_tern_end_130:
    LDA $72
    STA $0806
_endif_116:
    JMP _for_step_103
_for_end_105:
    JMP _for_step_84
_for_end_86:
;#CLINE:203
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:203
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:203
    LDA #$CA
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0805
;#CLINE:203
    LDA #$9C
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0807
;#CLINE:204
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:204
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:204
    LDA #$FF
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0805
;#CLINE:204
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0807
;#CLINE:205
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $CA
    LDA $73
    STA $CB
;#CLINE:205
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $CC
    LDA $73
    STA $CD
;#CLINE:205
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $CE
    LDA $73
    STA $CF
;#CLINE:205
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $D4
    LDA $73
    STA $D5
    RTS

_audio_update:
;#CLINE:208
;#CLINE:209
    LDA $CE
    STA $72
    LDA $CF
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_135
    EOR #$80
_noov_135:
    BMI _rel_f_133
    ORA $78
    BNE _rel_t_132
    JMP _rel_f_133
_rel_t_132:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_134
_rel_f_133:
    STZ $72
    STZ $73
_rel_end_134:
    LDA $72
    ORA $73
    BNE _skip_138
    JMP _else_136
_skip_138:
;#CLINE:210
    LDA $D2
    STA $72
    LDA $D3
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $D0
    STA $72
    LDA $D1
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $D0
    LDA $73
    STA $D1
;#CLINE:211
    LDA $D0
    STA $72
    LDA $D1
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_142
    EOR #$80
_noov_142:
    BMI _rel_t_139
    JMP _rel_f_140
_rel_t_139:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_141
_rel_f_140:
    STZ $72
    STZ $73
_rel_end_141:
    LDA $72
    ORA $73
    BNE _skip_145
    JMP _else_143
_skip_145:
;#CLINE:211
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $D0
    LDA $73
    STA $D1
_else_143:
;#CLINE:212
    LDA $D0
    STA $72
    LDA $D1
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$08
    STA $72
    LDA #$07
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_149
    EOR #$80
_noov_149:
    BMI _rel_f_147
    ORA $78
    BNE _rel_t_146
    JMP _rel_f_147
_rel_t_146:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_148
_rel_f_147:
    STZ $72
    STZ $73
_rel_end_148:
    LDA $72
    ORA $73
    BNE _skip_152
    JMP _else_150
_skip_152:
;#CLINE:212
    LDA #$08
    STA $72
    LDA #$07
    STA $73
    LDA $72
    STA $D0
    LDA $73
    STA $D1
_else_150:
;#CLINE:213
    LDA $CE
    STA $72
    LDA $CF
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$14
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $2236
    LDA $73
    STA $2237
;#CLINE:213
    LDA $2236
    STA $72
    LDA $2237
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$1D
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_156
    EOR #$80
_noov_156:
    BMI _rel_f_154
    ORA $78
    BNE _rel_t_153
    JMP _rel_f_154
_rel_t_153:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_155
_rel_f_154:
    STZ $72
    STZ $73
_rel_end_155:
    LDA $72
    ORA $73
    BNE _skip_159
    JMP _else_157
_skip_159:
;#CLINE:213
    LDA #$1D
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2236
    LDA $73
    STA $2237
_else_157:
;#CLINE:214
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $222A
    LDA $73
    STA $222B
    LDA $D0
    STA $72
    LDA $D1
    STA $73
    LDA $72
    STA $222C
    LDA $73
    STA $222D
    LDA $2236
    STA $72
    LDA $2237
    STA $73
    LDA $72
    STA $222E
    LDA $73
    STA $222F
    JSR _audio_note
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:215
    LDA $CE
    STA $72
    LDA $CF
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $CE
    LDA $73
    STA $CF
;#CLINE:216
    LDA $CE
    STA $72
    LDA $CF
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_160
    LDA $73
    CMP $75
    BNE _cmp_f_160
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_161
_cmp_f_160:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_161:
    LDA $72
    ORA $73
    BNE _skip_164
    JMP _else_162
_skip_164:
;#CLINE:216
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:216
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
_else_162:
_else_136:
;#CLINE:218
    LDA $D4
    STA $72
    LDA $D5
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_168
    EOR #$80
_noov_168:
    BMI _rel_f_166
    ORA $78
    BNE _rel_t_165
    JMP _rel_f_166
_rel_t_165:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_167
_rel_f_166:
    STZ $72
    STZ $73
_rel_end_167:
    LDA $72
    ORA $73
    BNE _skip_171
    JMP _else_169
_skip_171:
;#CLINE:219
    LDA $D4
    STA $72
    LDA $D5
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $D4
    LDA $73
    STA $D5
;#CLINE:219
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:220
    LDA $D4
    STA $72
    LDA $D5
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_175
    EOR #$80
_noov_175:
    BMI _rel_f_173
    ORA $78
    BNE _rel_t_172
    JMP _rel_f_173
_rel_t_172:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_174
_rel_f_173:
    STZ $72
    STZ $73
_rel_end_174:
    LDA $72
    ORA $73
    BNE _skip_178
    JMP _tern_f_176
_skip_178:
    LDA #$80
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $D4
    STA $72
    LDA $D5
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$0E
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    ORA $72
    STA $72
    LDA $75
    ORA $73
    STA $73
    JMP _tern_end_177
_tern_f_176:
    LDA #$00
    STA $72
    LDA #$00
    STA $73
_tern_end_177:
    LDA $72
    STA $0804
_else_169:
;#CLINE:222
    LDA $CA
    STA $72
    LDA $CB
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $CA
    LDA $73
    STA $CB
;#CLINE:223
    LDA $C4
    STA $72
    LDA $C5
    STA $73
    LDA $72
    ORA $73
    BNE _skip_181
    JMP _not_z_179
_skip_181:
    STZ $72
    STZ $73
    JMP _not_end_180
_not_z_179:
    LDA #$01
    STA $72
    STZ $73
_not_end_180:
    LDA $72
    ORA $73
    BNE _skip_184
    JMP _else_182
_skip_184:
;#CLINE:224
    LDA $CA
    STA $72
    LDA $CB
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_185
    LDA $73
    CMP $75
    BNE _cmp_f_185
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_186
_cmp_f_185:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_186:
    LDA $72
    ORA $73
    BNE _skip_189
    JMP _else_187
_skip_189:
;#CLINE:225
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $222A
    LDA $73
    STA $222B
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $CC
    STA $72
    LDA $CD
    STA $73
    ASL $72
    ROL $73
    PLA
    STA $79
    PLA
    STA $78
    CLC
    LDA $72
    ADC $78
    STA $7A
    LDA $73
    ADC $79
    STA $7B
    CLC
    LDA #<(_const_song_lead_11+0)
    ADC $7A
    STA $70
    LDA #>(_const_song_lead_11+0)
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $222C
    LDA $73
    STA $222D
    LDA #$19
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $222E
    LDA $73
    STA $222F
    JSR _audio_note
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:226
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $222A
    LDA $73
    STA $222B
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $CC
    STA $72
    LDA $CD
    STA $73
    ASL $72
    ROL $73
    PLA
    STA $79
    PLA
    STA $78
    CLC
    LDA $72
    ADC $78
    STA $7A
    LDA $73
    ADC $79
    STA $7B
    CLC
    LDA #<(_const_song_bass_12+0)
    ADC $7A
    STA $70
    LDA #>(_const_song_bass_12+0)
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $222C
    LDA $73
    STA $222D
    LDA #$17
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $222E
    LDA $73
    STA $222F
    JSR _audio_note
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:227
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $222A
    LDA $73
    STA $222B
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $CC
    STA $72
    LDA $CD
    STA $73
    ASL $72
    ROL $73
    PLA
    STA $79
    PLA
    STA $78
    CLC
    LDA $72
    ADC $78
    STA $7A
    LDA $73
    ADC $79
    STA $7B
    CLC
    LDA #<(_const_song_arp_13+0)
    ADC $7A
    STA $70
    LDA #>(_const_song_arp_13+0)
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $222C
    LDA $73
    STA $222D
    LDA #$15
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $222E
    LDA $73
    STA $222F
    JSR _audio_note
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:228
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:228
    LDA $CC
    STA $72
    LDA $CD
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_190
    LDA $73
    CMP $75
    BNE _cmp_f_190
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_191
_cmp_f_190:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_191:
    LDA $72
    ORA $73
    BNE _skip_194
    JMP _tern_f_192
_skip_194:
    LDA #$88
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_193
_tern_f_192:
    LDA #$9F
    STA $72
    LDA #$00
    STA $73
_tern_end_193:
    LDA $72
    STA $0807
;#CLINE:229
    LDA $CC
    STA $72
    LDA $CD
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_195
    LDA $73
    CMP $75
    BNE _cmp_f_195
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_196
_cmp_f_195:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_196:
    LDA $72
    ORA $73
    BNE _skip_199
    JMP _tern_f_197
_skip_199:
    LDA #$96
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_198
_tern_f_197:
    LDA #$93
    STA $72
    LDA #$00
    STA $73
_tern_end_198:
    LDA $72
    STA $0804
_else_187:
;#CLINE:231
    LDA $CA
    STA $72
    LDA $CB
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_200
    LDA $73
    CMP $75
    BNE _cmp_f_200
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_201
_cmp_f_200:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_201:
    LDA $72
    ORA $73
    BNE _skip_204
    JMP _else_202
_skip_204:
;#CLINE:231
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:231
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
_else_202:
;#CLINE:232
    LDA $CA
    STA $72
    LDA $CB
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_205
    LDA $73
    CMP $75
    BNE _cmp_f_205
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_206
_cmp_f_205:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_206:
    LDA $72
    ORA $73
    BNE _skip_209
    JMP _else_207
_skip_209:
;#CLINE:232
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:232
    LDA #$94
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:232
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:232
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
_else_207:
_else_182:
;#CLINE:234
    LDA $CA
    STA $72
    LDA $CB
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_213
    EOR #$80
_noov_213:
    BPL _rel_t_210
    JMP _rel_f_211
_rel_t_210:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_212
_rel_f_211:
    STZ $72
    STZ $73
_rel_end_212:
    LDA $72
    ORA $73
    BNE _skip_216
    JMP _else_214
_skip_216:
;#CLINE:234
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $CA
    LDA $73
    STA $CB
;#CLINE:234
    LDA $CC
    STA $72
    LDA $CD
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$1F
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    STA $CC
    LDA $73
    STA $CD
_else_214:
    RTS

_toggle_music:
;#CLINE:237
;#CLINE:238
    LDA $C4
    STA $72
    LDA $C5
    STA $73
    LDA $72
    ORA $73
    BNE _skip_219
    JMP _not_z_217
_skip_219:
    STZ $72
    STZ $73
    JMP _not_end_218
_not_z_217:
    LDA #$01
    STA $72
    STZ $73
_not_end_218:
    LDA $72
    STA $C4
    LDA $73
    STA $C5
;#CLINE:239
    LDA $C4
    STA $72
    LDA $C5
    STA $73
    LDA $72
    ORA $73
    BNE _skip_222
    JMP _else_220
_skip_222:
;#CLINE:239
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2238
    LDA $73
    STA $2239
_for_cond_223:
    LDA $2238
    STA $72
    LDA $2239
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_230
    EOR #$80
_noov_230:
    BMI _rel_t_227
    JMP _rel_f_228
_rel_t_227:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_229
_rel_f_228:
    STZ $72
    STZ $73
_rel_end_229:
    LDA $72
    ORA $73
    BNE _skip_231
    JMP _for_end_226
_skip_231:
    JMP _for_body_225
_for_step_224:
    LDA $2238
    STA $72
    LDA $2239
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $2238
    LDA $73
    STA $2239
    JMP _for_cond_223
_for_body_225:
;#CLINE:239
    LDA $2238
    STA $72
    LDA $2239
    STA $73
    LDA $72
    STA $0800
;#CLINE:239
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
    JMP _for_step_224
_for_end_226:
_else_220:
;#CLINE:240
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $CA
    LDA $73
    STA $CB
    RTS

_init_video:
;#CLINE:243
;#CLINE:244
    JSR _disp_off
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:244
    JSR _load_default_font
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:244
    JSR _clear_board
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:245
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $66
    LDA $73
    STA $67
    JSR _set_color_rgb
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:245
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $66
    LDA $73
    STA $67
    JSR _set_color_rgb
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:246
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $66
    LDA $73
    STA $67
    JSR _set_color_rgb
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:246
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $66
    LDA $73
    STA $67
    JSR _set_color_rgb
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:247
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $223A
    LDA $73
    STA $223B
_for_cond_232:
    LDA $223A
    STA $72
    LDA $223B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_239
    EOR #$80
_noov_239:
    BMI _rel_t_236
    JMP _rel_f_237
_rel_t_236:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_238
_rel_f_237:
    STZ $72
    STZ $73
_rel_end_238:
    LDA $72
    ORA $73
    BNE _skip_240
    JMP _for_end_235
_skip_240:
    JMP _for_body_234
_for_step_233:
    LDA $223A
    STA $72
    LDA $223B
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $223A
    LDA $73
    STA $223B
    JMP _for_cond_232
_for_body_234:
;#CLINE:248
    LDA $223A
    STA $72
    LDA $223B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $66
    LDA $73
    STA $67
    JSR _set_color_rgb
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:249
    LDA $223A
    STA $72
    LDA $223B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA $223A
    STA $72
    LDA $223B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_241
    LDA $73
    CMP $75
    BNE _cmp_f_241
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_242
_cmp_f_241:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_242:
    LDA $72
    ORA $73
    BNE _skip_245
    JMP _tern_f_243
_skip_245:
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_244
_tern_f_243:
    LDA $223A
    STA $72
    LDA $223B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_246
    LDA $73
    CMP $75
    BNE _cmp_f_246
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_247
_cmp_f_246:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_247:
    LDA $72
    ORA $73
    BNE _skip_250
    JMP _tern_f_248
_skip_250:
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_249
_tern_f_248:
    LDA $223A
    STA $72
    LDA $223B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_251
    LDA $73
    CMP $75
    BNE _cmp_f_251
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_252
_cmp_f_251:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_252:
    LDA $72
    ORA $73
    BNE _skip_255
    JMP _tern_f_253
_skip_255:
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_254
_tern_f_253:
    LDA #$02
    STA $72
    LDA #$00
    STA $73
_tern_end_254:
_tern_end_249:
_tern_end_244:
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA $223A
    STA $72
    LDA $223B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_256
    LDA $73
    CMP $75
    BNE _cmp_f_256
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_257
_cmp_f_256:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_257:
    LDA $72
    ORA $73
    BNE _skip_260
    JMP _tern_f_258
_skip_260:
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_259
_tern_f_258:
    LDA $223A
    STA $72
    LDA $223B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_261
    LDA $73
    CMP $75
    BNE _cmp_f_261
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_262
_cmp_f_261:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_262:
    LDA $72
    ORA $73
    BNE _skip_265
    JMP _tern_f_263
_skip_265:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_264
_tern_f_263:
    LDA #$04
    STA $72
    LDA #$00
    STA $73
_tern_end_264:
_tern_end_259:
    LDA $72
    STA $64
    LDA $73
    STA $65
    LDA $223A
    STA $72
    LDA $223B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_266
    LDA $73
    CMP $75
    BNE _cmp_f_266
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_267
_cmp_f_266:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_267:
    LDA $72
    ORA $73
    BNE _skip_270
    JMP _tern_f_268
_skip_270:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_269
_tern_f_268:
    LDA #$07
    STA $72
    LDA #$00
    STA $73
_tern_end_269:
    LDA $72
    STA $66
    LDA $73
    STA $67
    JSR _set_color_rgb
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:250
    LDA $223A
    STA $72
    LDA $223B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $66
    LDA $73
    STA $67
    JSR _set_color_rgb
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:251
    LDA $223A
    STA $72
    LDA $223B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $66
    LDA $73
    STA $67
    JSR _set_color_rgb
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _for_step_233
_for_end_235:
;#CLINE:253
    LDA #$61
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $66
    LDA $73
    STA $67
    JSR _set_color_rgb
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:254
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $223A
    LDA $73
    STA $223B
_for_cond_271:
    LDA $223A
    STA $72
    LDA $223B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_278
    EOR #$80
_noov_278:
    BMI _rel_t_275
    JMP _rel_f_276
_rel_t_275:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_277
_rel_f_276:
    STZ $72
    STZ $73
_rel_end_277:
    LDA $72
    ORA $73
    BNE _skip_279
    JMP _for_end_274
_skip_279:
    JMP _for_body_273
_for_step_272:
    LDA $223A
    STA $72
    LDA $223B
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $223A
    LDA $73
    STA $223B
    JMP _for_cond_271
_for_body_273:
;#CLINE:255
    LDA #$01
    STA $72
    LDA #$01
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $223A
    STA $72
    LDA $223B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA $223A
    STA $72
    LDA $223B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_280
    LDA $73
    CMP $75
    BNE _cmp_f_280
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_281
_cmp_f_280:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_281:
    LDA $72
    ORA $73
    BNE _skip_284
    JMP _tern_f_282
_skip_284:
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_283
_tern_f_282:
    LDA #$00
    STA $72
    LDA #$00
    STA $73
_tern_end_283:
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA $223A
    STA $72
    LDA $223B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_285
    LDA $73
    CMP $75
    BNE _cmp_f_285
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_286
_cmp_f_285:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_286:
    LDA $72
    ORA $73
    BNE _skip_289
    JMP _tern_f_287
_skip_289:
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_288
_tern_f_287:
    LDA $223A
    STA $72
    LDA $223B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_290
    LDA $73
    CMP $75
    BNE _cmp_f_290
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_291
_cmp_f_290:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_291:
    LDA $72
    ORA $73
    BNE _skip_294
    JMP _tern_f_292
_skip_294:
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_293
_tern_f_292:
    LDA #$06
    STA $72
    LDA #$00
    STA $73
_tern_end_293:
_tern_end_288:
    LDA $72
    STA $64
    LDA $73
    STA $65
    LDA $223A
    STA $72
    LDA $223B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_295
    LDA $73
    CMP $75
    BNE _cmp_f_295
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_296
_cmp_f_295:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_296:
    LDA $72
    ORA $73
    BNE _skip_299
    JMP _tern_f_297
_skip_299:
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_298
_tern_f_297:
    LDA #$07
    STA $72
    LDA #$00
    STA $73
_tern_end_298:
    LDA $72
    STA $66
    LDA $73
    STA $67
    JSR _set_color_rgb
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:256
    LDA #$02
    STA $72
    LDA #$01
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $223A
    STA $72
    LDA $223B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $66
    LDA $73
    STA $67
    JSR _set_color_rgb
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:257
    LDA #$03
    STA $72
    LDA #$01
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $223A
    STA $72
    LDA $223B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $66
    LDA $73
    STA $67
    JSR _set_color_rgb
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _for_step_272
_for_end_274:
;#CLINE:259
    LDA #$00
    STA $72
    LDA #$18
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_tile_left_1
    STA $72
    LDA #>_const_tile_left_1
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _load_vram
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:259
    LDA #$10
    STA $72
    LDA #$18
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_tile_mid_2
    STA $72
    LDA #>_const_tile_mid_2
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _load_vram
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:260
    LDA #$20
    STA $72
    LDA #$18
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_tile_right_3
    STA $72
    LDA #>_const_tile_right_3
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _load_vram
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:260
    LDA #$30
    STA $72
    LDA #$18
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_tile_wall_4
    STA $72
    LDA #>_const_tile_wall_4
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _load_vram
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:260
    LDA #$40
    STA $72
    LDA #$18
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_tile_grid_5
    STA $72
    LDA #>_const_tile_grid_5
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _load_vram
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:261
    LDA #$00
    STA $72
    LDA #$40
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_gfx_paddle_6
    STA $72
    LDA #>_const_gfx_paddle_6
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _load_vram
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:261
    LDA #$40
    STA $72
    LDA #$40
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_gfx_ball_7
    STA $72
    LDA #>_const_gfx_ball_7
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _load_vram
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:262
    LDA #$80
    STA $72
    LDA #$40
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_gfx_power_8
    STA $72
    LDA #>_const_gfx_power_8
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _load_vram
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:262
    LDA #$C0
    STA $72
    LDA #$40
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_gfx_flash_9
    STA $72
    LDA #>_const_gfx_flash_9
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _load_vram
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:263
    LDA #$00
    STA $72
    LDA #$41
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_power_W_14
    STA $72
    LDA #>_const_power_W_14
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _load_vram
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:263
    LDA #$40
    STA $72
    LDA #$41
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_power_S_15
    STA $72
    LDA #>_const_power_S_15
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _load_vram
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:264
    LDA #$80
    STA $72
    LDA #$41
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_power_C_16
    STA $72
    LDA #>_const_power_C_16
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _load_vram
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:264
    LDA #$C0
    STA $72
    LDA #$41
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_power_G_17
    STA $72
    LDA #>_const_power_G_17
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _load_vram
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:265
    JSR _hide_sprites
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:266
    LDA #$13
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0000
;#CLINE:266
    LDA #$00
    STA $72
    LDA #$7F
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:266
    LDA #$0F
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0000
;#CLINE:266
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:267
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0000
;#CLINE:267
    LDA #$C8
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
    RTS

_frame_border:
;#CLINE:270
;#CLINE:271
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $223C
    LDA $73
    STA $223D
_for_cond_300:
    LDA $223C
    STA $72
    LDA $223D
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$1C
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_307
    EOR #$80
_noov_307:
    BMI _rel_t_304
    JMP _rel_f_305
_rel_t_304:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_306
_rel_f_305:
    STZ $72
    STZ $73
_rel_end_306:
    LDA $72
    ORA $73
    BNE _skip_308
    JMP _for_end_303
_skip_308:
    JMP _for_body_302
_for_step_301:
    LDA $223C
    STA $72
    LDA $223D
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $223C
    LDA $73
    STA $223D
    JMP _for_cond_300
_for_body_302:
;#CLINE:272
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $DC
    LDA $73
    STA $DD
    LDA $223C
    STA $72
    LDA $223D
    STA $73
    LDA $72
    STA $DE
    LDA $73
    STA $DF
    LDA #$83
    STA $72
    LDA #$41
    STA $73
    LDA $72
    STA $E0
    LDA $73
    STA $E1
    JSR _tile_at
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:272
    LDA #$1E
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $DC
    LDA $73
    STA $DD
    LDA $223C
    STA $72
    LDA $223D
    STA $73
    LDA $72
    STA $DE
    LDA $73
    STA $DF
    LDA #$83
    STA $72
    LDA #$41
    STA $73
    LDA $72
    STA $E0
    LDA $73
    STA $E1
    JSR _tile_at
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:273
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $223E
    LDA $73
    STA $223F
_for_cond_309:
    LDA $223E
    STA $72
    LDA $223F
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$1E
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_316
    EOR #$80
_noov_316:
    BMI _rel_t_313
    JMP _rel_f_314
_rel_t_313:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_315
_rel_f_314:
    STZ $72
    STZ $73
_rel_end_315:
    LDA $72
    ORA $73
    BNE _skip_317
    JMP _for_end_312
_skip_317:
    JMP _for_body_311
_for_step_310:
    LDA $223E
    STA $72
    LDA $223F
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $223E
    LDA $73
    STA $223F
    JMP _for_cond_309
_for_body_311:
;#CLINE:273
    LDA $223E
    STA $72
    LDA $223F
    STA $73
    LDA $72
    STA $DC
    LDA $73
    STA $DD
    LDA $223C
    STA $72
    LDA $223D
    STA $73
    LDA $72
    STA $DE
    LDA $73
    STA $DF
    LDA #$84
    STA $72
    LDA #$61
    STA $73
    LDA $72
    STA $E0
    LDA $73
    STA $E1
    JSR _tile_at
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _for_step_310
_for_end_312:
    JMP _for_step_301
_for_end_303:
;#CLINE:275
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $223E
    LDA $73
    STA $223F
_for_cond_318:
    LDA $223E
    STA $72
    LDA $223F
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$1F
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_325
    EOR #$80
_noov_325:
    BMI _rel_t_322
    JMP _rel_f_323
_rel_t_322:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_324
_rel_f_323:
    STZ $72
    STZ $73
_rel_end_324:
    LDA $72
    ORA $73
    BNE _skip_326
    JMP _for_end_321
_skip_326:
    JMP _for_body_320
_for_step_319:
    LDA $223E
    STA $72
    LDA $223F
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $223E
    LDA $73
    STA $223F
    JMP _for_cond_318
_for_body_320:
;#CLINE:275
    LDA $223E
    STA $72
    LDA $223F
    STA $73
    LDA $72
    STA $DC
    LDA $73
    STA $DD
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $DE
    LDA $73
    STA $DF
    LDA #$83
    STA $72
    LDA #$41
    STA $73
    LDA $72
    STA $E0
    LDA $73
    STA $E1
    JSR _tile_at
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _for_step_319
_for_end_321:
;#CLINE:276
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    JSR _set_font_pal
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:277
    LDA #<_str_327
    STA $72
    LDA #>_str_327
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$0A
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
    RTS

_draw_hud:
;#CLINE:280
    LDA #<_str_328
    STA $72
    LDA #>_str_328
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:280
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $66
    LDA $73
    STA $67
    JSR _put_number
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:281
    LDA #<_str_329
    STA $72
    LDA #>_str_329
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$0B
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:281
    LDA $88
    STA $72
    LDA $89
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$0E
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $66
    LDA $73
    STA $67
    JSR _put_number
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:282
    LDA #<_str_330
    STA $72
    LDA #>_str_330
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$15
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:282
    LDA $84
    STA $72
    LDA $85
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$17
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $66
    LDA $73
    STA $67
    JSR _put_number
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:283
    LDA #<_str_331
    STA $72
    LDA #>_str_331
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$1A
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:283
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$1C
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $66
    LDA $73
    STA $67
    JSR _put_number
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:284
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C8
    LDA $73
    STA $C9
    RTS

_footer:
;#CLINE:287
    LDA #<_str_332
    STA $72
    LDA #>_str_332
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$1D
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
    RTS

_draw_brick:
;#CLINE:290
;#CLINE:291
    LDA $2240
    STA $72
    LDA $2241
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_div16
    LDA $72
    STA $2242
    LDA $73
    STA $2243
;#CLINE:291
    LDA $2240
    STA $72
    LDA $2241
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $2242
    STA $72
    LDA $2243
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    LDA $72
    STA $2244
    LDA $73
    STA $2245
;#CLINE:291
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $2244
    STA $72
    LDA $2245
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $2246
    LDA $73
    STA $2247
;#CLINE:292
    LDA $2242
    STA $72
    LDA $2243
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $2246
    STA $72
    LDA $2247
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $D8
    LDA $73
    STA $D9
    JSR _vram_at
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:293
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2240
    STA $72
    LDA $2241
    STA $73
    PLA
    STA $79
    PLA
    STA $78
    CLC
    LDA $72
    ADC $78
    STA $7A
    LDA $73
    ADC $79
    STA $7B
    CLC
    LDA #$00
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_333
    LDA $73
    CMP $75
    BNE _cmp_f_333
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_334
_cmp_f_333:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_334:
    LDA $72
    ORA $73
    BNE _skip_337
    JMP _else_335
_skip_337:
;#CLINE:294
    LDA #$84
    STA $72
    LDA #$61
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:294
    LDA #$84
    STA $72
    LDA #$61
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:294
    LDA #$84
    STA $72
    LDA #$61
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:294
    LDA #$84
    STA $72
    LDA #$61
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _endif_336
_else_335:
;#CLINE:296
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2240
    STA $72
    LDA $2241
    STA $73
    PLA
    STA $79
    PLA
    STA $78
    CLC
    LDA $72
    ADC $78
    STA $7A
    LDA $73
    ADC $79
    STA $7B
    CLC
    LDA #$00
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
    LDA $72
    STA $2248
    LDA $73
    STA $2249
;#CLINE:296
    LDA $2248
    STA $72
    LDA $2249
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$09
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_338
    LDA $73
    CMP $75
    BNE _cmp_f_338
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_339
_cmp_f_338:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_339:
    LDA $72
    ORA $73
    BNE _skip_342
    JMP _else_340
_skip_342:
;#CLINE:296
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2248
    LDA $73
    STA $2249
_else_340:
;#CLINE:297
    LDA $2248
    STA $72
    LDA $2249
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    LDA $72
    STA $2248
    LDA $73
    STA $2249
;#CLINE:298
    LDA $2248
    STA $72
    LDA $2249
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$80
    STA $72
    LDA #$01
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    ORA $72
    STA $72
    LDA $75
    ORA $73
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:298
    LDA $2248
    STA $72
    LDA $2249
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$81
    STA $72
    LDA #$01
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    ORA $72
    STA $72
    LDA $75
    ORA $73
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:299
    LDA $2248
    STA $72
    LDA $2249
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$81
    STA $72
    LDA #$01
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    ORA $72
    STA $72
    LDA $75
    ORA $73
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:299
    LDA $2248
    STA $72
    LDA $2249
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$82
    STA $72
    LDA #$01
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    ORA $72
    STA $72
    LDA $75
    ORA $73
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
_endif_336:
    RTS

_ready_ball:
;#CLINE:303
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $80
    LDA $73
    STA $81
;#CLINE:303
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $98
    LDA $73
    STA $99
;#CLINE:303
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $9A
    LDA $73
    STA $9B
;#CLINE:304
    LDA $90
    STA $72
    LDA $91
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $92
    STA $72
    LDA $93
    STA $73
    LSR $73
    ROR $72
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    LDA $72
    STA $94
    LDA $73
    STA $95
;#CLINE:305
    LDA #$CA
    STA $72
    LDA #$00
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    LDA $72
    STA $96
    LDA $73
    STA $97
;#CLINE:306
    LDA $94
    STA $72
    LDA $95
    STA $73
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LDA $72
    STA $A0
    LDA $73
    STA $A1
;#CLINE:306
    LDA #$CA
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A2
    LDA $73
    STA $A3
;#CLINE:306
    LDA $A0
    STA $72
    LDA $A1
    STA $73
    LDA $72
    STA $A4
    LDA $73
    STA $A5
;#CLINE:306
    LDA #$CA
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A6
    LDA $73
    STA $A7
;#CLINE:307
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $8A
    LDA $73
    STA $8B
    RTS

_load_stage:
;#CLINE:310
;#CLINE:311
    JSR _clear_board
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:311
    JSR _frame_border
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:312
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $8C
    LDA $73
    STA $8D
;#CLINE:312
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $8E
    LDA $73
    STA $8F
;#CLINE:312
    LDA #$70
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $90
    LDA $73
    STA $91
;#CLINE:312
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $92
    LDA $73
    STA $93
;#CLINE:313
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A8
    LDA $73
    STA $A9
;#CLINE:313
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $AA
    LDA $73
    STA $AB
;#CLINE:313
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $AC
    LDA $73
    STA $AD
;#CLINE:313
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $AE
    LDA $73
    STA $AF
;#CLINE:313
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $B4
    LDA $73
    STA $B5
;#CLINE:313
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BC
    LDA $73
    STA $BD
;#CLINE:314
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $224A
    LDA $73
    STA $224B
_for_cond_343:
    LDA $224A
    STA $72
    LDA $224B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$2A
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_350
    EOR #$80
_noov_350:
    BMI _rel_t_347
    JMP _rel_f_348
_rel_t_347:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_349
_rel_f_348:
    STZ $72
    STZ $73
_rel_end_349:
    LDA $72
    ORA $73
    BNE _skip_351
    JMP _for_end_346
_skip_351:
    JMP _for_body_345
_for_step_344:
    LDA $224A
    STA $72
    LDA $224B
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $224A
    LDA $73
    STA $224B
    JMP _for_cond_343
_for_body_345:
;#CLINE:315
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $224A
    STA $72
    LDA $224B
    STA $73
    PLA
    STA $79
    PLA
    STA $78
    CLC
    LDA $72
    ADC $78
    STA $7A
    LDA $73
    ADC $79
    STA $7B
    CLC
    LDA #$00
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$2A
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $224A
    STA $72
    LDA $224B
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    ASL $72
    ROL $73
    PLA
    STA $79
    PLA
    STA $78
    CLC
    LDA $72
    ADC $78
    STA $7A
    LDA $73
    ADC $79
    STA $7B
    CLC
    LDA #<(_const_stage_data_10+0)
    ADC $7A
    STA $70
    LDA #>(_const_stage_data_10+0)
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:316
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $224A
    STA $72
    LDA $224B
    STA $73
    PLA
    STA $79
    PLA
    STA $78
    CLC
    LDA $72
    ADC $78
    STA $7A
    LDA $73
    ADC $79
    STA $7B
    CLC
    LDA #$00
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_355
    EOR #$80
_noov_355:
    BMI _rel_f_353
    ORA $78
    BNE _rel_t_352
    JMP _rel_f_353
_rel_t_352:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_354
_rel_f_353:
    STZ $72
    STZ $73
_rel_end_354:
    LDA $72
    ORA $73
    BNE _skip_358
    JMP _and_false_356
_skip_358:
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $224A
    STA $72
    LDA $224B
    STA $73
    PLA
    STA $79
    PLA
    STA $78
    CLC
    LDA $72
    ADC $78
    STA $7A
    LDA $73
    ADC $79
    STA $7B
    CLC
    LDA #$00
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$09
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_359
    LDA $73
    CMP $75
    BNE _cmp_f_359
    LDA #$00
    STA $72
    STZ $73
    JMP _cmp_end_360
_cmp_f_359:
    LDA #$01
    STA $72
    STZ $73
_cmp_end_360:
    LDA $72
    ORA $73
    BNE _skip_361
    JMP _and_false_356
_skip_361:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_357
_and_false_356:
    STZ $72
    STZ $73
_and_end_357:
    LDA $72
    ORA $73
    BNE _skip_364
    JMP _else_362
_skip_364:
;#CLINE:316
    LDA $8C
    STA $72
    LDA $8D
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $8C
    LDA $73
    STA $8D
_else_362:
;#CLINE:317
    LDA $224A
    STA $72
    LDA $224B
    STA $73
    LDA $72
    STA $2240
    LDA $73
    STA $2241
    JSR _draw_brick
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _for_step_344
_for_end_346:
;#CLINE:319
    JSR _ready_ball
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:319
    JSR _draw_hud
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:319
    JSR _footer
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:320
    LDA #<_str_365
    STA $72
    LDA #>_str_365
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$09
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$19
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
    RTS

_title_screen:
;#CLINE:323
    JSR _clear_board
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:323
    JSR _hide_sprites
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:323
    JSR _frame_border
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:324
    LDA #<_str_366
    STA $72
    LDA #>_str_366
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:325
    LDA #<_str_367
    STA $72
    LDA #>_str_367
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$09
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:326
    LDA #<_str_368
    STA $72
    LDA #>_str_368
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$0C
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:327
    LDA #<_str_369
    STA $72
    LDA #>_str_369
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$0F
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:328
    LDA #<_str_370
    STA $72
    LDA #>_str_370
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$11
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:329
    LDA #<_str_371
    STA $72
    LDA #>_str_371
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$14
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:330
    LDA #<_str_372
    STA $72
    LDA #>_str_372
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$16
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:331
    LDA #<_str_373
    STA $72
    LDA #>_str_373
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$19
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:332
    LDA #<_str_374
    STA $72
    LDA #>_str_374
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$1B
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:333
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $80
    LDA $73
    STA $81
;#CLINE:333
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C2
    LDA $73
    STA $C3
    RTS

_lose_ball:
;#CLINE:336
    LDA $84
    STA $72
    LDA $85
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $84
    LDA $73
    STA $85
;#CLINE:336
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C8
    LDA $73
    STA $C9
;#CLINE:336
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2230
    LDA $73
    STA $2231
    JSR _effect
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:336
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $B4
    LDA $73
    STA $B5
;#CLINE:337
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A8
    LDA $73
    STA $A9
;#CLINE:337
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $AA
    LDA $73
    STA $AB
;#CLINE:337
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $AC
    LDA $73
    STA $AD
;#CLINE:337
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $AE
    LDA $73
    STA $AF
;#CLINE:337
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $92
    LDA $73
    STA $93
;#CLINE:338
    LDA $84
    STA $72
    LDA $85
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_375
    LDA $73
    CMP $75
    BNE _cmp_f_375
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_376
_cmp_f_375:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_376:
    LDA $72
    ORA $73
    BNE _skip_379
    JMP _else_377
_skip_379:
;#CLINE:339
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $80
    LDA $73
    STA $81
;#CLINE:339
    LDA #$3C
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $D6
    LDA $73
    STA $D7
;#CLINE:339
    JSR _hide_sprites
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:340
    LDA #<_str_380
    STA $72
    LDA #>_str_380
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$0B
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$12
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:340
    LDA #<_str_381
    STA $72
    LDA #>_str_381
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$15
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _endif_378
_else_377:
;#CLINE:342
    JSR _ready_ball
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:342
    LDA #<_str_382
    STA $72
    LDA #>_str_382
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$09
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$19
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
_endif_378:
    RTS

_catch_power:
;#CLINE:346
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2230
    LDA $73
    STA $2231
    JSR _effect
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:347
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_383
    LDA $73
    CMP $75
    BNE _cmp_f_383
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_384
_cmp_f_383:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_384:
    LDA $72
    ORA $73
    BNE _skip_387
    JMP _else_385
_skip_387:
;#CLINE:347
    LDA #$D0
    STA $72
    LDA #$02
    STA $73
    LDA $72
    STA $A8
    LDA $73
    STA $A9
;#CLINE:347
    LDA #$30
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $92
    LDA $73
    STA $93
;#CLINE:347
    LDA #<_str_388
    STA $72
    LDA #>_str_388
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$1B
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_385:
;#CLINE:348
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_389
    LDA $73
    CMP $75
    BNE _cmp_f_389
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_390
_cmp_f_389:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_390:
    LDA $72
    ORA $73
    BNE _skip_393
    JMP _else_391
_skip_393:
;#CLINE:348
    LDA #$58
    STA $72
    LDA #$02
    STA $73
    LDA $72
    STA $AA
    LDA $73
    STA $AB
;#CLINE:348
    LDA #<_str_394
    STA $72
    LDA #>_str_394
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$1B
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_391:
;#CLINE:349
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_395
    LDA $73
    CMP $75
    BNE _cmp_f_395
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_396
_cmp_f_395:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_396:
    LDA $72
    ORA $73
    BNE _skip_399
    JMP _else_397
_skip_399:
;#CLINE:349
    LDA #$58
    STA $72
    LDA #$02
    STA $73
    LDA $72
    STA $AC
    LDA $73
    STA $AD
;#CLINE:349
    LDA #<_str_400
    STA $72
    LDA #>_str_400
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$1B
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_397:
;#CLINE:350
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_401
    LDA $73
    CMP $75
    BNE _cmp_f_401
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_402
_cmp_f_401:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_402:
    LDA $72
    ORA $73
    BNE _skip_405
    JMP _else_403
_skip_405:
;#CLINE:350
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $AE
    LDA $73
    STA $AF
;#CLINE:350
    LDA #<_str_406
    STA $72
    LDA #>_str_406
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$1B
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_403:
;#CLINE:351
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $B4
    LDA $73
    STA $B5
    RTS

_strike_brick:
;#CLINE:354
;#CLINE:355
    LDA $224C
    STA $72
    LDA $224D
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_410
    EOR #$80
_noov_410:
    BMI _rel_t_407
    JMP _rel_f_408
_rel_t_407:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_409
_rel_f_408:
    STZ $72
    STZ $73
_rel_end_409:
    LDA $72
    ORA $73
    BEQ _skip_413
    JMP _or_true_411
_skip_413:
    LDA $224C
    STA $72
    LDA $224D
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$F0
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_417
    EOR #$80
_noov_417:
    BPL _rel_t_414
    JMP _rel_f_415
_rel_t_414:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_416
_rel_f_415:
    STZ $72
    STZ $73
_rel_end_416:
    LDA $72
    ORA $73
    BEQ _skip_418
    JMP _or_true_411
_skip_418:
    STZ $72
    STZ $73
    JMP _or_end_412
_or_true_411:
    LDA #$01
    STA $72
    STZ $73
_or_end_412:
    LDA $72
    ORA $73
    BEQ _skip_421
    JMP _or_true_419
_skip_421:
    LDA $224E
    STA $72
    LDA $224F
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$30
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_425
    EOR #$80
_noov_425:
    BMI _rel_t_422
    JMP _rel_f_423
_rel_t_422:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_424
_rel_f_423:
    STZ $72
    STZ $73
_rel_end_424:
    LDA $72
    ORA $73
    BEQ _skip_426
    JMP _or_true_419
_skip_426:
    STZ $72
    STZ $73
    JMP _or_end_420
_or_true_419:
    LDA #$01
    STA $72
    STZ $73
_or_end_420:
    LDA $72
    ORA $73
    BEQ _skip_429
    JMP _or_true_427
_skip_429:
    LDA $224E
    STA $72
    LDA $224F
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$60
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_433
    EOR #$80
_noov_433:
    BPL _rel_t_430
    JMP _rel_f_431
_rel_t_430:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_432
_rel_f_431:
    STZ $72
    STZ $73
_rel_end_432:
    LDA $72
    ORA $73
    BEQ _skip_434
    JMP _or_true_427
_skip_434:
    STZ $72
    STZ $73
    JMP _or_end_428
_or_true_427:
    LDA #$01
    STA $72
    STZ $73
_or_end_428:
    LDA $72
    ORA $73
    BNE _skip_437
    JMP _else_435
_skip_437:
;#CLINE:355
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $76
    LDA $73
    STA $77
    RTS
_else_435:
;#CLINE:356
    LDA $224C
    STA $72
    LDA $224D
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LDA $72
    STA $2252
    LDA $73
    STA $2253
;#CLINE:356
    LDA $224E
    STA $72
    LDA $224F
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$30
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LDA $72
    STA $2250
    LDA $73
    STA $2251
;#CLINE:357
    LDA $2250
    STA $72
    LDA $2251
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $2250
    STA $72
    LDA $2251
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $2252
    STA $72
    LDA $2253
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $2254
    LDA $73
    STA $2255
;#CLINE:357
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2254
    STA $72
    LDA $2255
    STA $73
    PLA
    STA $79
    PLA
    STA $78
    CLC
    LDA $72
    ADC $78
    STA $7A
    LDA $73
    ADC $79
    STA $7B
    CLC
    LDA #$00
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
    LDA $72
    STA $2256
    LDA $73
    STA $2257
;#CLINE:358
    LDA $2256
    STA $72
    LDA $2257
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_438
    LDA $73
    CMP $75
    BNE _cmp_f_438
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_439
_cmp_f_438:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_439:
    LDA $72
    ORA $73
    BNE _skip_442
    JMP _else_440
_skip_442:
;#CLINE:358
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $76
    LDA $73
    STA $77
    RTS
_else_440:
;#CLINE:359
    LDA $9E
    STA $72
    LDA $9F
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$30
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $2250
    STA $72
    LDA $2251
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_443
    LDA $73
    CMP $75
    BNE _cmp_f_443
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_444
_cmp_f_443:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_444:
    LDA $72
    ORA $73
    BNE _skip_447
    JMP _else_445
_skip_447:
;#CLINE:359
    LDA $98
    STA $72
    LDA $99
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $98
    LDA $73
    STA $99
    JMP _endif_446
_else_445:
;#CLINE:360
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $9A
    LDA $73
    STA $9B
_endif_446:
;#CLINE:361
    LDA $2256
    STA $72
    LDA $2257
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$09
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_448
    LDA $73
    CMP $75
    BNE _cmp_f_448
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_449
_cmp_f_448:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_449:
    LDA $72
    ORA $73
    BNE _skip_452
    JMP _else_450
_skip_452:
;#CLINE:361
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2230
    LDA $73
    STA $2231
    JSR _effect
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:361
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $76
    LDA $73
    STA $77
    RTS
_else_450:
;#CLINE:362
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2254
    STA $72
    LDA $2255
    STA $73
    PLA
    STA $79
    PLA
    STA $78
    CLC
    LDA $72
    ADC $78
    STA $7A
    LDA $73
    ADC $79
    STA $7B
    CLC
    LDA #$00
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA $2256
    STA $72
    LDA $2257
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:363
    LDA $2254
    STA $72
    LDA $2255
    STA $73
    LDA $72
    STA $2240
    LDA $73
    STA $2241
    JSR _draw_brick
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:364
    LDA $224C
    STA $72
    LDA $224D
    STA $73
    LDA $72
    STA $B8
    LDA $73
    STA $B9
;#CLINE:364
    LDA $224E
    STA $72
    LDA $224F
    STA $73
    LDA $72
    STA $BA
    LDA $73
    STA $BB
;#CLINE:364
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BC
    LDA $73
    STA $BD
;#CLINE:365
    LDA $2256
    STA $72
    LDA $2257
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_453
    LDA $73
    CMP $75
    BNE _cmp_f_453
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_454
_cmp_f_453:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_454:
    LDA $72
    ORA $73
    BNE _skip_457
    JMP _else_455
_skip_457:
;#CLINE:366
    LDA $8C
    STA $72
    LDA $8D
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $8C
    LDA $73
    STA $8D
;#CLINE:366
    LDA $8E
    STA $72
    LDA $8F
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $8E
    LDA $73
    STA $8F
;#CLINE:366
    LDA $8A
    STA $72
    LDA $8B
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $8A
    LDA $73
    STA $8B
;#CLINE:367
    LDA $8A
    STA $72
    LDA $8B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_461
    EOR #$80
_noov_461:
    BMI _rel_f_459
    ORA $78
    BNE _rel_t_458
    JMP _rel_f_459
_rel_t_458:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_460
_rel_f_459:
    STZ $72
    STZ $73
_rel_end_460:
    LDA $72
    ORA $73
    BNE _skip_464
    JMP _else_462
_skip_464:
;#CLINE:367
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $8A
    LDA $73
    STA $8B
_else_462:
;#CLINE:368
    LDA $8A
    STA $72
    LDA $8B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$0A
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $86
    STA $72
    LDA $87
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $86
    LDA $73
    STA $87
;#CLINE:368
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $88
    STA $72
    LDA $89
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_468
    EOR #$80
_noov_468:
    BMI _rel_f_466
    ORA $78
    BNE _rel_t_465
    JMP _rel_f_466
_rel_t_465:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_467
_rel_f_466:
    STZ $72
    STZ $73
_rel_end_467:
    LDA $72
    ORA $73
    BNE _skip_471
    JMP _else_469
_skip_471:
;#CLINE:368
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    STA $88
    LDA $73
    STA $89
_else_469:
;#CLINE:368
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C8
    LDA $73
    STA $C9
;#CLINE:368
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2230
    LDA $73
    STA $2231
    JSR _effect
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:369
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_472
    LDA $73
    CMP $75
    BNE _cmp_f_472
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_473
_cmp_f_472:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_473:
    LDA $72
    ORA $73
    BNE _skip_476
    JMP _and_false_474
_skip_476:
    LDA $8E
    STA $72
    LDA $8F
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_477
    LDA $73
    CMP $75
    BNE _cmp_f_477
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_478
_cmp_f_477:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_478:
    LDA $72
    ORA $73
    BNE _skip_479
    JMP _and_false_474
_skip_479:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_475
_and_false_474:
    STZ $72
    STZ $73
_and_end_475:
    LDA $72
    ORA $73
    BNE _skip_482
    JMP _else_480
_skip_482:
;#CLINE:370
    LDA $8E
    STA $72
    LDA $8F
    STA $73
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $82
    STA $72
    LDA $83
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    STA $B4
    LDA $73
    STA $B5
;#CLINE:370
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $B4
    LDA $73
    STA $B5
;#CLINE:371
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $2252
    STA $72
    LDA $2253
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $B0
    LDA $73
    STA $B1
;#CLINE:371
    LDA $224E
    STA $72
    LDA $224F
    STA $73
    LDA $72
    STA $B2
    LDA $73
    STA $B3
;#CLINE:371
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $B6
    LDA $73
    STA $B7
_else_480:
    JMP _endif_456
_else_455:
;#CLINE:373
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2230
    LDA $73
    STA $2231
    JSR _effect
    LDA $76
    STA $72
    LDA $77
    STA $73
_endif_456:
;#CLINE:374
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $76
    LDA $73
    STA $77
    RTS
    RTS

_step_ball:
;#CLINE:377
;#CLINE:378
    LDA $94
    STA $72
    LDA $95
    STA $73
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LDA $72
    STA $9C
    LDA $73
    STA $9D
;#CLINE:378
    LDA $96
    STA $72
    LDA $97
    STA $73
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LDA $72
    STA $9E
    LDA $73
    STA $9F
;#CLINE:379
    LDA $AA
    STA $72
    LDA $AB
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_486
    EOR #$80
_noov_486:
    BMI _rel_f_484
    ORA $78
    BNE _rel_t_483
    JMP _rel_f_484
_rel_t_483:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_485
_rel_f_484:
    STZ $72
    STZ $73
_rel_end_485:
    LDA $72
    ORA $73
    BNE _skip_489
    JMP _else_487
_skip_489:
;#CLINE:380
    LDA $98
    STA $72
    LDA $99
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_493
    EOR #$80
_noov_493:
    BMI _rel_t_490
    JMP _rel_f_491
_rel_t_490:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_492
_rel_f_491:
    STZ $72
    STZ $73
_rel_end_492:
    LDA $72
    ORA $73
    BNE _skip_496
    JMP _else_494
_skip_496:
;#CLINE:380
    LDA $98
    STA $72
    LDA $99
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_div16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $94
    STA $72
    LDA $95
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    LDA $72
    STA $94
    LDA $73
    STA $95
    JMP _endif_495
_else_494:
;#CLINE:380
    LDA $98
    STA $72
    LDA $99
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_div16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $94
    STA $72
    LDA $95
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $94
    LDA $73
    STA $95
_endif_495:
;#CLINE:381
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_500
    EOR #$80
_noov_500:
    BMI _rel_t_497
    JMP _rel_f_498
_rel_t_497:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_499
_rel_f_498:
    STZ $72
    STZ $73
_rel_end_499:
    LDA $72
    ORA $73
    BNE _skip_503
    JMP _else_501
_skip_503:
;#CLINE:381
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_div16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $96
    STA $72
    LDA $97
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    LDA $72
    STA $96
    LDA $73
    STA $97
    JMP _endif_502
_else_501:
;#CLINE:381
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_div16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $96
    STA $72
    LDA $97
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $96
    LDA $73
    STA $97
_endif_502:
    JMP _endif_488
_else_487:
;#CLINE:383
    LDA $98
    STA $72
    LDA $99
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_507
    EOR #$80
_noov_507:
    BMI _rel_t_504
    JMP _rel_f_505
_rel_t_504:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_506
_rel_f_505:
    STZ $72
    STZ $73
_rel_end_506:
    LDA $72
    ORA $73
    BNE _skip_510
    JMP _else_508
_skip_510:
;#CLINE:383
    LDA $98
    STA $72
    LDA $99
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_div16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $94
    STA $72
    LDA $95
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    LDA $72
    STA $94
    LDA $73
    STA $95
    JMP _endif_509
_else_508:
;#CLINE:383
    LDA $98
    STA $72
    LDA $99
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_div16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $94
    STA $72
    LDA $95
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $94
    LDA $73
    STA $95
_endif_509:
;#CLINE:384
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_514
    EOR #$80
_noov_514:
    BMI _rel_t_511
    JMP _rel_f_512
_rel_t_511:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_513
_rel_f_512:
    STZ $72
    STZ $73
_rel_end_513:
    LDA $72
    ORA $73
    BNE _skip_517
    JMP _else_515
_skip_517:
;#CLINE:384
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_div16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $96
    STA $72
    LDA $97
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    LDA $72
    STA $96
    LDA $73
    STA $97
    JMP _endif_516
_else_515:
;#CLINE:384
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_div16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $96
    STA $72
    LDA $97
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $96
    LDA $73
    STA $97
_endif_516:
_endif_488:
;#CLINE:386
    LDA $94
    STA $72
    LDA $95
    STA $73
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LDA $72
    STA $2258
    LDA $73
    STA $2259
;#CLINE:386
    LDA $96
    STA $72
    LDA $97
    STA $73
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LDA $72
    STA $225A
    LDA $73
    STA $225B
;#CLINE:387
    LDA $2258
    STA $72
    LDA $2259
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$14
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_521
    EOR #$80
_noov_521:
    BMI _rel_t_518
    JMP _rel_f_519
_rel_t_518:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_520
_rel_f_519:
    STZ $72
    STZ $73
_rel_end_520:
    LDA $72
    ORA $73
    BNE _skip_524
    JMP _else_522
_skip_524:
;#CLINE:387
    LDA #$14
    STA $72
    LDA #$00
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    LDA $72
    STA $94
    LDA $73
    STA $95
;#CLINE:387
    LDA $98
    STA $72
    LDA $99
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $98
    LDA $73
    STA $99
;#CLINE:387
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2230
    LDA $73
    STA $2231
    JSR _effect
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_522:
;#CLINE:388
    LDA $2258
    STA $72
    LDA $2259
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$EB
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_528
    EOR #$80
_noov_528:
    BMI _rel_f_526
    ORA $78
    BNE _rel_t_525
    JMP _rel_f_526
_rel_t_525:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_527
_rel_f_526:
    STZ $72
    STZ $73
_rel_end_527:
    LDA $72
    ORA $73
    BNE _skip_531
    JMP _else_529
_skip_531:
;#CLINE:388
    LDA #$EB
    STA $72
    LDA #$00
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    LDA $72
    STA $94
    LDA $73
    STA $95
;#CLINE:388
    LDA $98
    STA $72
    LDA $99
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $98
    LDA $73
    STA $99
;#CLINE:388
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2230
    LDA $73
    STA $2231
    JSR _effect
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_529:
;#CLINE:389
    LDA $225A
    STA $72
    LDA $225B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$24
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_535
    EOR #$80
_noov_535:
    BMI _rel_t_532
    JMP _rel_f_533
_rel_t_532:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_534
_rel_f_533:
    STZ $72
    STZ $73
_rel_end_534:
    LDA $72
    ORA $73
    BNE _skip_538
    JMP _else_536
_skip_538:
;#CLINE:389
    LDA #$24
    STA $72
    LDA #$00
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    LDA $72
    STA $96
    LDA $73
    STA $97
;#CLINE:389
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $9A
    LDA $73
    STA $9B
;#CLINE:389
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2230
    LDA $73
    STA $2231
    JSR _effect
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_536:
;#CLINE:390
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_542
    EOR #$80
_noov_542:
    BMI _rel_f_540
    ORA $78
    BNE _rel_t_539
    JMP _rel_f_540
_rel_t_539:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_541
_rel_f_540:
    STZ $72
    STZ $73
_rel_end_541:
    LDA $72
    ORA $73
    BNE _skip_545
    JMP _and_false_543
_skip_545:
    LDA $225A
    STA $72
    LDA $225B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$CF
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_549
    EOR #$80
_noov_549:
    BPL _rel_t_546
    JMP _rel_f_547
_rel_t_546:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_548
_rel_f_547:
    STZ $72
    STZ $73
_rel_end_548:
    LDA $72
    ORA $73
    BNE _skip_550
    JMP _and_false_543
_skip_550:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_544
_and_false_543:
    STZ $72
    STZ $73
_and_end_544:
    LDA $72
    ORA $73
    BNE _skip_553
    JMP _and_false_551
_skip_553:
    LDA $9E
    STA $72
    LDA $9F
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$CF
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_557
    EOR #$80
_noov_557:
    BMI _rel_t_554
    JMP _rel_f_555
_rel_t_554:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_556
_rel_f_555:
    STZ $72
    STZ $73
_rel_end_556:
    LDA $72
    ORA $73
    BNE _skip_558
    JMP _and_false_551
_skip_558:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_552
_and_false_551:
    STZ $72
    STZ $73
_and_end_552:
    LDA $72
    ORA $73
    BNE _skip_561
    JMP _and_false_559
_skip_561:
    LDA $2258
    STA $72
    LDA $2259
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $90
    STA $72
    LDA $91
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_565
    EOR #$80
_noov_565:
    BPL _rel_t_562
    JMP _rel_f_563
_rel_t_562:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_564
_rel_f_563:
    STZ $72
    STZ $73
_rel_end_564:
    LDA $72
    ORA $73
    BNE _skip_566
    JMP _and_false_559
_skip_566:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_560
_and_false_559:
    STZ $72
    STZ $73
_and_end_560:
    LDA $72
    ORA $73
    BNE _skip_569
    JMP _and_false_567
_skip_569:
    LDA $2258
    STA $72
    LDA $2259
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $90
    STA $72
    LDA $91
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $92
    STA $72
    LDA $93
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_573
    EOR #$80
_noov_573:
    BMI _rel_t_570
    ORA $78
    BEQ _rel_t_570
    JMP _rel_f_571
_rel_t_570:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_572
_rel_f_571:
    STZ $72
    STZ $73
_rel_end_572:
    LDA $72
    ORA $73
    BNE _skip_574
    JMP _and_false_567
_skip_574:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_568
_and_false_567:
    STZ $72
    STZ $73
_and_end_568:
    LDA $72
    ORA $73
    BNE _skip_577
    JMP _else_575
_skip_577:
;#CLINE:391
    LDA $90
    STA $72
    LDA $91
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $92
    STA $72
    LDA $93
    STA $73
    LSR $73
    ROR $72
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $2260
    LDA $73
    STA $2261
;#CLINE:391
    LDA $2258
    STA $72
    LDA $2259
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $2260
    STA $72
    LDA $2261
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    LDA $72
    STA $2262
    LDA $73
    STA $2263
;#CLINE:392
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $C2
    STA $72
    LDA $C3
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $2264
    LDA $73
    STA $2265
;#CLINE:393
    LDA $2264
    STA $72
    LDA $2265
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $9A
    LDA $73
    STA $9B
;#CLINE:394
    LDA $2262
    STA $72
    LDA $2263
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$09
    STA $72
    LDA #$00
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_581
    EOR #$80
_noov_581:
    BMI _rel_t_578
    JMP _rel_f_579
_rel_t_578:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_580
_rel_f_579:
    STZ $72
    STZ $73
_rel_end_580:
    LDA $72
    ORA $73
    BNE _skip_584
    JMP _else_582
_skip_584:
;#CLINE:394
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $98
    LDA $73
    STA $99
    JMP _endif_583
_else_582:
;#CLINE:395
    LDA $2262
    STA $72
    LDA $2263
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_588
    EOR #$80
_noov_588:
    BMI _rel_t_585
    JMP _rel_f_586
_rel_t_585:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_587
_rel_f_586:
    STZ $72
    STZ $73
_rel_end_587:
    LDA $72
    ORA $73
    BNE _skip_591
    JMP _else_589
_skip_591:
;#CLINE:395
    LDA #$14
    STA $72
    LDA #$00
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $98
    LDA $73
    STA $99
    JMP _endif_590
_else_589:
;#CLINE:396
    LDA $2262
    STA $72
    LDA $2263
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$09
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_595
    EOR #$80
_noov_595:
    BMI _rel_f_593
    ORA $78
    BNE _rel_t_592
    JMP _rel_f_593
_rel_t_592:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_594
_rel_f_593:
    STZ $72
    STZ $73
_rel_end_594:
    LDA $72
    ORA $73
    BNE _skip_598
    JMP _else_596
_skip_598:
;#CLINE:396
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $98
    LDA $73
    STA $99
    JMP _endif_597
_else_596:
;#CLINE:397
    LDA $2262
    STA $72
    LDA $2263
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_602
    EOR #$80
_noov_602:
    BMI _rel_f_600
    ORA $78
    BNE _rel_t_599
    JMP _rel_f_600
_rel_t_599:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_601
_rel_f_600:
    STZ $72
    STZ $73
_rel_end_601:
    LDA $72
    ORA $73
    BNE _skip_605
    JMP _else_603
_skip_605:
;#CLINE:397
    LDA #$14
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $98
    LDA $73
    STA $99
    JMP _endif_604
_else_603:
;#CLINE:398
    LDA $98
    STA $72
    LDA $99
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_609
    EOR #$80
_noov_609:
    BMI _rel_t_606
    JMP _rel_f_607
_rel_t_606:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_608
_rel_f_607:
    STZ $72
    STZ $73
_rel_end_608:
    LDA $72
    ORA $73
    BNE _skip_612
    JMP _tern_f_610
_skip_612:
    LDA #$0A
    STA $72
    LDA #$00
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    JMP _tern_end_611
_tern_f_610:
    LDA #$0A
    STA $72
    LDA #$00
    STA $73
_tern_end_611:
    LDA $72
    STA $98
    LDA $73
    STA $99
_endif_604:
_endif_597:
_endif_590:
_endif_583:
;#CLINE:399
    LDA #$CE
    STA $72
    LDA #$00
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    LDA $72
    STA $96
    LDA $73
    STA $97
;#CLINE:399
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $8A
    LDA $73
    STA $8B
;#CLINE:399
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2230
    LDA $73
    STA $2231
    JSR _effect
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:400
    LDA $AC
    STA $72
    LDA $AD
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_616
    EOR #$80
_noov_616:
    BMI _rel_f_614
    ORA $78
    BNE _rel_t_613
    JMP _rel_f_614
_rel_t_613:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_615
_rel_f_614:
    STZ $72
    STZ $73
_rel_end_615:
    LDA $72
    ORA $73
    BNE _skip_619
    JMP _else_617
_skip_619:
;#CLINE:400
    JSR _ready_ball
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:400
    LDA #<_str_620
    STA $72
    LDA #>_str_620
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$19
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_617:
;#CLINE:401
    RTS
_else_575:
;#CLINE:403
    LDA $225A
    STA $72
    LDA $225B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$DE
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_624
    EOR #$80
_noov_624:
    BMI _rel_f_622
    ORA $78
    BNE _rel_t_621
    JMP _rel_f_622
_rel_t_621:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_623
_rel_f_622:
    STZ $72
    STZ $73
_rel_end_623:
    LDA $72
    ORA $73
    BNE _skip_627
    JMP _else_625
_skip_627:
;#CLINE:404
    LDA $AE
    STA $72
    LDA $AF
    STA $73
    LDA $72
    ORA $73
    BNE _skip_630
    JMP _else_628
_skip_630:
;#CLINE:404
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $AE
    LDA $73
    STA $AF
;#CLINE:404
    LDA #$DD
    STA $72
    LDA #$00
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    LDA $72
    STA $96
    LDA $73
    STA $97
;#CLINE:404
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $9A
    LDA $73
    STA $9B
;#CLINE:404
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2230
    LDA $73
    STA $2231
    JSR _effect
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:404
    LDA #<_str_631
    STA $72
    LDA #>_str_631
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$1B
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _endif_629
_else_628:
;#CLINE:405
    JSR _lose_ball
    LDA $76
    STA $72
    LDA $77
    STA $73
_endif_629:
;#CLINE:406
    RTS
_else_625:
;#CLINE:408
    LDA $225A
    STA $72
    LDA $225B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$2C
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_635
    EOR #$80
_noov_635:
    BPL _rel_t_632
    JMP _rel_f_633
_rel_t_632:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_634
_rel_f_633:
    STZ $72
    STZ $73
_rel_end_634:
    LDA $72
    ORA $73
    BNE _skip_638
    JMP _and_false_636
_skip_638:
    LDA $225A
    STA $72
    LDA $225B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$63
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_642
    EOR #$80
_noov_642:
    BMI _rel_t_639
    ORA $78
    BEQ _rel_t_639
    JMP _rel_f_640
_rel_t_639:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_641
_rel_f_640:
    STZ $72
    STZ $73
_rel_end_641:
    LDA $72
    ORA $73
    BNE _skip_643
    JMP _and_false_636
_skip_643:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_637
_and_false_636:
    STZ $72
    STZ $73
_and_end_637:
    LDA $72
    ORA $73
    BNE _skip_646
    JMP _else_644
_skip_646:
;#CLINE:409
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_650
    EOR #$80
_noov_650:
    BMI _rel_f_648
    ORA $78
    BNE _rel_t_647
    JMP _rel_f_648
_rel_t_647:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_649
_rel_f_648:
    STZ $72
    STZ $73
_rel_end_649:
    LDA $72
    ORA $73
    BNE _skip_653
    JMP _tern_f_651
_skip_653:
    LDA $225A
    STA $72
    LDA $225B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    JMP _tern_end_652
_tern_f_651:
    LDA $225A
    STA $72
    LDA $225B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
_tern_end_652:
    LDA $72
    STA $225C
    LDA $73
    STA $225D
;#CLINE:410
    LDA $2258
    STA $72
    LDA $2259
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    LDA $72
    STA $224C
    LDA $73
    STA $224D
    LDA $225C
    STA $72
    LDA $225D
    STA $73
    LDA $72
    STA $224E
    LDA $73
    STA $224F
    JSR _strike_brick
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    STA $225E
    LDA $73
    STA $225F
;#CLINE:411
    LDA $225E
    STA $72
    LDA $225F
    STA $73
    LDA $72
    ORA $73
    BNE _skip_656
    JMP _not_z_654
_skip_656:
    STZ $72
    STZ $73
    JMP _not_end_655
_not_z_654:
    LDA #$01
    STA $72
    STZ $73
_not_end_655:
    LDA $72
    ORA $73
    BNE _skip_659
    JMP _else_657
_skip_659:
;#CLINE:411
    LDA $2258
    STA $72
    LDA $2259
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $224C
    LDA $73
    STA $224D
    LDA $225C
    STA $72
    LDA $225D
    STA $73
    LDA $72
    STA $224E
    LDA $73
    STA $224F
    JSR _strike_brick
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    STA $225E
    LDA $73
    STA $225F
_else_657:
;#CLINE:412
    LDA $225E
    STA $72
    LDA $225F
    STA $73
    LDA $72
    ORA $73
    BNE _skip_662
    JMP _else_660
_skip_662:
;#CLINE:412
    LDA $9C
    STA $72
    LDA $9D
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    LDA $72
    STA $94
    LDA $73
    STA $95
;#CLINE:412
    LDA $9E
    STA $72
    LDA $9F
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    LDA $72
    STA $96
    LDA $73
    STA $97
_else_660:
_else_644:
    RTS

_update_play:
;#CLINE:416
;#CLINE:417
    LDA $BE
    STA $72
    LDA $BF
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    ORA $73
    BNE _skip_665
    JMP _tern_f_663
_skip_665:
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_664
_tern_f_663:
    LDA #$04
    STA $72
    LDA #$00
    STA $73
_tern_end_664:
    LDA $72
    STA $2266
    LDA $73
    STA $2267
;#CLINE:418
    LDA $BE
    STA $72
    LDA $BF
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$80
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    ORA $73
    BNE _skip_668
    JMP _else_666
_skip_668:
;#CLINE:418
    LDA $2266
    STA $72
    LDA $2267
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $90
    STA $72
    LDA $91
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    LDA $72
    STA $90
    LDA $73
    STA $91
_else_666:
;#CLINE:419
    LDA $BE
    STA $72
    LDA $BF
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    ORA $73
    BNE _skip_671
    JMP _else_669
_skip_671:
;#CLINE:419
    LDA $2266
    STA $72
    LDA $2267
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $90
    STA $72
    LDA $91
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $90
    LDA $73
    STA $91
_else_669:
;#CLINE:420
    LDA $90
    STA $72
    LDA $91
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_675
    EOR #$80
_noov_675:
    BMI _rel_t_672
    JMP _rel_f_673
_rel_t_672:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_674
_rel_f_673:
    STZ $72
    STZ $73
_rel_end_674:
    LDA $72
    ORA $73
    BNE _skip_678
    JMP _else_676
_skip_678:
;#CLINE:420
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $90
    LDA $73
    STA $91
_else_676:
;#CLINE:421
    LDA $90
    STA $72
    LDA $91
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$F0
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $92
    STA $72
    LDA $93
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_682
    EOR #$80
_noov_682:
    BMI _rel_f_680
    ORA $78
    BNE _rel_t_679
    JMP _rel_f_680
_rel_t_679:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_681
_rel_f_680:
    STZ $72
    STZ $73
_rel_end_681:
    LDA $72
    ORA $73
    BNE _skip_685
    JMP _else_683
_skip_685:
;#CLINE:421
    LDA #$F0
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $92
    STA $72
    LDA $93
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    LDA $72
    STA $90
    LDA $73
    STA $91
_else_683:
;#CLINE:422
    LDA $A8
    STA $72
    LDA $A9
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_689
    EOR #$80
_noov_689:
    BMI _rel_f_687
    ORA $78
    BNE _rel_t_686
    JMP _rel_f_687
_rel_t_686:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_688
_rel_f_687:
    STZ $72
    STZ $73
_rel_end_688:
    LDA $72
    ORA $73
    BNE _skip_692
    JMP _else_690
_skip_692:
;#CLINE:422
    LDA $A8
    STA $72
    LDA $A9
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $A8
    LDA $73
    STA $A9
;#CLINE:422
    LDA $A8
    STA $72
    LDA $A9
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_693
    LDA $73
    CMP $75
    BNE _cmp_f_693
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_694
_cmp_f_693:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_694:
    LDA $72
    ORA $73
    BNE _skip_697
    JMP _else_695
_skip_697:
;#CLINE:422
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $92
    LDA $73
    STA $93
;#CLINE:422
    LDA #<_str_698
    STA $72
    LDA #>_str_698
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$1B
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_695:
_else_690:
;#CLINE:423
    LDA $AA
    STA $72
    LDA $AB
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_702
    EOR #$80
_noov_702:
    BMI _rel_f_700
    ORA $78
    BNE _rel_t_699
    JMP _rel_f_700
_rel_t_699:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_701
_rel_f_700:
    STZ $72
    STZ $73
_rel_end_701:
    LDA $72
    ORA $73
    BNE _skip_705
    JMP _else_703
_skip_705:
;#CLINE:423
    LDA $AA
    STA $72
    LDA $AB
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $AA
    LDA $73
    STA $AB
_else_703:
;#CLINE:424
    LDA $AC
    STA $72
    LDA $AD
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_709
    EOR #$80
_noov_709:
    BMI _rel_f_707
    ORA $78
    BNE _rel_t_706
    JMP _rel_f_707
_rel_t_706:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_708
_rel_f_707:
    STZ $72
    STZ $73
_rel_end_708:
    LDA $72
    ORA $73
    BNE _skip_712
    JMP _else_710
_skip_712:
;#CLINE:424
    LDA $AC
    STA $72
    LDA $AD
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $AC
    LDA $73
    STA $AD
_else_710:
;#CLINE:425
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_713
    LDA $73
    CMP $75
    BNE _cmp_f_713
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_714
_cmp_f_713:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_714:
    LDA $72
    ORA $73
    BNE _skip_717
    JMP _else_715
_skip_717:
;#CLINE:426
    LDA $94
    STA $72
    LDA $95
    STA $73
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LDA $72
    STA $A0
    LDA $73
    STA $A1
;#CLINE:426
    LDA $96
    STA $72
    LDA $97
    STA $73
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LDA $72
    STA $A2
    LDA $73
    STA $A3
;#CLINE:426
    LDA $A0
    STA $72
    LDA $A1
    STA $73
    LDA $72
    STA $A4
    LDA $73
    STA $A5
;#CLINE:426
    LDA $A2
    STA $72
    LDA $A3
    STA $73
    LDA $72
    STA $A6
    LDA $73
    STA $A7
;#CLINE:427
    LDA $90
    STA $72
    LDA $91
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $92
    STA $72
    LDA $93
    STA $73
    LSR $73
    ROR $72
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    LDA $72
    STA $94
    LDA $73
    STA $95
;#CLINE:427
    LDA #$CA
    STA $72
    LDA #$00
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    LDA $72
    STA $96
    LDA $73
    STA $97
;#CLINE:428
    LDA $C0
    STA $72
    LDA $C1
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    ORA $73
    BNE _skip_720
    JMP _else_718
_skip_720:
;#CLINE:428
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $80
    LDA $73
    STA $81
;#CLINE:428
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $C2
    STA $72
    LDA $C3
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $9A
    LDA $73
    STA $9B
;#CLINE:428
    LDA #<_str_721
    STA $72
    LDA #>_str_721
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$19
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:428
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2230
    LDA $73
    STA $2231
    JSR _effect
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_718:
    JMP _endif_716
_else_715:
;#CLINE:430
    LDA $A0
    STA $72
    LDA $A1
    STA $73
    LDA $72
    STA $A4
    LDA $73
    STA $A5
;#CLINE:430
    LDA $A2
    STA $72
    LDA $A3
    STA $73
    LDA $72
    STA $A6
    LDA $73
    STA $A7
;#CLINE:430
    LDA $94
    STA $72
    LDA $95
    STA $73
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LDA $72
    STA $A0
    LDA $73
    STA $A1
;#CLINE:430
    LDA $96
    STA $72
    LDA $97
    STA $73
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LDA $72
    STA $A2
    LDA $73
    STA $A3
;#CLINE:431
    JSR _step_ball
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:431
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_722
    LDA $73
    CMP $75
    BNE _cmp_f_722
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_723
_cmp_f_722:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_723:
    LDA $72
    ORA $73
    BNE _skip_726
    JMP _else_724
_skip_726:
;#CLINE:431
    JSR _step_ball
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_724:
_endif_716:
;#CLINE:433
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_730
    EOR #$80
_noov_730:
    BMI _rel_f_728
    ORA $78
    BNE _rel_t_727
    JMP _rel_f_728
_rel_t_727:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_729
_rel_f_728:
    STZ $72
    STZ $73
_rel_end_729:
    LDA $72
    ORA $73
    BNE _skip_733
    JMP _else_731
_skip_733:
;#CLINE:434
    LDA $B6
    STA $72
    LDA $B7
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $B6
    LDA $73
    STA $B7
;#CLINE:434
    LDA $B6
    STA $72
    LDA $B7
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_734
    LDA $73
    CMP $75
    BNE _cmp_f_734
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_735
_cmp_f_734:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_735:
    LDA $72
    ORA $73
    BNE _skip_738
    JMP _else_736
_skip_738:
;#CLINE:434
    LDA $B2
    STA $72
    LDA $B3
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $B2
    LDA $73
    STA $B3
_else_736:
;#CLINE:435
    LDA $B2
    STA $72
    LDA $B3
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$C9
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_742
    EOR #$80
_noov_742:
    BPL _rel_t_739
    JMP _rel_f_740
_rel_t_739:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_741
_rel_f_740:
    STZ $72
    STZ $73
_rel_end_741:
    LDA $72
    ORA $73
    BNE _skip_745
    JMP _and_false_743
_skip_745:
    LDA $B2
    STA $72
    LDA $B3
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$D8
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_749
    EOR #$80
_noov_749:
    BMI _rel_t_746
    ORA $78
    BEQ _rel_t_746
    JMP _rel_f_747
_rel_t_746:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_748
_rel_f_747:
    STZ $72
    STZ $73
_rel_end_748:
    LDA $72
    ORA $73
    BNE _skip_750
    JMP _and_false_743
_skip_750:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_744
_and_false_743:
    STZ $72
    STZ $73
_and_end_744:
    LDA $72
    ORA $73
    BNE _skip_753
    JMP _and_false_751
_skip_753:
    LDA $B0
    STA $72
    LDA $B1
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$0C
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $90
    STA $72
    LDA $91
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_757
    EOR #$80
_noov_757:
    BPL _rel_t_754
    JMP _rel_f_755
_rel_t_754:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_756
_rel_f_755:
    STZ $72
    STZ $73
_rel_end_756:
    LDA $72
    ORA $73
    BNE _skip_758
    JMP _and_false_751
_skip_758:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_752
_and_false_751:
    STZ $72
    STZ $73
_and_end_752:
    LDA $72
    ORA $73
    BNE _skip_761
    JMP _and_false_759
_skip_761:
    LDA $B0
    STA $72
    LDA $B1
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $90
    STA $72
    LDA $91
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $92
    STA $72
    LDA $93
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_765
    EOR #$80
_noov_765:
    BMI _rel_t_762
    ORA $78
    BEQ _rel_t_762
    JMP _rel_f_763
_rel_t_762:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_764
_rel_f_763:
    STZ $72
    STZ $73
_rel_end_764:
    LDA $72
    ORA $73
    BNE _skip_766
    JMP _and_false_759
_skip_766:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_760
_and_false_759:
    STZ $72
    STZ $73
_and_end_760:
    LDA $72
    ORA $73
    BNE _skip_769
    JMP _else_767
_skip_769:
;#CLINE:435
    JSR _catch_power
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_767:
;#CLINE:436
    LDA $B2
    STA $72
    LDA $B3
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$E0
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_773
    EOR #$80
_noov_773:
    BMI _rel_f_771
    ORA $78
    BNE _rel_t_770
    JMP _rel_f_771
_rel_t_770:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_772
_rel_f_771:
    STZ $72
    STZ $73
_rel_end_772:
    LDA $72
    ORA $73
    BNE _skip_776
    JMP _else_774
_skip_776:
;#CLINE:436
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $B4
    LDA $73
    STA $B5
_else_774:
_else_731:
;#CLINE:438
    LDA $8C
    STA $72
    LDA $8D
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_777
    LDA $73
    CMP $75
    BNE _cmp_f_777
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_778
_cmp_f_777:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_778:
    LDA $72
    ORA $73
    BNE _skip_781
    JMP _and_false_779
_skip_781:
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_782
    LDA $73
    CMP $75
    BNE _cmp_f_782
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_783
_cmp_f_782:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_783:
    LDA $72
    ORA $73
    BNE _skip_784
    JMP _and_false_779
_skip_784:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_780
_and_false_779:
    STZ $72
    STZ $73
_and_end_780:
    LDA $72
    ORA $73
    BNE _skip_787
    JMP _else_785
_skip_787:
;#CLINE:439
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $80
    LDA $73
    STA $81
;#CLINE:439
    LDA #$5A
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $D6
    LDA $73
    STA $D7
;#CLINE:439
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2230
    LDA $73
    STA $2231
    JSR _effect
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:439
    LDA #$64
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$32
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $86
    STA $72
    LDA $87
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $86
    LDA $73
    STA $87
;#CLINE:440
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $88
    STA $72
    LDA $89
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_791
    EOR #$80
_noov_791:
    BMI _rel_f_789
    ORA $78
    BNE _rel_t_788
    JMP _rel_f_789
_rel_t_788:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_790
_rel_f_789:
    STZ $72
    STZ $73
_rel_end_790:
    LDA $72
    ORA $73
    BNE _skip_794
    JMP _else_792
_skip_794:
;#CLINE:440
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    STA $88
    LDA $73
    STA $89
_else_792:
;#CLINE:440
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C8
    LDA $73
    STA $C9
;#CLINE:441
    LDA #<_str_795
    STA $72
    LDA #>_str_795
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$09
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$12
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:441
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $B4
    LDA $73
    STA $B5
_else_785:
    RTS

_render_actors:
;#CLINE:445
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_796
    LDA $73
    CMP $75
    BNE _cmp_f_796
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_797
_cmp_f_796:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_797:
    LDA $72
    ORA $73
    BEQ _skip_800
    JMP _or_true_798
_skip_800:
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_801
    LDA $73
    CMP $75
    BNE _cmp_f_801
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_802
_cmp_f_801:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_802:
    LDA $72
    ORA $73
    BEQ _skip_803
    JMP _or_true_798
_skip_803:
    STZ $72
    STZ $73
    JMP _or_end_799
_or_true_798:
    LDA #$01
    STA $72
    STZ $73
_or_end_799:
    LDA $72
    ORA $73
    BEQ _skip_806
    JMP _or_true_804
_skip_806:
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_807
    LDA $73
    CMP $75
    BNE _cmp_f_807
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_808
_cmp_f_807:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_808:
    LDA $72
    ORA $73
    BEQ _skip_809
    JMP _or_true_804
_skip_809:
    STZ $72
    STZ $73
    JMP _or_end_805
_or_true_804:
    LDA #$01
    STA $72
    STZ $73
_or_end_805:
    LDA $72
    ORA $73
    BNE _skip_812
    JMP _else_810
_skip_812:
;#CLINE:445
    RTS
_else_810:
;#CLINE:446
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $E2
    LDA $73
    STA $E3
    LDA $90
    STA $72
    LDA $91
    STA $73
    LDA $72
    STA $E4
    LDA $73
    STA $E5
    LDA #$D0
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $E6
    LDA $73
    STA $E7
    LDA #$00
    STA $72
    LDA #$02
    STA $73
    LDA $72
    STA $E8
    LDA $73
    STA $E9
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $EA
    LDA $73
    STA $EB
    JSR _sprite
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:447
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $E2
    LDA $73
    STA $E3
    LDA $90
    STA $72
    LDA $91
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $E4
    LDA $73
    STA $E5
    LDA #$D0
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $E6
    LDA $73
    STA $E7
    LDA #$00
    STA $72
    LDA #$02
    STA $73
    LDA $72
    STA $E8
    LDA $73
    STA $E9
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $EA
    LDA $73
    STA $EB
    JSR _sprite
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:448
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $E2
    LDA $73
    STA $E3
    LDA $92
    STA $72
    LDA $93
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$30
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_813
    LDA $73
    CMP $75
    BNE _cmp_f_813
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_814
_cmp_f_813:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_814:
    LDA $72
    ORA $73
    BNE _skip_817
    JMP _tern_f_815
_skip_817:
    LDA $90
    STA $72
    LDA $91
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    JMP _tern_end_816
_tern_f_815:
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
_tern_end_816:
    LDA $72
    STA $E4
    LDA $73
    STA $E5
    LDA $92
    STA $72
    LDA $93
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$30
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_818
    LDA $73
    CMP $75
    BNE _cmp_f_818
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_819
_cmp_f_818:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_819:
    LDA $72
    ORA $73
    BNE _skip_822
    JMP _tern_f_820
_skip_822:
    LDA #$D0
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_821
_tern_f_820:
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
_tern_end_821:
    LDA $72
    STA $E6
    LDA $73
    STA $E7
    LDA #$00
    STA $72
    LDA #$02
    STA $73
    LDA $72
    STA $E8
    LDA $73
    STA $E9
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $EA
    LDA $73
    STA $EB
    JSR _sprite
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:449
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $E2
    LDA $73
    STA $E3
    LDA $94
    STA $72
    LDA $95
    STA $73
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    LDA $72
    STA $E4
    LDA $73
    STA $E5
    LDA $96
    STA $72
    LDA $97
    STA $73
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    LDA $72
    STA $E6
    LDA $73
    STA $E7
    LDA #$02
    STA $72
    LDA #$02
    STA $73
    LDA $72
    STA $E8
    LDA $73
    STA $E9
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $EA
    LDA $73
    STA $EB
    JSR _sprite
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:450
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $E2
    LDA $73
    STA $E3
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_823
    LDA $73
    CMP $75
    BNE _cmp_f_823
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_824
_cmp_f_823:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_824:
    LDA $72
    ORA $73
    BNE _skip_827
    JMP _tern_f_825
_skip_827:
    LDA $A0
    STA $72
    LDA $A1
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    JMP _tern_end_826
_tern_f_825:
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
_tern_end_826:
    LDA $72
    STA $E4
    LDA $73
    STA $E5
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_828
    LDA $73
    CMP $75
    BNE _cmp_f_828
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_829
_cmp_f_828:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_829:
    LDA $72
    ORA $73
    BNE _skip_832
    JMP _tern_f_830
_skip_832:
    LDA $A2
    STA $72
    LDA $A3
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    JMP _tern_end_831
_tern_f_830:
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
_tern_end_831:
    LDA $72
    STA $E6
    LDA $73
    STA $E7
    LDA #$02
    STA $72
    LDA #$02
    STA $73
    LDA $72
    STA $E8
    LDA $73
    STA $E9
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $EA
    LDA $73
    STA $EB
    JSR _sprite
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:451
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $E2
    LDA $73
    STA $E3
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_833
    LDA $73
    CMP $75
    BNE _cmp_f_833
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_834
_cmp_f_833:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_834:
    LDA $72
    ORA $73
    BNE _skip_837
    JMP _tern_f_835
_skip_837:
    LDA $A4
    STA $72
    LDA $A5
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    JMP _tern_end_836
_tern_f_835:
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
_tern_end_836:
    LDA $72
    STA $E4
    LDA $73
    STA $E5
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_838
    LDA $73
    CMP $75
    BNE _cmp_f_838
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_839
_cmp_f_838:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_839:
    LDA $72
    ORA $73
    BNE _skip_842
    JMP _tern_f_840
_skip_842:
    LDA $A6
    STA $72
    LDA $A7
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    JMP _tern_end_841
_tern_f_840:
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
_tern_end_841:
    LDA $72
    STA $E6
    LDA $73
    STA $E7
    LDA #$02
    STA $72
    LDA #$02
    STA $73
    LDA $72
    STA $E8
    LDA $73
    STA $E9
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $EA
    LDA $73
    STA $EB
    JSR _sprite
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:452
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $E2
    LDA $73
    STA $E3
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_846
    EOR #$80
_noov_846:
    BMI _rel_f_844
    ORA $78
    BNE _rel_t_843
    JMP _rel_f_844
_rel_t_843:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_845
_rel_f_844:
    STZ $72
    STZ $73
_rel_end_845:
    LDA $72
    ORA $73
    BNE _skip_849
    JMP _tern_f_847
_skip_849:
    LDA $B0
    STA $72
    LDA $B1
    STA $73
    JMP _tern_end_848
_tern_f_847:
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
_tern_end_848:
    LDA $72
    STA $E4
    LDA $73
    STA $E5
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_853
    EOR #$80
_noov_853:
    BMI _rel_f_851
    ORA $78
    BNE _rel_t_850
    JMP _rel_f_851
_rel_t_850:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_852
_rel_f_851:
    STZ $72
    STZ $73
_rel_end_852:
    LDA $72
    ORA $73
    BNE _skip_856
    JMP _tern_f_854
_skip_856:
    LDA $B2
    STA $72
    LDA $B3
    STA $73
    JMP _tern_end_855
_tern_f_854:
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
_tern_end_855:
    LDA $72
    STA $E6
    LDA $73
    STA $E7
    LDA #$08
    STA $72
    LDA #$02
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_860
    EOR #$80
_noov_860:
    BMI _rel_f_858
    ORA $78
    BNE _rel_t_857
    JMP _rel_f_858
_rel_t_857:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_859
_rel_f_858:
    STZ $72
    STZ $73
_rel_end_859:
    LDA $72
    ORA $73
    BNE _skip_863
    JMP _tern_f_861
_skip_863:
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    JMP _tern_end_862
_tern_f_861:
    LDA #$00
    STA $72
    LDA #$00
    STA $73
_tern_end_862:
    ASL $72
    ROL $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $E8
    LDA $73
    STA $E9
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_864
    LDA $73
    CMP $75
    BNE _cmp_f_864
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_865
_cmp_f_864:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_865:
    LDA $72
    ORA $73
    BNE _skip_868
    JMP _tern_f_866
_skip_868:
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_867
_tern_f_866:
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
_tern_end_867:
    LDA $72
    STA $EA
    LDA $73
    STA $EB
    JSR _sprite
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:453
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $E2
    LDA $73
    STA $E3
    LDA $BC
    STA $72
    LDA $BD
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_872
    EOR #$80
_noov_872:
    BMI _rel_f_870
    ORA $78
    BNE _rel_t_869
    JMP _rel_f_870
_rel_t_869:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_871
_rel_f_870:
    STZ $72
    STZ $73
_rel_end_871:
    LDA $72
    ORA $73
    BNE _skip_875
    JMP _tern_f_873
_skip_875:
    LDA $B8
    STA $72
    LDA $B9
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    JMP _tern_end_874
_tern_f_873:
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
_tern_end_874:
    LDA $72
    STA $E4
    LDA $73
    STA $E5
    LDA $BC
    STA $72
    LDA $BD
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_879
    EOR #$80
_noov_879:
    BMI _rel_f_877
    ORA $78
    BNE _rel_t_876
    JMP _rel_f_877
_rel_t_876:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_878
_rel_f_877:
    STZ $72
    STZ $73
_rel_end_878:
    LDA $72
    ORA $73
    BNE _skip_882
    JMP _tern_f_880
_skip_882:
    LDA $BA
    STA $72
    LDA $BB
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    JMP _tern_end_881
_tern_f_880:
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
_tern_end_881:
    LDA $72
    STA $E6
    LDA $73
    STA $E7
    LDA #$06
    STA $72
    LDA #$02
    STA $73
    LDA $72
    STA $E8
    LDA $73
    STA $E9
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $EA
    LDA $73
    STA $EB
    JSR _sprite
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:454
    LDA $BC
    STA $72
    LDA $BD
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_886
    EOR #$80
_noov_886:
    BMI _rel_f_884
    ORA $78
    BNE _rel_t_883
    JMP _rel_f_884
_rel_t_883:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_885
_rel_f_884:
    STZ $72
    STZ $73
_rel_end_885:
    LDA $72
    ORA $73
    BNE _skip_889
    JMP _else_887
_skip_889:
;#CLINE:454
    LDA $BC
    STA $72
    LDA $BD
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $BC
    LDA $73
    STA $BD
_else_887:
    RTS

_main:
;#CLINE:457
    JSR _init_video
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:457
    JSR _init_audio
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:457
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $88
    LDA $73
    STA $89
;#CLINE:457
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C4
    LDA $73
    STA $C5
;#CLINE:457
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C6
    LDA $73
    STA $C7
;#CLINE:458
    JSR _title_screen
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:459
_while_start_890:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    ORA $73
    BNE _skip_892
    JMP _while_end_891
_skip_892:
;#CLINE:460
    JSR _vsync
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:460
    LDA $C6
    STA $72
    LDA $C7
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$FF
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    STA $C6
    LDA $73
    STA $C7
;#CLINE:460
    JSR _audio_update
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:461
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    JSR _joy
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    STA $BE
    LDA $73
    STA $BF
;#CLINE:461
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    JSR _joytrg
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    STA $C0
    LDA $73
    STA $C1
;#CLINE:462
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_893
    LDA $73
    CMP $75
    BNE _cmp_f_893
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_894
_cmp_f_893:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_894:
    LDA $72
    ORA $73
    BNE _skip_897
    JMP _else_895
_skip_897:
;#CLINE:463
    LDA $C0
    STA $72
    LDA $C1
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    ORA $73
    BNE _skip_900
    JMP _else_898
_skip_900:
;#CLINE:463
    LDA $C2
    STA $72
    LDA $C3
    STA $73
    LDA $72
    ORA $73
    BNE _skip_903
    JMP _not_z_901
_skip_903:
    STZ $72
    STZ $73
    JMP _not_end_902
_not_z_901:
    LDA #$01
    STA $72
    STZ $73
_not_end_902:
    LDA $72
    STA $C2
    LDA $73
    STA $C3
;#CLINE:463
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2230
    LDA $73
    STA $2231
    JSR _effect
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_898:
;#CLINE:464
    LDA $C6
    STA $72
    LDA $C7
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$1F
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_904
    LDA $73
    CMP $75
    BNE _cmp_f_904
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_905
_cmp_f_904:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_905:
    LDA $72
    ORA $73
    BNE _skip_908
    JMP _else_906
_skip_908:
;#CLINE:464
    LDA $C2
    STA $72
    LDA $C3
    STA $73
    LDA $72
    ORA $73
    BNE _skip_911
    JMP _tern_f_909
_skip_911:
    LDA #<_str_912
    STA $72
    LDA #>_str_912
    STA $73
    JMP _tern_end_910
_tern_f_909:
    LDA #<_str_913
    STA $72
    LDA #>_str_913
    STA $73
_tern_end_910:
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$0B
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$17
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_906:
;#CLINE:465
    LDA $C0
    STA $72
    LDA $C1
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    ORA $72
    STA $72
    LDA $75
    ORA $73
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    ORA $73
    BNE _skip_916
    JMP _else_914
_skip_916:
;#CLINE:465
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $82
    LDA $73
    STA $83
;#CLINE:465
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $84
    LDA $73
    STA $85
;#CLINE:465
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $86
    LDA $73
    STA $87
;#CLINE:465
    JSR _load_stage
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:465
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2230
    LDA $73
    STA $2231
    JSR _effect
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_914:
    JMP _endif_896
_else_895:
;#CLINE:466
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_917
    LDA $73
    CMP $75
    BNE _cmp_f_917
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_918
_cmp_f_917:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_918:
    LDA $72
    ORA $73
    BEQ _skip_921
    JMP _or_true_919
_skip_921:
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_922
    LDA $73
    CMP $75
    BNE _cmp_f_922
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_923
_cmp_f_922:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_923:
    LDA $72
    ORA $73
    BEQ _skip_924
    JMP _or_true_919
_skip_924:
    STZ $72
    STZ $73
    JMP _or_end_920
_or_true_919:
    LDA #$01
    STA $72
    STZ $73
_or_end_920:
    LDA $72
    ORA $73
    BNE _skip_927
    JMP _else_925
_skip_927:
;#CLINE:467
    LDA $D6
    STA $72
    LDA $D7
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_931
    EOR #$80
_noov_931:
    BMI _rel_f_929
    ORA $78
    BNE _rel_t_928
    JMP _rel_f_929
_rel_t_928:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_930
_rel_f_929:
    STZ $72
    STZ $73
_rel_end_930:
    LDA $72
    ORA $73
    BNE _skip_934
    JMP _else_932
_skip_934:
;#CLINE:467
    LDA $D6
    STA $72
    LDA $D7
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $D6
    LDA $73
    STA $D7
    JMP _endif_933
_else_932:
;#CLINE:468
    LDA $C0
    STA $72
    LDA $C1
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    ORA $72
    STA $72
    LDA $75
    ORA $73
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    ORA $73
    BNE _skip_937
    JMP _else_935
_skip_937:
;#CLINE:468
    JSR _title_screen
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_935:
_endif_933:
    JMP _endif_926
_else_925:
;#CLINE:470
    LDA $C0
    STA $72
    LDA $C1
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    ORA $73
    BNE _skip_940
    JMP _else_938
_skip_940:
;#CLINE:470
    JSR _toggle_music
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_938:
;#CLINE:471
    LDA $C0
    STA $72
    LDA $C1
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    ORA $73
    BNE _skip_943
    JMP _else_941
_skip_943:
;#CLINE:472
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_944
    LDA $73
    CMP $75
    BNE _cmp_f_944
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_945
_cmp_f_944:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_945:
    LDA $72
    ORA $73
    BNE _skip_948
    JMP _else_946
_skip_948:
;#CLINE:472
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $80
    LDA $73
    STA $81
;#CLINE:472
    LDA #<_str_949
    STA $72
    LDA #>_str_949
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$09
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$12
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _endif_947
_else_946:
;#CLINE:473
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_950
    LDA $73
    CMP $75
    BNE _cmp_f_950
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_951
_cmp_f_950:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_951:
    LDA $72
    ORA $73
    BNE _skip_954
    JMP _else_952
_skip_954:
;#CLINE:473
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $80
    LDA $73
    STA $81
;#CLINE:473
    LDA #<_str_955
    STA $72
    LDA #>_str_955
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$0A
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$12
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_952:
_endif_947:
_else_941:
;#CLINE:475
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_956
    LDA $73
    CMP $75
    BNE _cmp_f_956
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_957
_cmp_f_956:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_957:
    LDA $72
    ORA $73
    BEQ _skip_960
    JMP _or_true_958
_skip_960:
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_961
    LDA $73
    CMP $75
    BNE _cmp_f_961
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_962
_cmp_f_961:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_962:
    LDA $72
    ORA $73
    BEQ _skip_963
    JMP _or_true_958
_skip_963:
    STZ $72
    STZ $73
    JMP _or_end_959
_or_true_958:
    LDA #$01
    STA $72
    STZ $73
_or_end_959:
    LDA $72
    ORA $73
    BNE _skip_966
    JMP _else_964
_skip_966:
;#CLINE:475
    JSR _update_play
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_964:
;#CLINE:476
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_967
    LDA $73
    CMP $75
    BNE _cmp_f_967
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_968
_cmp_f_967:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_968:
    LDA $72
    ORA $73
    BNE _skip_971
    JMP _else_969
_skip_971:
;#CLINE:477
    LDA $D6
    STA $72
    LDA $D7
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $D6
    LDA $73
    STA $D7
;#CLINE:478
    LDA $D6
    STA $72
    LDA $D7
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_972
    LDA $73
    CMP $75
    BNE _cmp_f_972
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_973
_cmp_f_972:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_973:
    LDA $72
    ORA $73
    BNE _skip_976
    JMP _else_974
_skip_976:
;#CLINE:479
    LDA $82
    STA $72
    LDA $83
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $82
    LDA $73
    STA $83
;#CLINE:480
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_980
    EOR #$80
_noov_980:
    BPL _rel_t_977
    JMP _rel_f_978
_rel_t_977:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_979
_rel_f_978:
    STZ $72
    STZ $73
_rel_end_979:
    LDA $72
    ORA $73
    BNE _skip_983
    JMP _else_981
_skip_983:
;#CLINE:481
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $80
    LDA $73
    STA $81
;#CLINE:481
    JSR _hide_sprites
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:481
    JSR _clear_board
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:481
    JSR _frame_border
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:482
    LDA #<_str_984
    STA $72
    LDA #>_str_984
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$0A
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:482
    LDA #<_str_985
    STA $72
    LDA #>_str_985
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$0A
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$0D
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:483
    LDA #<_str_986
    STA $72
    LDA #>_str_986
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$0A
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$11
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:483
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$0D
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    LDA #$13
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $66
    LDA $73
    STA $67
    JSR _put_number
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:484
    LDA #<_str_987
    STA $72
    LDA #>_str_987
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$0A
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$17
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:484
    LDA #$5A
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $D6
    LDA $73
    STA $D7
;#CLINE:484
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2230
    LDA $73
    STA $2231
    JSR _effect
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _endif_982
_else_981:
;#CLINE:485
    JSR _load_stage
    LDA $76
    STA $72
    LDA $77
    STA $73
_endif_982:
_else_974:
_else_969:
;#CLINE:488
    JSR _render_actors
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:488
    LDA $C8
    STA $72
    LDA $C9
    STA $73
    LDA $72
    ORA $73
    BNE _skip_990
    JMP _else_988
_skip_990:
;#CLINE:488
    JSR _draw_hud
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_988:
_endif_926:
_endif_896:
    JMP _while_start_890
_while_end_891:
    RTS

__rt_mul16:
    STZ $78
    STZ $79
    LDX #$10
__rt_mul_loop:
    LSR $75
    ROR $74
    BCC __rt_mul_skip
    CLC
    LDA $78
    ADC $72
    STA $78
    LDA $79
    ADC $73
    STA $79
__rt_mul_skip:
    ASL $72
    ROL $73
    DEX
    BNE __rt_mul_loop
    LDA $78
    STA $72
    LDA $79
    STA $73
    RTS

__rt_div16:
    STZ $78
    STZ $79
    LDX #$10
__rt_div_loop:
    ASL $72
    ROL $73
    ROL $78
    ROL $79
    SEC
    LDA $78
    SBC $74
    TAY
    LDA $79
    SBC $75
    BCC __rt_div_skip
    STA $79
    STY $78
    INC $72
__rt_div_skip:
    DEX
    BNE __rt_div_loop
    LDA $78
    STA $74
    LDA $79
    STA $75
    RTS

; --- PCE HuC6270/HuC6260/Joypad Runtime ---
__pce_init_vdc:
    ST0 #$05
    ST1 #$88
    ST2 #$00
    ST0 #$09
    ST1 #$00
    ST2 #$00
    ST0 #$07
    ST1 #$00
    ST2 #$00
    ST0 #$08
    ST1 #$00
    ST2 #$00
    ST0 #$0A
    ST1 #$02
    ST2 #$02
    ST0 #$0B
    ST1 #$1F
    ST2 #$04
    ST0 #$0C
    ST1 #$02
    ST2 #$0F
    ST0 #$0D
    ST1 #$DF
    ST2 #$00
    ST0 #$0E
    ST1 #$0C
    ST2 #$00
    STZ $68
    STZ $69
    STZ $6A
    ST0 #$00
    ST1 #$00
    ST2 #$00
    ST0 #$02
    LDY #$04
    LDX #$00
__pce_clr_bat:
    ST1 #$20
    ST2 #$01
    DEX
    BNE __pce_clr_bat
    DEY
    BNE __pce_clr_bat
    RTS

_disp_off:
    ST0 #$05
    ST1 #$08
    ST2 #$00
    RTS

_set_font_pal:
    LDA $60
    AND #$0F
    ASL A
    ASL A
    ASL A
    ASL A
    STA $68
    RTS

_set_color_rgb:
    LDA $60
    STA $0402
    LDA $61
    STA $0403
    LDA $62
    AND #$07
    ASL A
    ASL A
    ASL A
    STA $78
    LDA $66
    AND #$07
    ORA $78
    STA $78
    LDA $64
    AND #$03
    ASL A
    ASL A
    ASL A
    ASL A
    ASL A
    ASL A
    ORA $78
    STA $0404
    LDA $64
    AND #$04
    LSR A
    LSR A
    STA $0405
    RTS

_load_vram:
    ST0 #$00
    LDA $60
    STA $0002
    LDA $61
    STA $0003
    ST0 #$02
    LDY #$00
__lv_loop:
    LDA $64
    ORA $65
    BEQ __lv_done
    LDA ($62),Y
    STA $0002
    INY
    LDA ($62),Y
    STA $0003
    INY
    BNE __lv_no_inc
    INC $63
__lv_no_inc:
    LDA $64
    BNE __lv_dec_lo
    DEC $65
__lv_dec_lo:
    DEC $64
    BRA __lv_loop
__lv_done:
    RTS

_put_string:
    JSR __pce_set_bat_xy
    LDY #$00
__ps_loop:
    LDA ($60),Y
    BEQ __ps_done
    STA $0002
    LDA $68
    ORA #$01
    STA $0003
    INY
    BRA __ps_loop
__ps_done:
    RTS

_put_number:
    LDA $62
    STA $78
    LDX #$00
__pn_div:
    LDA #$00
    LDY #$10
__pn_d1:
    ASL $60
    ROL $61
    ROL A
    CMP #$0A
    BCC __pn_d2
    SBC #$0A
    INC $60
__pn_d2:
    DEY
    BNE __pn_d1
    CLC
    ADC #$30
    STA $21E0,X
    INX
    DEC $78
    BNE __pn_div
    LDA $64
    STA $62
    LDA $66
    STA $64
    PHX
    JSR __pce_set_bat_xy
    PLX
__pn_out:
    DEX
    LDA $21E0,X
    STA $0002
    LDA $68
    ORA #$01
    STA $0003
    CPX #$00
    BNE __pn_out
    RTS

__pce_set_bat_xy:
    LDA $64
    ASL A
    ASL A
    ASL A
    ASL A
    ASL A
    ORA $62
    STA $78
    LDA $64
    LSR A
    LSR A
    LSR A
    STA $79
    ST0 #$00
    LDA $78
    STA $0002
    LDA $79
    STA $0003
    ST0 #$02
    RTS

_vsync:
    STZ $6B
__vs_wait:
    LDA $6B
    BEQ __vs_wait
    RTS

__pce_irq1:
    PHA
    PHX
    PHY
    LDA $0000
    INC $6B
    LDA $6C
    BEQ __irq1_done
    LDX #$0B
__irq1_save:
    LDA $70,X
    STA $21D0,X
    DEX
    BPL __irq1_save
    LDX #$0B
__irq1_rest:
    LDA $21D0,X
    STA $70,X
    DEX
    BPL __irq1_rest
__irq1_done:
    PLY
    PLX
    PLA
    RTI

__pce_read_joy:
    LDA #$01
    STA $1000
    LDA #$03
    STA $1000
    LDA #$01
    STA $1000
    NOP
    LDA $1000
    ASL A
    ASL A
    ASL A
    ASL A
    STA $78
    STZ $1000
    NOP
    LDA $1000
    AND #$0F
    ORA $78
    EOR #$FF
    RTS

_joy:
    JSR __pce_read_joy
    STA $76
    STZ $77
    RTS

_joytrg:
    JSR __pce_read_joy
    TAX
    EOR $69
    AND $6A
    STX $6A
    TXA
    EOR $69
    AND $6A
    STX $69
    STA $76
    STZ $77
    RTS

_load_default_font:
    ST0 #$00
    ST1 #$00
    ST2 #$12
    ST0 #$02
    LDA #<__pce_font_data
    STA $70
    LDA #>__pce_font_data
    STA $71
    LDX #$3B
__ldf_char:
    LDY #$00
__ldf_row:
    LDA ($70),Y
    STA $0002
    ST2 #$00
    INY
    CPY #$08
    BNE __ldf_row
    LDY #$08
__ldf_p23:
    ST1 #$00
    ST2 #$00
    DEY
    BNE __ldf_p23
    CLC
    LDA $70
    ADC #$08
    STA $70
    BCC __ldf_nc
    INC $71
__ldf_nc:
    DEX
    BNE __ldf_char
    RTS

__pce_font_data:
    DB $00, $00, $00, $00, $00, $00, $00, $00
    DB $18, $18, $18, $18, $18, $00, $18, $00
    DB $00, $00, $00, $00, $00, $00, $00, $00
    DB $00, $00, $00, $00, $00, $00, $00, $00
    DB $00, $00, $00, $00, $00, $00, $00, $00
    DB $00, $00, $00, $00, $00, $00, $00, $00
    DB $00, $00, $00, $00, $00, $00, $00, $00
    DB $00, $00, $00, $00, $00, $00, $00, $00
    DB $00, $00, $00, $00, $00, $00, $00, $00
    DB $00, $00, $00, $00, $00, $00, $00, $00
    DB $00, $00, $00, $00, $00, $00, $00, $00
    DB $00, $00, $00, $00, $00, $00, $00, $00
    DB $00, $00, $00, $00, $00, $00, $00, $00
    DB $00, $00, $00, $7E, $00, $00, $00, $00
    DB $00, $00, $00, $00, $00, $18, $18, $00
    DB $00, $00, $00, $00, $00, $00, $00, $00
    DB $3C, $66, $6E, $76, $66, $66, $3C, $00
    DB $18, $38, $18, $18, $18, $18, $7E, $00
    DB $3C, $66, $06, $1C, $30, $60, $7E, $00
    DB $3C, $66, $06, $1C, $06, $66, $3C, $00
    DB $0C, $1C, $3C, $6C, $7E, $0C, $0C, $00
    DB $7E, $60, $7C, $06, $06, $66, $3C, $00
    DB $3C, $60, $7C, $66, $66, $66, $3C, $00
    DB $7E, $06, $0C, $18, $30, $30, $30, $00
    DB $3C, $66, $66, $3C, $66, $66, $3C, $00
    DB $3C, $66, $66, $3E, $06, $0C, $38, $00
    DB $00, $18, $18, $00, $18, $18, $00, $00
    DB $00, $00, $00, $00, $00, $00, $00, $00
    DB $00, $00, $00, $00, $00, $00, $00, $00
    DB $00, $00, $00, $00, $00, $00, $00, $00
    DB $00, $00, $00, $00, $00, $00, $00, $00
    DB $00, $00, $00, $00, $00, $00, $00, $00
    DB $00, $00, $00, $00, $00, $00, $00, $00
    DB $18, $3C, $66, $66, $7E, $66, $66, $00
    DB $7C, $66, $66, $7C, $66, $66, $7C, $00
    DB $3C, $66, $60, $60, $60, $66, $3C, $00
    DB $78, $6C, $66, $66, $66, $6C, $78, $00
    DB $7E, $60, $60, $78, $60, $60, $7E, $00
    DB $7E, $60, $60, $78, $60, $60, $60, $00
    DB $3C, $66, $60, $6E, $66, $66, $3E, $00
    DB $66, $66, $66, $7E, $66, $66, $66, $00
    DB $3C, $18, $18, $18, $18, $18, $3C, $00
    DB $1E, $0C, $0C, $0C, $6C, $6C, $38, $00
    DB $66, $6C, $78, $70, $78, $6C, $66, $00
    DB $60, $60, $60, $60, $60, $60, $7E, $00
    DB $63, $77, $7F, $6B, $63, $63, $63, $00
    DB $66, $76, $7E, $7E, $6E, $66, $66, $00
    DB $3C, $66, $66, $66, $66, $66, $3C, $00
    DB $7C, $66, $66, $7C, $60, $60, $60, $00
    DB $3C, $66, $66, $66, $6A, $6C, $36, $00
    DB $7C, $66, $66, $7C, $6C, $66, $66, $00
    DB $3C, $66, $60, $3C, $06, $66, $3C, $00
    DB $7E, $18, $18, $18, $18, $18, $18, $00
    DB $66, $66, $66, $66, $66, $66, $3C, $00
    DB $66, $66, $66, $66, $66, $3C, $18, $00
    DB $63, $63, $63, $6B, $7F, $77, $63, $00
    DB $66, $66, $3C, $18, $3C, $66, $66, $00
    DB $66, $66, $66, $3C, $18, $18, $18, $00
    DB $7E, $06, $0C, $18, $30, $60, $7E, $00

; --- Constant Arrays & Read-Only Data ---
_const_tile_left_1:
    DW $FFFF, $BFFF, $80FF, $80FF, $80FF, $80FF, $FF00, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_tile_mid_2:
    DW $FFFF, $3FFF, $FF, $FF, $FF, $FF, $FF00, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_tile_right_3:
    DW $FFFE, $3FFF, $1FE, $1FE, $1FE, $1FE, $FF00, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_tile_wall_4:
    DW $FF00, $807F, $807F, $807F, $807F, $807F, $807F, $807F
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_tile_grid_5:
    DW $80, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_gfx_paddle_6:
    DW $0, $0, $0, $0, $7FFE, $FFFF, $FFFF, $FC3F
    DW $FC3F, $FFFF, $FFFF, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $7FFE, $FFFF, $0, $3C0
    DW $3C0, $0, $0, $7FFE, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_gfx_ball_7:
    DW $7C00, $FE00, $FE00, $FC00, $F800, $F000, $6000, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $7000, $F000, $F000, $F200, $600, $E00, $1C00, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_gfx_power_8:
    DW $0, $0, $0, $1E78, $1E78, $1E78, $1E78, $0
    DW $0, $1E78, $1E78, $1E78, $1E78, $0, $0, $0
    DW $0, $0, $0, $1FF8, $1188, $1188, $1188, $1FF8
    DW $1FF8, $1188, $1188, $1188, $1FF8, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_gfx_flash_9:
    DW $0, $0, $2108, $1110, $920, $540, $380, $3FF8
    DW $380, $540, $920, $1110, $2108, $0, $0, $0
    DW $0, $0, $2108, $1110, $920, $540, $380, $3FF8
    DW $380, $540, $920, $1110, $2108, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_stage_data_10:
    DW $1, $1, $1, $1, $1, $1, $1, $2
    DW $2, $2, $2, $2, $2, $2, $1, $1
    DW $1, $1, $1, $1, $1, $2, $2, $2
    DW $2, $2, $2, $2, $1, $1, $1, $1
    DW $1, $1, $1, $1, $1, $1, $1, $1
    DW $1, $1, $1, $0, $2, $3, $2, $0
    DW $1, $1, $1, $0, $2, $0, $1, $1
    DW $0, $1, $1, $0, $1, $1, $0, $0
    DW $0, $2, $3, $2, $0, $0, $0, $1
    DW $1, $0, $1, $1, $0, $1, $1, $0
    DW $2, $0, $1, $1, $3, $2, $1, $0
    DW $1, $2, $3, $2, $0, $1, $0, $1
    DW $0, $2, $1, $1, $3, $9, $3, $1
    DW $1, $0, $2, $0, $9, $0, $2, $0
    DW $1, $1, $2, $0, $2, $1, $1, $2
    DW $0, $1, $0, $1, $0, $2, $9, $1
    DW $2, $3, $2, $1, $9, $1, $2, $0
    DW $9, $0, $2, $1, $2, $0, $3, $1
    DW $3, $0, $2, $3, $2, $1, $0, $1
    DW $2, $3, $0, $9, $2, $3, $2, $9
    DW $0, $1, $1, $1, $0, $1, $1, $1
    DW $3, $3, $9, $3, $9, $3, $3, $2
    DW $0, $2, $3, $2, $0, $2, $1, $2
    DW $1, $9, $1, $2, $1, $0, $3, $0
    DW $2, $0, $3, $0, $2, $1, $3, $0
    DW $3, $1, $2, $1, $9, $1, $3, $1
    DW $9, $1, $3, $3, $3, $3, $3, $3
    DW $3, $3, $9, $2, $9, $2, $9, $3
    DW $2, $3, $2, $3, $2, $3, $2, $3
    DW $0, $9, $3, $9, $0, $3, $2, $3
    DW $2, $9, $2, $3, $2, $3, $2, $3
    DW $2, $3, $2, $3
_const_song_lead_11:
    DW $D6, $B4, $8F, $B4, $A0, $B4, $D6, $F0
    DW $D6, $B4, $8F, $78, $8F, $A0, $B4, $0
    DW $CA, $AA, $87, $AA, $97, $AA, $CA, $E3
    DW $CA, $AA, $87, $71, $87, $97, $AA, $0
_const_song_bass_12:
    DW $358, $358, $358, $358, $280, $280, $280, $280
    DW $2CE, $2CE, $2CE, $2CE, $2F8, $2F8, $2F8, $2F8
    DW $328, $328, $328, $328, $25C, $25C, $25C, $25C
    DW $2A6, $2A6, $2A6, $2A6, $2D0, $2D0, $2D0, $2D0
_const_song_arp_13:
    DW $1AC, $168, $11E, $168, $140, $168, $1AC, $1E0
    DW $1AC, $168, $11E, $F0, $11E, $140, $168, $1AC
    DW $194, $154, $10E, $154, $12E, $154, $194, $1C6
    DW $194, $154, $10E, $E2, $10E, $12E, $154, $194
_const_power_W_14:
    DW $0, $0, $3FFC, $3FFC, $3FFC, $3FFC, $3FFC, $3FFC
    DW $3FFC, $3FFC, $3FFC, $3FFC, $3FFC, $3FFC, $0, $0
    DW $0, $0, $3FFC, $2004, $2004, $2444, $2444, $2544
    DW $2544, $2284, $2004, $2004, $2004, $3FFC, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_power_S_15:
    DW $0, $0, $3FFC, $3FFC, $3FFC, $3FFC, $3FFC, $3FFC
    DW $3FFC, $3FFC, $3FFC, $3FFC, $3FFC, $3FFC, $0, $0
    DW $0, $0, $3FFC, $2004, $2004, $27C4, $2404, $27C4
    DW $2044, $27C4, $2004, $2004, $2004, $3FFC, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_power_C_16:
    DW $0, $0, $3FFC, $3FFC, $3FFC, $3FFC, $3FFC, $3FFC
    DW $3FFC, $3FFC, $3FFC, $3FFC, $3FFC, $3FFC, $0, $0
    DW $0, $0, $3FFC, $2004, $2004, $23C4, $2404, $2404
    DW $2404, $23C4, $2004, $2004, $2004, $3FFC, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_power_G_17:
    DW $0, $0, $3FFC, $3FFC, $3FFC, $3FFC, $3FFC, $3FFC
    DW $3FFC, $3FFC, $3FFC, $3FFC, $3FFC, $3FFC, $0, $0
    DW $0, $0, $3FFC, $2004, $2004, $23C4, $2404, $25C4
    DW $2444, $23C4, $2004, $2004, $2004, $3FFC, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_str_327:
    DB $4E, $45, $4F, $4E, $20, $42, $52, $45, $41, $4B, $45, $52, $00
_str_328:
    DB $53, $00
_str_329:
    DB $48, $49, $00
_str_330:
    DB $4C, $00
_str_331:
    DB $52, $00
_str_332:
    DB $49, $20, $4C, $41, $55, $4E, $43, $48, $20, $49, $49, $20, $46, $4F, $43, $55, $53, $20, $52, $55, $4E, $20, $50, $41, $55, $53, $45, $00
_str_365:
    DB $52, $45, $41, $44, $59, $20, $2D, $20, $50, $52, $45, $53, $53, $20, $49, $00
_str_366:
    DB $44, $45, $4C, $55, $58, $45, $20, $41, $52, $43, $41, $44, $45, $20, $45, $44, $49, $54, $49, $4F, $4E, $00
_str_367:
    DB $42, $52, $45, $41, $4B, $20, $54, $48, $45, $20, $4E, $45, $4F, $4E, $20, $42, $41, $52, $52, $49, $45, $52, $00
_str_368:
    DB $36, $20, $53, $54, $41, $47, $45, $53, $20, $20, $34, $20, $50, $4F, $57, $45, $52, $20, $55, $50, $53, $00
_str_369:
    DB $57, $20, $57, $49, $44, $45, $20, $20, $20, $53, $20, $53, $4C, $4F, $57, $00
_str_370:
    DB $43, $20, $43, $41, $54, $43, $48, $20, $20, $47, $20, $47, $55, $41, $52, $44, $00
_str_371:
    DB $4C, $45, $46, $54, $20, $52, $49, $47, $48, $54, $20, $54, $4F, $20, $4D, $4F, $56, $45, $00
_str_372:
    DB $53, $45, $4C, $45, $43, $54, $20, $4E, $4F, $52, $4D, $41, $4C, $20, $45, $58, $50, $45, $52, $54, $00
_str_373:
    DB $50, $52, $45, $53, $53, $20, $49, $20, $4F, $52, $20, $53, $54, $41, $52, $54, $00
_str_374:
    DB $4F, $52, $49, $47, $49, $4E, $41, $4C, $20, $48, $55, $36, $32, $38, $30, $20, $53, $4F, $55, $4E, $44, $00
_str_380:
    DB $47, $41, $4D, $45, $20, $4F, $56, $45, $52, $00
_str_381:
    DB $50, $52, $45, $53, $53, $20, $53, $54, $41, $52, $54, $20, $54, $4F, $20, $52, $45, $54, $52, $59, $00
_str_382:
    DB $52, $45, $41, $44, $59, $20, $2D, $20, $50, $52, $45, $53, $53, $20, $49, $00
_str_388:
    DB $57, $49, $44, $45, $20, $50, $41, $44, $44, $4C, $45, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $00
_str_394:
    DB $53, $4C, $4F, $57, $20, $4D, $4F, $54, $49, $4F, $4E, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $00
_str_400:
    DB $4D, $41, $47, $4E, $45, $54, $20, $43, $41, $54, $43, $48, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $00
_str_406:
    DB $42, $4F, $54, $54, $4F, $4D, $20, $47, $55, $41, $52, $44, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $00
_str_620:
    DB $43, $41, $55, $47, $48, $54, $20, $2D, $20, $50, $52, $45, $53, $53, $20, $49, $00
_str_631:
    DB $47, $55, $41, $52, $44, $20, $55, $53, $45, $44, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $00
_str_698:
    DB $50, $4F, $57, $45, $52, $20, $45, $58, $50, $49, $52, $45, $44, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $00
_str_721:
    DB $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $00
_str_795:
    DB $53, $45, $43, $54, $4F, $52, $20, $43, $4F, $4D, $50, $4C, $45, $54, $45, $00
_str_912:
    DB $3C, $20, $45, $58, $50, $45, $52, $54, $20, $3E, $00
_str_913:
    DB $3C, $20, $4E, $4F, $52, $4D, $41, $4C, $20, $3E, $00
_str_949:
    DB $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $20, $00
_str_955:
    DB $50, $41, $55, $53, $45, $44, $20, $2D, $20, $52, $55, $4E, $00
_str_984:
    DB $41, $4C, $4C, $20, $53, $45, $43, $54, $4F, $52, $53, $20, $43, $4C, $45, $41, $52, $45, $44, $00
_str_985:
    DB $4E, $45, $4F, $4E, $20, $4D, $41, $53, $54, $45, $52, $00
_str_986:
    DB $46, $49, $4E, $41, $4C, $20, $53, $43, $4F, $52, $45, $00
_str_987:
    DB $50, $52, $45, $53, $53, $20, $53, $54, $41, $52, $54, $00
