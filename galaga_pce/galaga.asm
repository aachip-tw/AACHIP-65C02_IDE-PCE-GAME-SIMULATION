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
_set_vram_addr:
;#CLINE:194
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0000
;#CLINE:195
    LDA $AE
    STA $72
    LDA $AF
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
;#CLINE:196
    LDA $AE
    STA $72
    LDA $AF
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
;#CLINE:197
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0000
    RTS

_write_vram_word:
;#CLINE:202
    LDA $B0
    STA $72
    LDA $B1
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
;#CLINE:203
    LDA $B0
    STA $72
    LDA $B1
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

_draw_tile:
;#CLINE:208
    LDA $B4
    STA $72
    LDA $B5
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
    LDA $B2
    STA $72
    LDA $B3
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
    STA $AE
    LDA $73
    STA $AF
    JSR _set_vram_addr
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:209
    LDA $B6
    STA $72
    LDA $B7
    STA $73
    LDA $72
    STA $B0
    LDA $73
    STA $B1
    JSR _write_vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
    RTS

_clear_vram_words:
;#CLINE:214
;#CLINE:215
    LDA $B8
    STA $72
    LDA $B9
    STA $73
    LDA $72
    STA $AE
    LDA $73
    STA $AF
    JSR _set_vram_addr
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:216
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BC
    LDA $73
    STA $BD
_for_cond_18:
    LDA $BC
    STA $72
    LDA $BD
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $BA
    STA $72
    LDA $BB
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
    LDA $BC
    STA $72
    LDA $BD
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $BC
    LDA $73
    STA $BD
    JMP _for_cond_18
_for_body_20:
;#CLINE:216
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $B0
    LDA $73
    STA $B1
    JSR _write_vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _for_step_19
_for_end_21:
    RTS

_set_sprite:
;#CLINE:221
    LDA #$00
    STA $72
    LDA #$7F
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $BE
    STA $72
    LDA $BF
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
    STA $AE
    LDA $73
    STA $AF
    JSR _set_vram_addr
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:222
    LDA $C2
    STA $72
    LDA $C3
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
    STA $B0
    LDA $73
    STA $B1
    JSR _write_vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:223
    LDA $C0
    STA $72
    LDA $C1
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
    STA $B0
    LDA $73
    STA $B1
    JSR _write_vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:224
    LDA $C4
    STA $72
    LDA $C5
    STA $73
    LDA $72
    STA $B0
    LDA $73
    STA $B1
    JSR _write_vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:225
    LDA #$80
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $C6
    STA $72
    LDA $C7
    STA $73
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
    STA $B0
    LDA $73
    STA $B1
    JSR _write_vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
    RTS

_hide_all_sprites:
;#CLINE:230
;#CLINE:231
    LDA #$00
    STA $72
    LDA #$7F
    STA $73
    LDA $72
    STA $AE
    LDA $73
    STA $AF
    JSR _set_vram_addr
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:232
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C8
    LDA $73
    STA $C9
_for_cond_27:
    LDA $C8
    STA $72
    LDA $C9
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
    LDA $C8
    STA $72
    LDA $C9
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $C8
    LDA $73
    STA $C9
    JMP _for_cond_27
_for_body_29:
;#CLINE:234
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $B0
    LDA $73
    STA $B1
    JSR _write_vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:235
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $B0
    LDA $73
    STA $B1
    JSR _write_vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:236
    LDA #$00
    STA $72
    LDA #$02
    STA $73
    LDA $72
    STA $B0
    LDA $73
    STA $B1
    JSR _write_vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:237
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $B0
    LDA $73
    STA $B1
    JSR _write_vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _for_step_28
_for_end_30:
    RTS

_next_rand:
;#CLINE:243
    LDA $92
    STA $72
    LDA $93
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$FB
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
    LDA #$89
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
    LDA #$7F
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
    STA $92
    LDA $73
    STA $93
;#CLINE:244
    LDA $92
    STA $72
    LDA $93
    STA $73
    LDA $72
    STA $76
    LDA $73
    STA $77
    RTS
    RTS

_init_psg:
;#CLINE:252
;#CLINE:253
    LDA #$FF
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0801
;#CLINE:255
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:256
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:257
    LDA #$FF
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0805
;#CLINE:258
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $CA
    LDA $73
    STA $CB
_for_cond_36:
    LDA $CA
    STA $72
    LDA $CB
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
    BVC _noov_43
    EOR #$80
_noov_43:
    BMI _rel_t_40
    JMP _rel_f_41
_rel_t_40:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_42
_rel_f_41:
    STZ $72
    STZ $73
_rel_end_42:
    LDA $72
    ORA $73
    BNE _skip_44
    JMP _for_end_39
_skip_44:
    JMP _for_body_38
_for_step_37:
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
    JMP _for_cond_36
_for_body_38:
;#CLINE:258
    LDA #$1B
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0806
    JMP _for_step_37
_for_end_39:
;#CLINE:259
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $CA
    LDA $73
    STA $CB
_for_cond_45:
    LDA $CA
    STA $72
    LDA $CB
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
    BVC _noov_52
    EOR #$80
_noov_52:
    BMI _rel_t_49
    JMP _rel_f_50
_rel_t_49:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_51
_rel_f_50:
    STZ $72
    STZ $73
_rel_end_51:
    LDA $72
    ORA $73
    BNE _skip_53
    JMP _for_end_48
_skip_53:
    JMP _for_body_47
_for_step_46:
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
    JMP _for_cond_45
_for_body_47:
;#CLINE:259
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0806
    JMP _for_step_46
_for_end_48:
;#CLINE:261
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:262
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:263
    LDA #$DF
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0805
;#CLINE:264
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $CA
    LDA $73
    STA $CB
_for_cond_54:
    LDA $CA
    STA $72
    LDA $CB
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
    BVC _noov_61
    EOR #$80
_noov_61:
    BMI _rel_t_58
    JMP _rel_f_59
_rel_t_58:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_60
_rel_f_59:
    STZ $72
    STZ $73
_rel_end_60:
    LDA $72
    ORA $73
    BNE _skip_62
    JMP _for_end_57
_skip_62:
    JMP _for_body_56
_for_step_55:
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
    JMP _for_cond_54
_for_body_56:
;#CLINE:264
    LDA #$1A
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0806
    JMP _for_step_55
_for_end_57:
;#CLINE:265
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $CA
    LDA $73
    STA $CB
_for_cond_63:
    LDA $CA
    STA $72
    LDA $CB
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$18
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
    BVC _noov_70
    EOR #$80
_noov_70:
    BMI _rel_t_67
    JMP _rel_f_68
_rel_t_67:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_69
_rel_f_68:
    STZ $72
    STZ $73
_rel_end_69:
    LDA $72
    ORA $73
    BNE _skip_71
    JMP _for_end_66
_skip_71:
    JMP _for_body_65
_for_step_64:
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
    JMP _for_cond_63
_for_body_65:
;#CLINE:265
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0806
    JMP _for_step_64
_for_end_66:
;#CLINE:267
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:268
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:269
    LDA #$FD
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0805
;#CLINE:270
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $CA
    LDA $73
    STA $CB
_for_cond_72:
    LDA $CA
    STA $72
    LDA $CB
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
    BVC _noov_79
    EOR #$80
_noov_79:
    BMI _rel_t_76
    JMP _rel_f_77
_rel_t_76:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_78
_rel_f_77:
    STZ $72
    STZ $73
_rel_end_78:
    LDA $72
    ORA $73
    BNE _skip_80
    JMP _for_end_75
_skip_80:
    JMP _for_body_74
_for_step_73:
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
    JMP _for_cond_72
_for_body_74:
;#CLINE:270
    LDA $CA
    STA $72
    LDA $CB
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
    LDA $72
    STA $0806
    JMP _for_step_73
_for_end_75:
;#CLINE:271
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $CA
    LDA $73
    STA $CB
_for_cond_81:
    LDA $CA
    STA $72
    LDA $CB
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
    BVC _noov_88
    EOR #$80
_noov_88:
    BMI _rel_t_85
    JMP _rel_f_86
_rel_t_85:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_87
_rel_f_86:
    STZ $72
    STZ $73
_rel_end_87:
    LDA $72
    ORA $73
    BNE _skip_89
    JMP _for_end_84
_skip_89:
    JMP _for_body_83
_for_step_82:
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
    JMP _for_cond_81
_for_body_83:
;#CLINE:271
    LDA #$1F
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $CA
    STA $72
    LDA $CB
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
    LDA $72
    STA $0806
    JMP _for_step_82
_for_end_84:
;#CLINE:273
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:274
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:275
    LDA #$FF
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0805
;#CLINE:276
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0807
;#CLINE:278
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A0
    LDA $73
    STA $A1
;#CLINE:279
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A2
    LDA $73
    STA $A3
;#CLINE:280
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A4
    LDA $73
    STA $A5
;#CLINE:281
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A6
    LDA $73
    STA $A7
;#CLINE:282
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $AC
    LDA $73
    STA $AD
    RTS

_sfx_shoot:
;#CLINE:287
    LDA #$5A
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A8
    LDA $73
    STA $A9
;#CLINE:288
    LDA #$12
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $AA
    LDA $73
    STA $AB
;#CLINE:289
    LDA #$09
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A6
    LDA $73
    STA $A7
    RTS

_sfx_hit_enemy:
;#CLINE:294
    LDA #$0C
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $AC
    LDA $73
    STA $AD
;#CLINE:295
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:296
    LDA #$80
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$12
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
    LDA $72
    STA $0807
;#CLINE:297
    LDA #$9C
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:299
    LDA #$18
    STA $72
    LDA #$01
    STA $73
    LDA $72
    STA $A8
    LDA $73
    STA $A9
;#CLINE:300
    LDA #$23
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $AA
    LDA $73
    STA $AB
;#CLINE:301
    LDA #$0A
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A6
    LDA $73
    STA $A7
    RTS

_sfx_player_crash:
;#CLINE:306
    LDA #$1C
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $AC
    LDA $73
    STA $AD
;#CLINE:307
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:308
    LDA #$80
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
    LDA $72
    STA $0807
;#CLINE:309
    LDA #$9F
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:311
    LDA #$C2
    STA $72
    LDA #$01
    STA $73
    LDA $72
    STA $A8
    LDA $73
    STA $A9
;#CLINE:312
    LDA #$18
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $AA
    LDA $73
    STA $AB
;#CLINE:313
    LDA #$18
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A6
    LDA $73
    STA $A7
    RTS

_sfx_wave_clear:
;#CLINE:318
    LDA #$40
    STA $72
    LDA #$01
    STA $73
    LDA $72
    STA $A8
    LDA $73
    STA $A9
;#CLINE:319
    LDA #$10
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
    STA $AA
    LDA $73
    STA $AB
;#CLINE:320
    LDA #$12
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A6
    LDA $73
    STA $A7
    RTS

_stop_all_sound:
;#CLINE:325
;#CLINE:326
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $CC
    LDA $73
    STA $CD
_for_cond_90:
    LDA $CC
    STA $72
    LDA $CD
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
    BVC _noov_97
    EOR #$80
_noov_97:
    BMI _rel_t_94
    JMP _rel_f_95
_rel_t_94:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_96
_rel_f_95:
    STZ $72
    STZ $73
_rel_end_96:
    LDA $72
    ORA $73
    BNE _skip_98
    JMP _for_end_93
_skip_98:
    JMP _for_body_92
_for_step_91:
    LDA $CC
    STA $72
    LDA $CD
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $CC
    LDA $73
    STA $CD
    JMP _for_cond_90
_for_body_92:
;#CLINE:328
    LDA $CC
    STA $72
    LDA $CD
    STA $73
    LDA $72
    STA $0800
;#CLINE:329
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
    JMP _for_step_91
_for_end_93:
    RTS

_update_audio:
;#CLINE:335
;#CLINE:336
;#CLINE:338
    LDA $A6
    STA $72
    LDA $A7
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
    BVC _noov_102
    EOR #$80
_noov_102:
    BMI _rel_f_100
    ORA $78
    BNE _rel_t_99
    JMP _rel_f_100
_rel_t_99:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_101
_rel_f_100:
    STZ $72
    STZ $73
_rel_end_101:
    LDA $72
    ORA $73
    BNE _skip_105
    JMP _else_103
_skip_105:
;#CLINE:340
    LDA $A6
    STA $72
    LDA $A7
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $A6
    LDA $73
    STA $A7
;#CLINE:341
    LDA $A6
    STA $72
    LDA $A7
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
    BNE _cmp_f_106
    LDA $73
    CMP $75
    BNE _cmp_f_106
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_107
_cmp_f_106:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_107:
    LDA $72
    ORA $73
    BNE _skip_110
    JMP _else_108
_skip_110:
;#CLINE:343
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:344
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
    JMP _endif_109
_else_108:
;#CLINE:348
    LDA $AA
    STA $72
    LDA $AB
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $A8
    STA $72
    LDA $A9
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
    STA $A8
    LDA $73
    STA $A9
;#CLINE:349
    LDA $A8
    STA $72
    LDA $A9
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$28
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
;#CLINE:349
    LDA #$28
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A8
    LDA $73
    STA $A9
_else_115:
;#CLINE:350
    LDA $A8
    STA $72
    LDA $A9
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
    BVC _noov_121
    EOR #$80
_noov_121:
    BMI _rel_f_119
    ORA $78
    BNE _rel_t_118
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
    JMP _else_122
_skip_124:
;#CLINE:350
    LDA #$08
    STA $72
    LDA #$07
    STA $73
    LDA $72
    STA $A8
    LDA $73
    STA $A9
_else_122:
;#CLINE:351
    LDA #$12
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $A6
    STA $72
    LDA $A7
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
    STA $D0
    LDA $73
    STA $D1
;#CLINE:352
    LDA $D0
    STA $72
    LDA $D1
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
    BVC _noov_128
    EOR #$80
_noov_128:
    BMI _rel_f_126
    ORA $78
    BNE _rel_t_125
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
    JMP _else_129
_skip_131:
;#CLINE:352
    LDA #$1F
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $D0
    LDA $73
    STA $D1
_else_129:
;#CLINE:353
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:354
    LDA $A8
    STA $72
    LDA $A9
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
;#CLINE:355
    LDA $A8
    STA $72
    LDA $A9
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
;#CLINE:356
    LDA #$80
    STA $72
    LDA #$00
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
    LDA $74
    ORA $72
    STA $72
    LDA $75
    ORA $73
    STA $73
    LDA $72
    STA $0804
_endif_109:
_else_103:
;#CLINE:360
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
;#CLINE:362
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
;#CLINE:363
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:364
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
    CMP $74
    BNE _cmp_f_139
    LDA $73
    CMP $75
    BNE _cmp_f_139
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_140
_cmp_f_139:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_140:
    LDA $72
    ORA $73
    BNE _skip_143
    JMP _else_141
_skip_143:
;#CLINE:366
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0807
;#CLINE:367
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
    JMP _endif_142
_else_141:
;#CLINE:371
    LDA #$0C
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $AC
    STA $72
    LDA $AD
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
    STA $D0
    LDA $73
    STA $D1
;#CLINE:372
    LDA $D0
    STA $72
    LDA $D1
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
    BVC _noov_147
    EOR #$80
_noov_147:
    BMI _rel_f_145
    ORA $78
    BNE _rel_t_144
    JMP _rel_f_145
_rel_t_144:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_146
_rel_f_145:
    STZ $72
    STZ $73
_rel_end_146:
    LDA $72
    ORA $73
    BNE _skip_150
    JMP _else_148
_skip_150:
;#CLINE:372
    LDA #$1F
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $D0
    LDA $73
    STA $D1
_else_148:
;#CLINE:373
    LDA #$80
    STA $72
    LDA #$00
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
    LDA $74
    ORA $72
    STA $72
    LDA $75
    ORA $73
    STA $73
    LDA $72
    STA $0804
_endif_142:
_else_136:
;#CLINE:377
    LDA $A4
    STA $72
    LDA $A5
    STA $73
    LDA $72
    ORA $73
    BNE _skip_153
    JMP _else_151
_skip_153:
;#CLINE:377
    RTS
_else_151:
;#CLINE:379
    LDA $A2
    STA $72
    LDA $A3
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $A2
    LDA $73
    STA $A3
;#CLINE:380
    LDA $A2
    STA $72
    LDA $A3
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
    BVC _noov_157
    EOR #$80
_noov_157:
    BPL _rel_t_154
    JMP _rel_f_155
_rel_t_154:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_156
_rel_f_155:
    STZ $72
    STZ $73
_rel_end_156:
    LDA $72
    ORA $73
    BNE _skip_160
    JMP _else_158
_skip_160:
;#CLINE:382
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A2
    LDA $73
    STA $A3
;#CLINE:384
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $A0
    STA $72
    LDA $A1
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
    LDA #<(_const_bgm_lead_16+0)
    ADC $7A
    STA $70
    LDA #>(_const_bgm_lead_16+0)
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $CE
    LDA $73
    STA $CF
;#CLINE:385
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:386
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
    BVC _noov_164
    EOR #$80
_noov_164:
    BMI _rel_f_162
    ORA $78
    BNE _rel_t_161
    JMP _rel_f_162
_rel_t_161:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_163
_rel_f_162:
    STZ $72
    STZ $73
_rel_end_163:
    LDA $72
    ORA $73
    BNE _skip_167
    JMP _else_165
_skip_167:
;#CLINE:388
    LDA $CE
    STA $72
    LDA $CF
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
;#CLINE:389
    LDA $CE
    STA $72
    LDA $CF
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
;#CLINE:390
    LDA #$9E
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
    JMP _endif_166
_else_165:
;#CLINE:394
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
_endif_166:
;#CLINE:397
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $A0
    STA $72
    LDA $A1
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
    LDA #<(_const_bgm_bass_17+0)
    ADC $7A
    STA $70
    LDA #>(_const_bgm_bass_17+0)
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $CE
    LDA $73
    STA $CF
;#CLINE:398
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:399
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
    BVC _noov_171
    EOR #$80
_noov_171:
    BMI _rel_f_169
    ORA $78
    BNE _rel_t_168
    JMP _rel_f_169
_rel_t_168:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_170
_rel_f_169:
    STZ $72
    STZ $73
_rel_end_170:
    LDA $72
    ORA $73
    BNE _skip_174
    JMP _else_172
_skip_174:
;#CLINE:401
    LDA $CE
    STA $72
    LDA $CF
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
;#CLINE:402
    LDA $CE
    STA $72
    LDA $CF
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
;#CLINE:403
    LDA #$9C
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
    JMP _endif_173
_else_172:
;#CLINE:407
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
_endif_173:
;#CLINE:410
    LDA $A0
    STA $72
    LDA $A1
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
    STA $A0
    LDA $73
    STA $A1
_else_158:
    RTS

_init_graphics:
;#CLINE:419
    JSR _disp_off
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:420
    JSR _load_default_font
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:423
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
;#CLINE:424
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
;#CLINE:425
    LDA #$02
    STA $72
    LDA #$00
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
    LDA #$06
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
;#CLINE:426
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
    LDA #$06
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
;#CLINE:429
    LDA #$10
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
;#CLINE:430
    LDA #$11
    STA $72
    LDA #$00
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
;#CLINE:433
    LDA #$01
    STA $72
    LDA #$01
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
;#CLINE:434
    LDA #$02
    STA $72
    LDA #$01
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
    LDA #$06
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
;#CLINE:435
    LDA #$03
    STA $72
    LDA #$01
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
    LDA #$01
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
;#CLINE:438
    LDA #$11
    STA $72
    LDA #$01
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
    LDA #$01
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
;#CLINE:439
    LDA #$12
    STA $72
    LDA #$01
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
;#CLINE:440
    LDA #$13
    STA $72
    LDA #$01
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
;#CLINE:443
    LDA #$21
    STA $72
    LDA #$01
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
    LDA #$07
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
;#CLINE:444
    LDA #$22
    STA $72
    LDA #$01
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
;#CLINE:445
    LDA #$23
    STA $72
    LDA #$01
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
    LDA #$01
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
;#CLINE:448
    LDA #$31
    STA $72
    LDA #$01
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
    LDA #$03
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
;#CLINE:449
    LDA #$32
    STA $72
    LDA #$01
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
;#CLINE:450
    LDA #$33
    STA $72
    LDA #$01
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
    LDA #$00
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
;#CLINE:453
    LDA #$00
    STA $72
    LDA #$18
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_gfx_star_1
    STA $72
    LDA #>_const_gfx_star_1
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
;#CLINE:456
    LDA #$00
    STA $72
    LDA #$40
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_spr_ship_p0_2
    STA $72
    LDA #>_const_spr_ship_p0_2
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
;#CLINE:456
    LDA #$10
    STA $72
    LDA #$40
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_spr_ship_p1_3
    STA $72
    LDA #>_const_spr_ship_p1_3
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
;#CLINE:456
    LDA #$20
    STA $72
    LDA #$40
    STA $73
    LDA $72
    STA $B8
    LDA $73
    STA $B9
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BA
    LDA $73
    STA $BB
    JSR _clear_vram_words
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:457
    LDA #$40
    STA $72
    LDA #$40
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_spr_bee_a_p0_4
    STA $72
    LDA #>_const_spr_bee_a_p0_4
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
;#CLINE:457
    LDA #$50
    STA $72
    LDA #$40
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_spr_bee_a_p1_5
    STA $72
    LDA #>_const_spr_bee_a_p1_5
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
;#CLINE:457
    LDA #$60
    STA $72
    LDA #$40
    STA $73
    LDA $72
    STA $B8
    LDA $73
    STA $B9
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BA
    LDA $73
    STA $BB
    JSR _clear_vram_words
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:458
    LDA #$80
    STA $72
    LDA #$40
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_spr_bee_b_p0_6
    STA $72
    LDA #>_const_spr_bee_b_p0_6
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
;#CLINE:458
    LDA #$90
    STA $72
    LDA #$40
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_spr_bee_b_p1_7
    STA $72
    LDA #>_const_spr_bee_b_p1_7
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
;#CLINE:458
    LDA #$A0
    STA $72
    LDA #$40
    STA $73
    LDA $72
    STA $B8
    LDA $73
    STA $B9
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BA
    LDA $73
    STA $BB
    JSR _clear_vram_words
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:459
    LDA #$C0
    STA $72
    LDA #$40
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_spr_boss_p0_8
    STA $72
    LDA #>_const_spr_boss_p0_8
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
;#CLINE:459
    LDA #$D0
    STA $72
    LDA #$40
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_spr_boss_p1_9
    STA $72
    LDA #>_const_spr_boss_p1_9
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
;#CLINE:459
    LDA #$E0
    STA $72
    LDA #$40
    STA $73
    LDA $72
    STA $B8
    LDA $73
    STA $B9
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BA
    LDA $73
    STA $BB
    JSR _clear_vram_words
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:460
    LDA #$00
    STA $72
    LDA #$41
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_spr_laser_p0_10
    STA $72
    LDA #>_const_spr_laser_p0_10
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
;#CLINE:460
    LDA #$10
    STA $72
    LDA #$41
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_spr_laser_p1_11
    STA $72
    LDA #>_const_spr_laser_p1_11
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
;#CLINE:460
    LDA #$20
    STA $72
    LDA #$41
    STA $73
    LDA $72
    STA $B8
    LDA $73
    STA $B9
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BA
    LDA $73
    STA $BB
    JSR _clear_vram_words
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:461
    LDA #$40
    STA $72
    LDA #$41
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_spr_ebullet_p0_12
    STA $72
    LDA #>_const_spr_ebullet_p0_12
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
;#CLINE:461
    LDA #$50
    STA $72
    LDA #$41
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_spr_ebullet_p1_13
    STA $72
    LDA #>_const_spr_ebullet_p1_13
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
;#CLINE:461
    LDA #$60
    STA $72
    LDA #$41
    STA $73
    LDA $72
    STA $B8
    LDA $73
    STA $B9
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BA
    LDA $73
    STA $BB
    JSR _clear_vram_words
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:462
    LDA #$80
    STA $72
    LDA #$41
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_spr_expl_p0_14
    STA $72
    LDA #>_const_spr_expl_p0_14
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
;#CLINE:462
    LDA #$90
    STA $72
    LDA #$41
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_spr_expl_p1_15
    STA $72
    LDA #>_const_spr_expl_p1_15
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
;#CLINE:462
    LDA #$A0
    STA $72
    LDA #$41
    STA $73
    LDA $72
    STA $B8
    LDA $73
    STA $B9
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BA
    LDA $73
    STA $BB
    JSR _clear_vram_words
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:464
    JSR _hide_all_sprites
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:467
    LDA #$13
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0000
;#CLINE:467
    LDA #$00
    STA $72
    LDA #$7F
    STA $73
    LDA $72
    STA $B0
    LDA $73
    STA $B1
    JSR _write_vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:468
    LDA #$0F
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0000
;#CLINE:468
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $B0
    LDA $73
    STA $B1
    JSR _write_vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:469
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0000
;#CLINE:469
    LDA #$C8
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $B0
    LDA $73
    STA $B1
    JSR _write_vram_word
    LDA $76
    STA $72
    LDA $77
    STA $73
    RTS

_clear_playfield:
;#CLINE:474
;#CLINE:475
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $D4
    LDA $73
    STA $D5
_for_cond_175:
    LDA $D4
    STA $72
    LDA $D5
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
    BVC _noov_182
    EOR #$80
_noov_182:
    BMI _rel_t_179
    JMP _rel_f_180
_rel_t_179:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_181
_rel_f_180:
    STZ $72
    STZ $73
_rel_end_181:
    LDA $72
    ORA $73
    BNE _skip_183
    JMP _for_end_178
_skip_183:
    JMP _for_body_177
_for_step_176:
    LDA $D4
    STA $72
    LDA $D5
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $D4
    LDA $73
    STA $D5
    JMP _for_cond_175
_for_body_177:
;#CLINE:477
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $D2
    LDA $73
    STA $D3
_for_cond_184:
    LDA $D2
    STA $72
    LDA $D3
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
    BVC _noov_191
    EOR #$80
_noov_191:
    BMI _rel_t_188
    JMP _rel_f_189
_rel_t_188:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_190
_rel_f_189:
    STZ $72
    STZ $73
_rel_end_190:
    LDA $72
    ORA $73
    BNE _skip_192
    JMP _for_end_187
_skip_192:
    JMP _for_body_186
_for_step_185:
    LDA $D2
    STA $72
    LDA $D3
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $D2
    LDA $73
    STA $D3
    JMP _for_cond_184
_for_body_186:
;#CLINE:479
    LDA $D2
    STA $72
    LDA $D3
    STA $73
    LDA $72
    STA $B2
    LDA $73
    STA $B3
    LDA $D4
    STA $72
    LDA $D5
    STA $73
    LDA $72
    STA $B4
    LDA $73
    STA $B5
    LDA #$20
    STA $72
    LDA #$01
    STA $73
    LDA $72
    STA $B6
    LDA $73
    STA $B7
    JSR _draw_tile
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _for_step_185
_for_end_187:
    JMP _for_step_176
_for_end_178:
    RTS

_draw_starfield:
;#CLINE:486
;#CLINE:487
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $D6
    LDA $73
    STA $D7
_for_cond_193:
    LDA $D6
    STA $72
    LDA $D7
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
    BVC _noov_200
    EOR #$80
_noov_200:
    BMI _rel_t_197
    JMP _rel_f_198
_rel_t_197:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_199
_rel_f_198:
    STZ $72
    STZ $73
_rel_end_199:
    LDA $72
    ORA $73
    BNE _skip_201
    JMP _for_end_196
_skip_201:
    JMP _for_body_195
_for_step_194:
    LDA $D6
    STA $72
    LDA $D7
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $D6
    LDA $73
    STA $D7
    JMP _for_cond_193
_for_body_195:
;#CLINE:489
    LDA $D6
    STA $72
    LDA $D7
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
    STA $D8
    LDA $73
    STA $D9
;#CLINE:490
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $D6
    STA $72
    LDA $D7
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
    PHA
    LDA $73
    PHA
    LDA #$19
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
    LDA $74
    STA $72
    LDA $75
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
;#CLINE:491
    LDA $D8
    STA $72
    LDA $D9
    STA $73
    LDA $72
    STA $B2
    LDA $73
    STA $B3
    LDA $DA
    STA $72
    LDA $DB
    STA $73
    LDA $72
    STA $B4
    LDA $73
    STA $B5
    LDA #$01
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
    STA $B6
    LDA $73
    STA $B7
    JSR _draw_tile
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _for_step_194
_for_end_196:
    RTS

_draw_hud_labels:
;#CLINE:497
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
;#CLINE:498
    LDA #<_str_202
    STA $72
    LDA #>_str_202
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
;#CLINE:499
    LDA #<_str_203
    STA $72
    LDA #>_str_203
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$0E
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
;#CLINE:500
    LDA #<_str_204
    STA $72
    LDA #>_str_204
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$18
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
;#CLINE:501
    LDA #<_str_205
    STA $72
    LDA #>_str_205
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$1C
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
;#CLINE:502
    LDA $84
    STA $72
    LDA $85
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
    LDA #$19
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
;#CLINE:503
    LDA $86
    STA $72
    LDA $87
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
    LDA #$1D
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
    RTS

_draw_hud:
;#CLINE:508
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
;#CLINE:509
    LDA $80
    STA $72
    LDA $81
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
    LDA #$07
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
;#CLINE:510
    LDA $82
    STA $72
    LDA $83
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
    LDA #$11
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
    RTS

_spawn_explosion:
;#CLINE:515
;#CLINE:516
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $E0
    LDA $73
    STA $E1
_for_cond_206:
    LDA $E0
    STA $72
    LDA $E1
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
    BVC _noov_213
    EOR #$80
_noov_213:
    BMI _rel_t_210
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
    BNE _skip_214
    JMP _for_end_209
_skip_214:
    JMP _for_body_208
_for_step_207:
    LDA $E0
    STA $72
    LDA $E1
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $E0
    LDA $73
    STA $E1
    JMP _for_cond_206
_for_body_208:
;#CLINE:518
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $E0
    STA $72
    LDA $E1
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
    LDA #$6B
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
    BNE _cmp_f_215
    LDA $73
    CMP $75
    BNE _cmp_f_215
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_216
_cmp_f_215:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_216:
    LDA $72
    ORA $73
    BNE _skip_219
    JMP _else_217
_skip_219:
;#CLINE:520
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $E0
    STA $72
    LDA $E1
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
    LDA #$63
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA $DC
    STA $72
    LDA $DD
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:521
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $E0
    STA $72
    LDA $E1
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
    LDA #$67
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA $DE
    STA $72
    LDA $DF
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:522
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $E0
    STA $72
    LDA $E1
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
    LDA #$6B
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$0E
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:523
    RTS
_else_217:
    JMP _for_step_207
_for_end_209:
    RTS

_init_wave:
;#CLINE:530
;#CLINE:531
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $E6
    LDA $73
    STA $E7
;#CLINE:532
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $E2
    LDA $73
    STA $E3
_for_cond_220:
    LDA $E2
    STA $72
    LDA $E3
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
    BVC _noov_227
    EOR #$80
_noov_227:
    BMI _rel_t_224
    JMP _rel_f_225
_rel_t_224:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_226
_rel_f_225:
    STZ $72
    STZ $73
_rel_end_226:
    LDA $72
    ORA $73
    BNE _skip_228
    JMP _for_end_223
_skip_228:
    JMP _for_body_222
_for_step_221:
    LDA $E2
    STA $72
    LDA $E3
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $E2
    LDA $73
    STA $E3
    JMP _for_cond_220
_for_body_222:
;#CLINE:534
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $E4
    LDA $73
    STA $E5
_for_cond_229:
    LDA $E4
    STA $72
    LDA $E5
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
    BVC _noov_236
    EOR #$80
_noov_236:
    BMI _rel_t_233
    JMP _rel_f_234
_rel_t_233:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_235
_rel_f_234:
    STZ $72
    STZ $73
_rel_end_235:
    LDA $72
    ORA $73
    BNE _skip_237
    JMP _for_end_232
_skip_237:
    JMP _for_body_231
_for_step_230:
    LDA $E4
    STA $72
    LDA $E5
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $E4
    LDA $73
    STA $E5
    JMP _for_cond_229
_for_body_231:
;#CLINE:536
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $E6
    STA $72
    LDA $E7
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
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:537
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $E6
    STA $72
    LDA $E7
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
    LDA #$0C
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA $E2
    STA $72
    LDA $E3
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
    BNE _cmp_f_238
    LDA $73
    CMP $75
    BNE _cmp_f_238
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_239
_cmp_f_238:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_239:
    LDA $72
    ORA $73
    BNE _skip_242
    JMP _tern_f_240
_skip_242:
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_241
_tern_f_240:
    LDA $E2
    STA $72
    LDA $E3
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
    BNE _cmp_f_243
    LDA $73
    CMP $75
    BNE _cmp_f_243
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_244
_cmp_f_243:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_244:
    LDA $72
    ORA $73
    BNE _skip_247
    JMP _tern_f_245
_skip_247:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_246
_tern_f_245:
    LDA #$00
    STA $72
    LDA #$00
    STA $73
_tern_end_246:
_tern_end_241:
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:538
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $E6
    STA $72
    LDA $E7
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
    LDA #$3C
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$2C
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $E4
    STA $72
    LDA $E5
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
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:539
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $E6
    STA $72
    LDA $E7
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
    LDA #$48
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$1C
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $E2
    STA $72
    LDA $E3
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$18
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
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:540
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $E6
    STA $72
    LDA $E7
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
    LDA #$18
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
    LDA $E6
    STA $72
    LDA $E7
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
    LDA #$3C
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:541
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $E6
    STA $72
    LDA $E7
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
    LDA #$24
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
    LDA $E6
    STA $72
    LDA $E7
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
    LDA #$48
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:542
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $E6
    STA $72
    LDA $E7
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
    LDA #$30
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:543
    LDA $E6
    STA $72
    LDA $E7
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $E6
    LDA $73
    STA $E7
    JMP _for_step_230
_for_end_232:
    JMP _for_step_221
_for_end_223:
;#CLINE:546
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $E6
    LDA $73
    STA $E7
_for_cond_248:
    LDA $E6
    STA $72
    LDA $E7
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
    BVC _noov_255
    EOR #$80
_noov_255:
    BMI _rel_t_252
    JMP _rel_f_253
_rel_t_252:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_254
_rel_f_253:
    STZ $72
    STZ $73
_rel_end_254:
    LDA $72
    ORA $73
    BNE _skip_256
    JMP _for_end_251
_skip_256:
    JMP _for_body_250
_for_step_249:
    LDA $E6
    STA $72
    LDA $E7
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $E6
    LDA $73
    STA $E7
    JMP _for_cond_248
_for_body_250:
;#CLINE:546
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $E6
    STA $72
    LDA $E7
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
    LDA #$54
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
    JMP _for_step_249
_for_end_251:
;#CLINE:547
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $E6
    LDA $73
    STA $E7
_for_cond_257:
    LDA $E6
    STA $72
    LDA $E7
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
    BVC _noov_264
    EOR #$80
_noov_264:
    BMI _rel_t_261
    JMP _rel_f_262
_rel_t_261:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_263
_rel_f_262:
    STZ $72
    STZ $73
_rel_end_263:
    LDA $72
    ORA $73
    BNE _skip_265
    JMP _for_end_260
_skip_265:
    JMP _for_body_259
_for_step_258:
    LDA $E6
    STA $72
    LDA $E7
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $E6
    LDA $73
    STA $E7
    JMP _for_cond_257
_for_body_259:
;#CLINE:547
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $E6
    STA $72
    LDA $E7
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
    LDA #$5A
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
    JMP _for_step_258
_for_end_260:
;#CLINE:548
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $E6
    LDA $73
    STA $E7
_for_cond_266:
    LDA $E6
    STA $72
    LDA $E7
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
    BVC _noov_273
    EOR #$80
_noov_273:
    BMI _rel_t_270
    JMP _rel_f_271
_rel_t_270:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_272
_rel_f_271:
    STZ $72
    STZ $73
_rel_end_272:
    LDA $72
    ORA $73
    BNE _skip_274
    JMP _for_end_269
_skip_274:
    JMP _for_body_268
_for_step_267:
    LDA $E6
    STA $72
    LDA $E7
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $E6
    LDA $73
    STA $E7
    JMP _for_cond_266
_for_body_268:
;#CLINE:548
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $E6
    STA $72
    LDA $E7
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
    LDA #$6B
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
    JMP _for_step_267
_for_end_269:
;#CLINE:549
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $8C
    LDA $73
    STA $8D
;#CLINE:550
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $8E
    LDA $73
    STA $8F
;#CLINE:551
    LDA #$0C
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $96
    LDA $73
    STA $97
;#CLINE:552
    LDA #$0C
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $98
    LDA $73
    STA $99
;#CLINE:553
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $9A
    LDA $73
    STA $9B
;#CLINE:554
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $9E
    LDA $73
    STA $9F
    RTS

_render_all_sprites:
;#CLINE:559
;#CLINE:560
;#CLINE:561
;#CLINE:564
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $E8
    LDA $73
    STA $E9
;#CLINE:565
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0000
;#CLINE:566
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0002
;#CLINE:567
    LDA #$7F
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
;#CLINE:568
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0000
;#CLINE:570
    LDA $8A
    STA $72
    LDA $8B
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
    BNE _cmp_f_275
    LDA $73
    CMP $75
    BNE _cmp_f_275
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_276
_cmp_f_275:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_276:
    LDA $72
    ORA $73
    BEQ _skip_279
    JMP _or_true_277
_skip_279:
    LDA $8A
    STA $72
    LDA $8B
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
    BEQ _skip_280
    JMP _or_true_277
_skip_280:
    STZ $72
    STZ $73
    JMP _or_end_278
_or_true_277:
    LDA #$01
    STA $72
    STZ $73
_or_end_278:
    LDA $72
    ORA $73
    BNE _skip_283
    JMP _else_281
_skip_283:
;#CLINE:572
    LDA $88
    STA $72
    LDA $89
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
    STA $EE
    LDA $73
    STA $EF
;#CLINE:573
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0002
;#CLINE:573
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
;#CLINE:574
    LDA $EE
    STA $72
    LDA $EF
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
;#CLINE:574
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
    BVC _noov_287
    EOR #$80
_noov_287:
    BPL _rel_t_284
    JMP _rel_f_285
_rel_t_284:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_286
_rel_f_285:
    STZ $72
    STZ $73
_rel_end_286:
    LDA $72
    ORA $73
    BNE _skip_290
    JMP _tern_f_288
_skip_290:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_289
_tern_f_288:
    LDA #$00
    STA $72
    LDA #$00
    STA $73
_tern_end_289:
    LDA $72
    STA $0003
;#CLINE:575
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0002
;#CLINE:575
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
;#CLINE:576
    LDA #$80
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0002
;#CLINE:576
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
;#CLINE:577
    LDA $E8
    STA $72
    LDA $E9
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $E8
    LDA $73
    STA $E9
_else_281:
;#CLINE:580
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $EA
    LDA $73
    STA $EB
_for_cond_291:
    LDA $EA
    STA $72
    LDA $EB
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
    BVC _noov_298
    EOR #$80
_noov_298:
    BMI _rel_t_295
    JMP _rel_f_296
_rel_t_295:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_297
_rel_f_296:
    STZ $72
    STZ $73
_rel_end_297:
    LDA $72
    ORA $73
    BNE _skip_299
    JMP _for_end_294
_skip_299:
    JMP _for_body_293
_for_step_292:
    LDA $EA
    STA $72
    LDA $EB
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $EA
    LDA $73
    STA $EB
    JMP _for_cond_291
_for_body_293:
;#CLINE:582
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $EA
    STA $72
    LDA $EB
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
    LDA #$54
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
    ORA $73
    BNE _skip_302
    JMP _else_300
_skip_302:
;#CLINE:584
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $EA
    STA $72
    LDA $EB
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
    LDA #$58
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
    STA $EC
    LDA $73
    STA $ED
;#CLINE:585
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $EA
    STA $72
    LDA $EB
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
    LDA #$56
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
    STA $EE
    LDA $73
    STA $EF
;#CLINE:586
    LDA $EC
    STA $72
    LDA $ED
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
;#CLINE:586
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
    BVC _noov_306
    EOR #$80
_noov_306:
    BPL _rel_t_303
    JMP _rel_f_304
_rel_t_303:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_305
_rel_f_304:
    STZ $72
    STZ $73
_rel_end_305:
    LDA $72
    ORA $73
    BNE _skip_309
    JMP _tern_f_307
_skip_309:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_308
_tern_f_307:
    LDA #$00
    STA $72
    LDA #$00
    STA $73
_tern_end_308:
    LDA $72
    STA $0003
;#CLINE:587
    LDA $EE
    STA $72
    LDA $EF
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
;#CLINE:587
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
    BVC _noov_313
    EOR #$80
_noov_313:
    BPL _rel_t_310
    JMP _rel_f_311
_rel_t_310:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_312
_rel_f_311:
    STZ $72
    STZ $73
_rel_end_312:
    LDA $72
    ORA $73
    BNE _skip_316
    JMP _tern_f_314
_skip_316:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_315
_tern_f_314:
    LDA #$00
    STA $72
    LDA #$00
    STA $73
_tern_end_315:
    LDA $72
    STA $0003
;#CLINE:588
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0002
;#CLINE:588
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
;#CLINE:589
    LDA #$81
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0002
;#CLINE:589
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
;#CLINE:590
    LDA $E8
    STA $72
    LDA $E9
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $E8
    LDA $73
    STA $E9
_else_300:
    JMP _for_step_292
_for_end_294:
;#CLINE:594
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $EA
    LDA $73
    STA $EB
_for_cond_317:
    LDA $EA
    STA $72
    LDA $EB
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
    BVC _noov_324
    EOR #$80
_noov_324:
    BMI _rel_t_321
    JMP _rel_f_322
_rel_t_321:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_323
_rel_f_322:
    STZ $72
    STZ $73
_rel_end_323:
    LDA $72
    ORA $73
    BNE _skip_325
    JMP _for_end_320
_skip_325:
    JMP _for_body_319
_for_step_318:
    LDA $EA
    STA $72
    LDA $EB
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $EA
    LDA $73
    STA $EB
    JMP _for_cond_317
_for_body_319:
;#CLINE:596
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $EA
    STA $72
    LDA $EB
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
    LDA #$5A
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
    ORA $73
    BNE _skip_328
    JMP _else_326
_skip_328:
;#CLINE:598
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $EA
    STA $72
    LDA $EB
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
    LDA #$60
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
    STA $EC
    LDA $73
    STA $ED
;#CLINE:599
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $EA
    STA $72
    LDA $EB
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
    LDA #$5D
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
    STA $EE
    LDA $73
    STA $EF
;#CLINE:600
    LDA $EC
    STA $72
    LDA $ED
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
;#CLINE:600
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
    BVC _noov_332
    EOR #$80
_noov_332:
    BPL _rel_t_329
    JMP _rel_f_330
_rel_t_329:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_331
_rel_f_330:
    STZ $72
    STZ $73
_rel_end_331:
    LDA $72
    ORA $73
    BNE _skip_335
    JMP _tern_f_333
_skip_335:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_334
_tern_f_333:
    LDA #$00
    STA $72
    LDA #$00
    STA $73
_tern_end_334:
    LDA $72
    STA $0003
;#CLINE:601
    LDA $EE
    STA $72
    LDA $EF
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
;#CLINE:601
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
    BVC _noov_339
    EOR #$80
_noov_339:
    BPL _rel_t_336
    JMP _rel_f_337
_rel_t_336:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_338
_rel_f_337:
    STZ $72
    STZ $73
_rel_end_338:
    LDA $72
    ORA $73
    BNE _skip_342
    JMP _tern_f_340
_skip_342:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_341
_tern_f_340:
    LDA #$00
    STA $72
    LDA #$00
    STA $73
_tern_end_341:
    LDA $72
    STA $0003
;#CLINE:602
    LDA #$0A
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0002
;#CLINE:602
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
;#CLINE:603
    LDA #$83
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0002
;#CLINE:603
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
;#CLINE:604
    LDA $E8
    STA $72
    LDA $E9
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $E8
    LDA $73
    STA $E9
_else_326:
    JMP _for_step_318
_for_end_320:
;#CLINE:608
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $EA
    LDA $73
    STA $EB
_for_cond_343:
    LDA $EA
    STA $72
    LDA $EB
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
    LDA $EA
    STA $72
    LDA $EB
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $EA
    LDA $73
    STA $EB
    JMP _for_cond_343
_for_body_345:
;#CLINE:610
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $EA
    STA $72
    LDA $EB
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
    LDA #$6B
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
    JMP _else_356
_skip_358:
;#CLINE:612
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $EA
    STA $72
    LDA $EB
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
    LDA #$67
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
    STA $EC
    LDA $73
    STA $ED
;#CLINE:613
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $EA
    STA $72
    LDA $EB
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
    LDA #$63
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
    STA $EE
    LDA $73
    STA $EF
;#CLINE:614
    LDA $EC
    STA $72
    LDA $ED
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
;#CLINE:614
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
    BVC _noov_362
    EOR #$80
_noov_362:
    BPL _rel_t_359
    JMP _rel_f_360
_rel_t_359:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_361
_rel_f_360:
    STZ $72
    STZ $73
_rel_end_361:
    LDA $72
    ORA $73
    BNE _skip_365
    JMP _tern_f_363
_skip_365:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_364
_tern_f_363:
    LDA #$00
    STA $72
    LDA #$00
    STA $73
_tern_end_364:
    LDA $72
    STA $0003
;#CLINE:615
    LDA $EE
    STA $72
    LDA $EF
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
;#CLINE:615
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
    BVC _noov_369
    EOR #$80
_noov_369:
    BPL _rel_t_366
    JMP _rel_f_367
_rel_t_366:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_368
_rel_f_367:
    STZ $72
    STZ $73
_rel_end_368:
    LDA $72
    ORA $73
    BNE _skip_372
    JMP _tern_f_370
_skip_372:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_371
_tern_f_370:
    LDA #$00
    STA $72
    LDA #$00
    STA $73
_tern_end_371:
    LDA $72
    STA $0003
;#CLINE:616
    LDA #$0C
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0002
;#CLINE:616
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
;#CLINE:617
    LDA #$83
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0002
;#CLINE:617
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
;#CLINE:618
    LDA $E8
    STA $72
    LDA $E9
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $E8
    LDA $73
    STA $E9
_else_356:
    JMP _for_step_344
_for_end_346:
;#CLINE:622
    LDA $E8
    STA $72
    LDA $E9
    STA $73
    LDA $72
    STA $EA
    LDA $73
    STA $EB
;#CLINE:623
_while_start_373:
    LDA $EA
    STA $72
    LDA $EB
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $98
    STA $72
    LDA $99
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
    BVC _noov_378
    EOR #$80
_noov_378:
    BMI _rel_t_375
    JMP _rel_f_376
_rel_t_375:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_377
_rel_f_376:
    STZ $72
    STZ $73
_rel_end_377:
    LDA $72
    ORA $73
    BNE _skip_379
    JMP _while_end_374
_skip_379:
;#CLINE:625
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0002
;#CLINE:625
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
;#CLINE:626
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0002
;#CLINE:626
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
;#CLINE:627
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0002
;#CLINE:627
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
;#CLINE:628
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0002
;#CLINE:628
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
;#CLINE:629
    LDA $EA
    STA $72
    LDA $EB
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $EA
    LDA $73
    STA $EB
    JMP _while_start_373
_while_end_374:
;#CLINE:631
    LDA $E8
    STA $72
    LDA $E9
    STA $73
    LDA $72
    STA $98
    LDA $73
    STA $99
;#CLINE:634
    LDA $90
    STA $72
    LDA $91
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
    BNE _skip_382
    JMP _tern_f_380
_skip_382:
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_381
_tern_f_380:
    LDA #$04
    STA $72
    LDA #$00
    STA $73
_tern_end_381:
    LDA $72
    STA $226F
;#CLINE:635
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    LDA $72
    ORA $73
    BEQ _skip_385
    JMP _or_true_383
_skip_385:
    LDA $9C
    STA $72
    LDA $9D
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
    BNE _cmp_f_386
    LDA $73
    CMP $75
    BNE _cmp_f_386
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_387
_cmp_f_386:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_387:
    LDA $72
    ORA $73
    BEQ _skip_388
    JMP _or_true_383
_skip_388:
    STZ $72
    STZ $73
    JMP _or_end_384
_or_true_383:
    LDA #$01
    STA $72
    STZ $73
_or_end_384:
    LDA $72
    ORA $73
    BEQ _skip_391
    JMP _or_true_389
_skip_391:
    LDA $90
    STA $72
    LDA $91
    STA $73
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
    BNE _cmp_f_392
    LDA $73
    CMP $75
    BNE _cmp_f_392
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_393
_cmp_f_392:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_393:
    LDA $72
    ORA $73
    BEQ _skip_394
    JMP _or_true_389
_skip_394:
    STZ $72
    STZ $73
    JMP _or_end_390
_or_true_389:
    LDA #$01
    STA $72
    STZ $73
_or_end_390:
    LDA $72
    ORA $73
    BNE _skip_397
    JMP _else_395
_skip_397:
;#CLINE:637
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $9A
    LDA $73
    STA $9B
;#CLINE:638
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0000
;#CLINE:639
    LDA #$30
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0002
;#CLINE:640
    LDA #$7F
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
;#CLINE:641
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0000
;#CLINE:642
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $EA
    LDA $73
    STA $EB
_for_cond_398:
    LDA $EA
    STA $72
    LDA $EB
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
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_405
    EOR #$80
_noov_405:
    BMI _rel_t_402
    JMP _rel_f_403
_rel_t_402:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_404
_rel_f_403:
    STZ $72
    STZ $73
_rel_end_404:
    LDA $72
    ORA $73
    BNE _skip_406
    JMP _for_end_401
_skip_406:
    JMP _for_body_400
_for_step_399:
    LDA $EA
    STA $72
    LDA $EB
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $EA
    LDA $73
    STA $EB
    JMP _for_cond_398
_for_body_400:
;#CLINE:644
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $EA
    STA $72
    LDA $EB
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
    ORA $73
    BNE _skip_409
    JMP _else_407
_skip_409:
;#CLINE:646
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $EA
    STA $72
    LDA $EB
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
    LDA #$0C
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
    STA $2270
;#CLINE:647
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $EA
    STA $72
    LDA $EB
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
    LDA #$24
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
    STA $EC
    LDA $73
    STA $ED
;#CLINE:648
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $EA
    STA $72
    LDA $EB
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
    LDA #$18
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
    STA $EE
    LDA $73
    STA $EF
;#CLINE:649
    LDA $EC
    STA $72
    LDA $ED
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
;#CLINE:649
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
    BVC _noov_413
    EOR #$80
_noov_413:
    BPL _rel_t_410
    JMP _rel_f_411
_rel_t_410:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_412
_rel_f_411:
    STZ $72
    STZ $73
_rel_end_412:
    LDA $72
    ORA $73
    BNE _skip_416
    JMP _tern_f_414
_skip_416:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_415
_tern_f_414:
    LDA #$00
    STA $72
    LDA #$00
    STA $73
_tern_end_415:
    LDA $72
    STA $0003
;#CLINE:650
    LDA $EE
    STA $72
    LDA $EF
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
;#CLINE:650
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
    BVC _noov_420
    EOR #$80
_noov_420:
    BPL _rel_t_417
    JMP _rel_f_418
_rel_t_417:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_419
_rel_f_418:
    STZ $72
    STZ $73
_rel_end_419:
    LDA $72
    ORA $73
    BNE _skip_423
    JMP _tern_f_421
_skip_423:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_422
_tern_f_421:
    LDA #$00
    STA $72
    LDA #$00
    STA $73
_tern_end_422:
    LDA $72
    STA $0003
;#CLINE:651
    LDA $2270
    STA $72
    STZ $73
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
    BNE _cmp_f_424
    LDA $73
    CMP $75
    BNE _cmp_f_424
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_425
_cmp_f_424:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_425:
    LDA $72
    ORA $73
    BNE _skip_428
    JMP _else_426
_skip_428:
;#CLINE:653
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0002
;#CLINE:653
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
;#CLINE:654
    LDA #$82
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0002
;#CLINE:654
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
    JMP _endif_427
_else_426:
;#CLINE:658
    LDA $226F
    STA $72
    STZ $73
    LDA $72
    STA $0002
;#CLINE:658
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
;#CLINE:659
    LDA $2270
    STA $72
    STZ $73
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
    BNE _cmp_f_429
    LDA $73
    CMP $75
    BNE _cmp_f_429
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_430
_cmp_f_429:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_430:
    LDA $72
    ORA $73
    BNE _skip_433
    JMP _tern_f_431
_skip_433:
    LDA #$81
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_432
_tern_f_431:
    LDA #$80
    STA $72
    LDA #$00
    STA $73
_tern_end_432:
    LDA $72
    STA $0002
;#CLINE:659
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
_endif_427:
    JMP _endif_408
_else_407:
;#CLINE:664
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0002
;#CLINE:664
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
;#CLINE:665
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0002
;#CLINE:665
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
;#CLINE:666
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0002
;#CLINE:666
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
;#CLINE:667
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0002
;#CLINE:667
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0003
_endif_408:
    JMP _for_step_399
_for_end_401:
    JMP _endif_396
_else_395:
;#CLINE:671
    LDA $9E
    STA $72
    LDA $9F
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
    BVC _noov_437
    EOR #$80
_noov_437:
    BMI _rel_f_435
    ORA $78
    BNE _rel_t_434
    JMP _rel_f_435
_rel_t_434:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_436
_rel_f_435:
    STZ $72
    STZ $73
_rel_end_436:
    LDA $72
    ORA $73
    BNE _skip_440
    JMP _else_438
_skip_440:
;#CLINE:673
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $EA
    LDA $73
    STA $EB
_for_cond_441:
    LDA $EA
    STA $72
    LDA $EB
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
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_448
    EOR #$80
_noov_448:
    BMI _rel_t_445
    JMP _rel_f_446
_rel_t_445:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_447
_rel_f_446:
    STZ $72
    STZ $73
_rel_end_447:
    LDA $72
    ORA $73
    BNE _skip_449
    JMP _for_end_444
_skip_449:
    JMP _for_body_443
_for_step_442:
    LDA $EA
    STA $72
    LDA $EB
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $EA
    LDA $73
    STA $EB
    JMP _for_cond_441
_for_body_443:
;#CLINE:675
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $EA
    STA $72
    LDA $EB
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
    ORA $73
    BNE _skip_452
    JMP _and_false_450
_skip_452:
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $EA
    STA $72
    LDA $EB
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
    LDA #$30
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
    ORA $73
    BNE _skip_453
    JMP _and_false_450
_skip_453:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_451
_and_false_450:
    STZ $72
    STZ $73
_and_end_451:
    LDA $72
    ORA $73
    BNE _skip_456
    JMP _else_454
_skip_456:
;#CLINE:677
    LDA #$0C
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
    STA $BE
    LDA $73
    STA $BF
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $EA
    STA $72
    LDA $EB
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
    LDA #$18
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
    STA $C0
    LDA $73
    STA $C1
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $EA
    STA $72
    LDA $EB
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
    LDA #$24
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
    STA $C2
    LDA $73
    STA $C3
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $EA
    STA $72
    LDA $EB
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
    LDA #$0C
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
    BNE _cmp_f_457
    LDA $73
    CMP $75
    BNE _cmp_f_457
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_458
_cmp_f_457:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_458:
    LDA $72
    ORA $73
    BNE _skip_461
    JMP _tern_f_459
_skip_461:
    LDA #$06
    STA $72
    LDA #$02
    STA $73
    JMP _tern_end_460
_tern_f_459:
    LDA #$00
    STA $72
    LDA #$02
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $226F
    STA $72
    STZ $73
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
_tern_end_460:
    LDA $72
    STA $C4
    LDA $73
    STA $C5
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $EA
    STA $72
    LDA $EB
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
    LDA #$0C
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
    STA $C6
    LDA $73
    STA $C7
    JSR _set_sprite
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_454:
    JMP _for_step_442
_for_end_444:
_else_438:
_endif_396:
    RTS

_main:
;#CLINE:685
;#CLINE:686
;#CLINE:687
;#CLINE:688
;#CLINE:689
;#CLINE:690
;#CLINE:692
    JSR _init_graphics
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:693
    JSR _init_psg
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:694
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $82
    LDA $73
    STA $83
;#CLINE:695
    LDA #$97
    STA $72
    LDA #$07
    STA $73
    LDA $72
    STA $92
    LDA $73
    STA $93
;#CLINE:696
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $94
    LDA $73
    STA $95
;#CLINE:698
_while_start_462:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    ORA $73
    BNE _skip_464
    JMP _while_end_463
_skip_464:
;#CLINE:701
    JSR _stop_all_sound
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:702
    JSR _hide_all_sprites
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:703
    JSR _clear_playfield
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:704
    JSR _draw_starfield
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:706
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
;#CLINE:707
    LDA #<_str_465
    STA $72
    LDA #>_str_465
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
    LDA #$04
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
;#CLINE:708
    LDA #<_str_466
    STA $72
    LDA #>_str_466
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
;#CLINE:709
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BE
    LDA $73
    STA $BF
    LDA #$54
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C0
    LDA $73
    STA $C1
    LDA #$50
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C2
    LDA $73
    STA $C3
    LDA #$06
    STA $72
    LDA #$02
    STA $73
    LDA $72
    STA $C4
    LDA $73
    STA $C5
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C6
    LDA $73
    STA $C7
    JSR _set_sprite
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:710
    LDA #<_str_467
    STA $72
    LDA #>_str_467
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$0E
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
;#CLINE:711
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BE
    LDA $73
    STA $BF
    LDA #$54
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C0
    LDA $73
    STA $C1
    LDA #$68
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C2
    LDA $73
    STA $C3
    LDA #$02
    STA $72
    LDA #$02
    STA $73
    LDA $72
    STA $C4
    LDA $73
    STA $C5
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C6
    LDA $73
    STA $C7
    JSR _set_sprite
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:712
    LDA #<_str_468
    STA $72
    LDA #>_str_468
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$0E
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
;#CLINE:713
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BE
    LDA $73
    STA $BF
    LDA #$54
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C0
    LDA $73
    STA $C1
    LDA #$80
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C2
    LDA $73
    STA $C3
    LDA #$04
    STA $72
    LDA #$02
    STA $73
    LDA $72
    STA $C4
    LDA $73
    STA $C5
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C6
    LDA $73
    STA $C7
    JSR _set_sprite
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:714
    LDA #<_str_469
    STA $72
    LDA #>_str_469
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$0E
    STA $72
    LDA #$00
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
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:715
    LDA #<_str_470
    STA $72
    LDA #>_str_470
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
    LDA #$13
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
;#CLINE:716
    LDA #<_str_471
    STA $72
    LDA #>_str_471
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
;#CLINE:717
    LDA #<_str_472
    STA $72
    LDA #>_str_472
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
    LDA #$18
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
;#CLINE:719
_while_start_473:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    ORA $73
    BNE _skip_475
    JMP _while_end_474
_skip_475:
;#CLINE:721
    LDA $94
    STA $72
    LDA $95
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
    BNE _cmp_f_476
    LDA $73
    CMP $75
    BNE _cmp_f_476
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_477
_cmp_f_476:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_477:
    LDA $72
    ORA $73
    BNE _skip_480
    JMP _else_478
_skip_480:
;#CLINE:721
    LDA #<_str_481
    STA $72
    LDA #>_str_481
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$0F
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$13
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
    JMP _endif_479
_else_478:
;#CLINE:722
    LDA $94
    STA $72
    LDA $95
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
    BNE _cmp_f_482
    LDA $73
    CMP $75
    BNE _cmp_f_482
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_483
_cmp_f_482:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_483:
    LDA $72
    ORA $73
    BNE _skip_486
    JMP _else_484
_skip_486:
;#CLINE:722
    LDA #<_str_487
    STA $72
    LDA #>_str_487
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$0F
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$13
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
    JMP _endif_485
_else_484:
;#CLINE:723
    LDA #<_str_488
    STA $72
    LDA #>_str_488
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$0F
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$13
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
_endif_485:
_endif_479:
;#CLINE:725
    JSR _vsync
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:726
    LDA $92
    STA $72
    LDA $93
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $92
    LDA $73
    STA $93
;#CLINE:727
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
    STA $2277
    LDA $73
    STA $2278
;#CLINE:728
    LDA $2277
    STA $72
    LDA $2278
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$10
    STA $72
    LDA #$00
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
    BNE _skip_491
    JMP _else_489
_skip_491:
;#CLINE:730
    LDA $94
    STA $72
    LDA $95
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
    JSR __rt_div16
    LDA $74
    STA $72
    LDA $75
    STA $73
    LDA $72
    STA $94
    LDA $73
    STA $95
;#CLINE:731
    JSR _sfx_shoot
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_489:
;#CLINE:733
    LDA $2277
    STA $72
    LDA $2278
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
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    ORA $73
    BNE _skip_494
    JMP _else_492
_skip_494:
;#CLINE:735
    LDA $94
    STA $72
    LDA $95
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
    JSR __rt_div16
    LDA $74
    STA $72
    LDA $75
    STA $73
    LDA $72
    STA $94
    LDA $73
    STA $95
;#CLINE:736
    JSR _sfx_shoot
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_492:
;#CLINE:738
    JSR _update_audio
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:739
    LDA $2277
    STA $72
    LDA $2278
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
    LDA #$02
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
    BNE _skip_497
    JMP _else_495
_skip_497:
;#CLINE:739
    JMP _while_end_474
_else_495:
    JMP _while_start_473
_while_end_474:
;#CLINE:743
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $80
    LDA $73
    STA $81
;#CLINE:744
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $84
    LDA $73
    STA $85
;#CLINE:745
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $86
    LDA $73
    STA $87
;#CLINE:746
    LDA #$78
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $88
    LDA $73
    STA $89
;#CLINE:747
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $8A
    LDA $73
    STA $8B
;#CLINE:748
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $227B
    LDA $73
    STA $227C
;#CLINE:749
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $9C
    LDA $73
    STA $9D
;#CLINE:750
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $227D
    LDA $73
    STA $227E
;#CLINE:751
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $90
    LDA $73
    STA $91
;#CLINE:752
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A4
    LDA $73
    STA $A5
;#CLINE:754
    JSR _hide_all_sprites
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:755
    JSR _clear_playfield
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:756
    JSR _draw_starfield
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:757
    JSR _init_wave
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:758
    JSR _draw_hud_labels
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:759
    JSR _draw_hud
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:762
_while_start_498:
    LDA $86
    STA $72
    LDA $87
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
    BVC _noov_503
    EOR #$80
_noov_503:
    BMI _rel_f_501
    ORA $78
    BNE _rel_t_500
    JMP _rel_f_501
_rel_t_500:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_502
_rel_f_501:
    STZ $72
    STZ $73
_rel_end_502:
    LDA $72
    ORA $73
    BNE _skip_504
    JMP _while_end_499
_skip_504:
;#CLINE:764
    JSR _vsync
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:765
    LDA $90
    STA $72
    LDA $91
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $90
    LDA $73
    STA $91
;#CLINE:766
    JSR _update_audio
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:768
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
    STA $2275
    LDA $73
    STA $2276
;#CLINE:769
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
    STA $2277
    LDA $73
    STA $2278
;#CLINE:771
    LDA $2277
    STA $72
    LDA $2278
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
    BNE _skip_507
    JMP _else_505
_skip_507:
;#CLINE:771
    LDA $A4
    STA $72
    LDA $A5
    STA $73
    LDA $72
    ORA $73
    BNE _skip_510
    JMP _not_z_508
_skip_510:
    STZ $72
    STZ $73
    JMP _not_end_509
_not_z_508:
    LDA #$01
    STA $72
    STZ $73
_not_end_509:
    LDA $72
    STA $A4
    LDA $73
    STA $A5
_else_505:
;#CLINE:772
    LDA $A4
    STA $72
    LDA $A5
    STA $73
    LDA $72
    ORA $73
    BNE _skip_513
    JMP _else_511
_skip_513:
;#CLINE:774
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:774
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:775
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:775
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
_else_511:
;#CLINE:779
    LDA $2275
    STA $72
    LDA $2276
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
    BNE _skip_516
    JMP _and_false_514
_skip_516:
    LDA $88
    STA $72
    LDA $89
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
    BVC _noov_520
    EOR #$80
_noov_520:
    BMI _rel_f_518
    ORA $78
    BNE _rel_t_517
    JMP _rel_f_518
_rel_t_517:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_519
_rel_f_518:
    STZ $72
    STZ $73
_rel_end_519:
    LDA $72
    ORA $73
    BNE _skip_521
    JMP _and_false_514
_skip_521:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_515
_and_false_514:
    STZ $72
    STZ $73
_and_end_515:
    LDA $72
    ORA $73
    BNE _skip_524
    JMP _else_522
_skip_524:
;#CLINE:779
    LDA #$02
    STA $72
    LDA #$00
    STA $73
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
    LDA $88
    STA $72
    LDA $89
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
    STA $88
    LDA $73
    STA $89
_else_522:
;#CLINE:780
    LDA $2275
    STA $72
    LDA $2276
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
    BNE _skip_527
    JMP _and_false_525
_skip_527:
    LDA $88
    STA $72
    LDA $89
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$E8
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
    BVC _noov_531
    EOR #$80
_noov_531:
    BMI _rel_t_528
    JMP _rel_f_529
_rel_t_528:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_530
_rel_f_529:
    STZ $72
    STZ $73
_rel_end_530:
    LDA $72
    ORA $73
    BNE _skip_532
    JMP _and_false_525
_skip_532:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_526
_and_false_525:
    STZ $72
    STZ $73
_and_end_526:
    LDA $72
    ORA $73
    BNE _skip_535
    JMP _else_533
_skip_535:
;#CLINE:780
    LDA #$02
    STA $72
    LDA #$00
    STA $73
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
    LDA $88
    STA $72
    LDA $89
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
    STA $88
    LDA $73
    STA $89
_else_533:
;#CLINE:783
    LDA $227B
    STA $72
    LDA $227C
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
    BVC _noov_539
    EOR #$80
_noov_539:
    BMI _rel_f_537
    ORA $78
    BNE _rel_t_536
    JMP _rel_f_537
_rel_t_536:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_538
_rel_f_537:
    STZ $72
    STZ $73
_rel_end_538:
    LDA $72
    ORA $73
    BNE _skip_542
    JMP _else_540
_skip_542:
;#CLINE:783
    LDA $227B
    STA $72
    LDA $227C
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $227B
    LDA $73
    STA $227C
_else_540:
;#CLINE:784
    LDA $2275
    STA $72
    LDA $2276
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
    LDA #$02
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
    BNE _cmp_f_543
    LDA $73
    CMP $75
    BNE _cmp_f_543
    LDA #$00
    STA $72
    STZ $73
    JMP _cmp_end_544
_cmp_f_543:
    LDA #$01
    STA $72
    STZ $73
_cmp_end_544:
    LDA $72
    ORA $73
    BNE _skip_547
    JMP _and_false_545
_skip_547:
    LDA $227B
    STA $72
    LDA $227C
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
    BNE _cmp_f_548
    LDA $73
    CMP $75
    BNE _cmp_f_548
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_549
_cmp_f_548:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_549:
    LDA $72
    ORA $73
    BNE _skip_550
    JMP _and_false_545
_skip_550:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_546
_and_false_545:
    STZ $72
    STZ $73
_and_end_546:
    LDA $72
    ORA $73
    BNE _skip_553
    JMP _else_551
_skip_553:
;#CLINE:786
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2271
    LDA $73
    STA $2272
_for_cond_554:
    LDA $2271
    STA $72
    LDA $2272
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
    BVC _noov_561
    EOR #$80
_noov_561:
    BMI _rel_t_558
    JMP _rel_f_559
_rel_t_558:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_560
_rel_f_559:
    STZ $72
    STZ $73
_rel_end_560:
    LDA $72
    ORA $73
    BNE _skip_562
    JMP _for_end_557
_skip_562:
    JMP _for_body_556
_for_step_555:
    LDA $2271
    STA $72
    LDA $2272
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $2271
    LDA $73
    STA $2272
    JMP _for_cond_554
_for_body_556:
;#CLINE:788
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$54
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
    ORA $73
    BNE _skip_565
    JMP _not_z_563
_skip_565:
    STZ $72
    STZ $73
    JMP _not_end_564
_not_z_563:
    LDA #$01
    STA $72
    STZ $73
_not_end_564:
    LDA $72
    ORA $73
    BNE _skip_568
    JMP _else_566
_skip_568:
;#CLINE:790
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$54
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:791
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$56
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA $88
    STA $72
    LDA $89
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:792
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$58
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$C8
    STA $72
    LDA #$00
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
;#CLINE:793
    LDA $94
    STA $72
    LDA $95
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
    BNE _cmp_f_569
    LDA $73
    CMP $75
    BNE _cmp_f_569
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_570
_cmp_f_569:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_570:
    LDA $72
    ORA $73
    BNE _skip_573
    JMP _tern_f_571
_skip_573:
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_572
_tern_f_571:
    LDA $94
    STA $72
    LDA $95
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
    BNE _cmp_f_574
    LDA $73
    CMP $75
    BNE _cmp_f_574
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_575
_cmp_f_574:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_575:
    LDA $72
    ORA $73
    BNE _skip_578
    JMP _tern_f_576
_skip_578:
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_577
_tern_f_576:
    LDA #$0A
    STA $72
    LDA #$00
    STA $73
_tern_end_577:
_tern_end_572:
    LDA $72
    STA $227B
    LDA $73
    STA $227C
;#CLINE:794
    JSR _sfx_shoot
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:795
    JMP _for_end_557
_else_566:
    JMP _for_step_555
_for_end_557:
_else_551:
;#CLINE:801
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2271
    LDA $73
    STA $2272
_for_cond_579:
    LDA $2271
    STA $72
    LDA $2272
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
    BVC _noov_586
    EOR #$80
_noov_586:
    BMI _rel_t_583
    JMP _rel_f_584
_rel_t_583:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_585
_rel_f_584:
    STZ $72
    STZ $73
_rel_end_585:
    LDA $72
    ORA $73
    BNE _skip_587
    JMP _for_end_582
_skip_587:
    JMP _for_body_581
_for_step_580:
    LDA $2271
    STA $72
    LDA $2272
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $2271
    LDA $73
    STA $2272
    JMP _for_cond_579
_for_body_581:
;#CLINE:803
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$54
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
    ORA $73
    BNE _skip_590
    JMP _else_588
_skip_590:
;#CLINE:805
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$58
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA $94
    STA $72
    LDA $95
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
    BNE _cmp_f_591
    LDA $73
    CMP $75
    BNE _cmp_f_591
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_592
_cmp_f_591:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_592:
    LDA $72
    ORA $73
    BNE _skip_595
    JMP _tern_f_593
_skip_595:
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_594
_tern_f_593:
    LDA $94
    STA $72
    LDA $95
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
    BNE _cmp_f_596
    LDA $73
    CMP $75
    BNE _cmp_f_596
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_597
_cmp_f_596:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_597:
    LDA $72
    ORA $73
    BNE _skip_600
    JMP _tern_f_598
_skip_600:
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_599
_tern_f_598:
    LDA #$05
    STA $72
    LDA #$00
    STA $73
_tern_end_599:
_tern_end_594:
    PLA
    STA $71
    PLA
    STA $70
    LDA $72
    PHA
    LDA $73
    PHA
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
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
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:806
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$58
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
    BVC _noov_604
    EOR #$80
_noov_604:
    BMI _rel_t_601
    JMP _rel_f_602
_rel_t_601:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_603
_rel_f_602:
    STZ $72
    STZ $73
_rel_end_603:
    LDA $72
    ORA $73
    BNE _skip_607
    JMP _else_605
_skip_607:
;#CLINE:808
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$54
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
    JMP _endif_606
_else_605:
;#CLINE:812
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$56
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
    STA $2285
    LDA $73
    STA $2286
;#CLINE:813
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$58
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
    STA $2287
    LDA $73
    STA $2288
;#CLINE:814
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2273
    LDA $73
    STA $2274
_for_cond_608:
    LDA $2273
    STA $72
    LDA $2274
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
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_615
    EOR #$80
_noov_615:
    BMI _rel_t_612
    JMP _rel_f_613
_rel_t_612:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_614
_rel_f_613:
    STZ $72
    STZ $73
_rel_end_614:
    LDA $72
    ORA $73
    BNE _skip_616
    JMP _for_end_611
_skip_616:
    JMP _for_body_610
_for_step_609:
    LDA $2273
    STA $72
    LDA $2274
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $2273
    LDA $73
    STA $2274
    JMP _for_cond_608
_for_body_610:
;#CLINE:816
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2273
    STA $72
    LDA $2274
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
    ORA $73
    BNE _skip_619
    JMP _else_617
_skip_619:
;#CLINE:818
    LDA $2287
    STA $72
    LDA $2288
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2273
    STA $72
    LDA $2274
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
    LDA #$24
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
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
    STA $2283
    LDA $73
    STA $2284
;#CLINE:818
    LDA $2283
    STA $72
    LDA $2284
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
    BVC _noov_623
    EOR #$80
_noov_623:
    BMI _rel_t_620
    JMP _rel_f_621
_rel_t_620:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_622
_rel_f_621:
    STZ $72
    STZ $73
_rel_end_622:
    LDA $72
    ORA $73
    BNE _skip_626
    JMP _else_624
_skip_626:
;#CLINE:818
    LDA $2283
    STA $72
    LDA $2284
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $2283
    LDA $73
    STA $2284
_else_624:
;#CLINE:819
    LDA $2283
    STA $72
    LDA $2284
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$0B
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
    BVC _noov_630
    EOR #$80
_noov_630:
    BMI _rel_t_627
    JMP _rel_f_628
_rel_t_627:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_629
_rel_f_628:
    STZ $72
    STZ $73
_rel_end_629:
    LDA $72
    ORA $73
    BNE _skip_633
    JMP _else_631
_skip_633:
;#CLINE:821
    LDA $2285
    STA $72
    LDA $2286
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2273
    STA $72
    LDA $2274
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
    LDA #$18
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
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
    STA $2281
    LDA $73
    STA $2282
;#CLINE:821
    LDA $2281
    STA $72
    LDA $2282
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
    BVC _noov_637
    EOR #$80
_noov_637:
    BMI _rel_t_634
    JMP _rel_f_635
_rel_t_634:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_636
_rel_f_635:
    STZ $72
    STZ $73
_rel_end_636:
    LDA $72
    ORA $73
    BNE _skip_640
    JMP _else_638
_skip_640:
;#CLINE:821
    LDA $2281
    STA $72
    LDA $2282
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $2281
    LDA $73
    STA $2282
_else_638:
;#CLINE:822
    LDA $2281
    STA $72
    LDA $2282
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$0B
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
    BVC _noov_644
    EOR #$80
_noov_644:
    BMI _rel_t_641
    JMP _rel_f_642
_rel_t_641:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_643
_rel_f_642:
    STZ $72
    STZ $73
_rel_end_643:
    LDA $72
    ORA $73
    BNE _skip_647
    JMP _else_645
_skip_647:
;#CLINE:824
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2273
    STA $72
    LDA $2274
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
    LDA #$30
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
    ORA $73
    BNE _skip_650
    JMP _else_648
_skip_650:
;#CLINE:824
    LDA $9E
    STA $72
    LDA $9F
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $9E
    LDA $73
    STA $9F
_else_648:
;#CLINE:825
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2273
    STA $72
    LDA $2274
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
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:826
    LDA $96
    STA $72
    LDA $97
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $96
    LDA $73
    STA $97
;#CLINE:827
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $9A
    LDA $73
    STA $9B
;#CLINE:828
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$54
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:829
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2273
    STA $72
    LDA $2274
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
    LDA #$0C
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
    BNE _cmp_f_651
    LDA $73
    CMP $75
    BNE _cmp_f_651
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_652
_cmp_f_651:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_652:
    LDA $72
    ORA $73
    BNE _skip_655
    JMP _tern_f_653
_skip_655:
    LDA #$2C
    STA $72
    LDA #$01
    STA $73
    JMP _tern_end_654
_tern_f_653:
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2273
    STA $72
    LDA $2274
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
    LDA #$0C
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
    BNE _cmp_f_656
    LDA $73
    CMP $75
    BNE _cmp_f_656
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_657
_cmp_f_656:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_657:
    LDA $72
    ORA $73
    BNE _skip_660
    JMP _tern_f_658
_skip_660:
    LDA #$96
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_659
_tern_f_658:
    LDA #$64
    STA $72
    LDA #$00
    STA $73
_tern_end_659:
_tern_end_654:
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $80
    STA $72
    LDA $81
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
    STA $80
    LDA $73
    STA $81
;#CLINE:830
    LDA $80
    STA $72
    LDA $81
    STA $73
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
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_664
    EOR #$80
_noov_664:
    BMI _rel_f_662
    ORA $78
    BNE _rel_t_661
    JMP _rel_f_662
_rel_t_661:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_663
_rel_f_662:
    STZ $72
    STZ $73
_rel_end_663:
    LDA $72
    ORA $73
    BNE _skip_667
    JMP _else_665
_skip_667:
;#CLINE:830
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    STA $82
    LDA $73
    STA $83
_else_665:
;#CLINE:831
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2273
    STA $72
    LDA $2274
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
    LDA #$18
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
    STA $DC
    LDA $73
    STA $DD
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2273
    STA $72
    LDA $2274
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
    LDA #$24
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
    STA $DE
    LDA $73
    STA $DF
    JSR _spawn_explosion
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:832
    JSR _sfx_hit_enemy
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:833
    JSR _draw_hud
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:834
    JMP _for_end_611
_else_645:
_else_631:
_else_617:
    JMP _for_step_609
_for_end_611:
_endif_606:
_else_588:
    JMP _for_step_580
_for_end_582:
;#CLINE:844
    LDA $9C
    STA $72
    LDA $9D
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $9C
    LDA $73
    STA $9D
;#CLINE:845
    LDA $9C
    STA $72
    LDA $9D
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
    BVC _noov_671
    EOR #$80
_noov_671:
    BPL _rel_t_668
    JMP _rel_f_669
_rel_t_668:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_670
_rel_f_669:
    STZ $72
    STZ $73
_rel_end_670:
    LDA $72
    ORA $73
    BNE _skip_674
    JMP _else_672
_skip_674:
;#CLINE:847
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $9C
    LDA $73
    STA $9D
;#CLINE:848
    LDA $8C
    STA $72
    LDA $8D
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $8E
    STA $72
    LDA $8F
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
    STA $8E
    LDA $73
    STA $8F
;#CLINE:849
    LDA $8E
    STA $72
    LDA $8F
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$12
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
    BVC _noov_678
    EOR #$80
_noov_678:
    BPL _rel_t_675
    JMP _rel_f_676
_rel_t_675:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_677
_rel_f_676:
    STZ $72
    STZ $73
_rel_end_677:
    LDA $72
    ORA $73
    BEQ _skip_681
    JMP _or_true_679
_skip_681:
    LDA $8E
    STA $72
    LDA $8F
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$12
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
    BVC _noov_685
    EOR #$80
_noov_685:
    BMI _rel_t_682
    ORA $78
    BEQ _rel_t_682
    JMP _rel_f_683
_rel_t_682:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_684
_rel_f_683:
    STZ $72
    STZ $73
_rel_end_684:
    LDA $72
    ORA $73
    BEQ _skip_686
    JMP _or_true_679
_skip_686:
    STZ $72
    STZ $73
    JMP _or_end_680
_or_true_679:
    LDA #$01
    STA $72
    STZ $73
_or_end_680:
    LDA $72
    ORA $73
    BNE _skip_689
    JMP _else_687
_skip_689:
;#CLINE:849
    LDA $8C
    STA $72
    LDA $8D
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $8C
    LDA $73
    STA $8D
_else_687:
_else_672:
;#CLINE:852
    LDA $227D
    STA $72
    LDA $227E
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $227D
    LDA $73
    STA $227E
;#CLINE:853
    LDA $227D
    STA $72
    LDA $227E
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $94
    STA $72
    LDA $95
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
    BNE _cmp_f_690
    LDA $73
    CMP $75
    BNE _cmp_f_690
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_691
_cmp_f_690:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_691:
    LDA $72
    ORA $73
    BNE _skip_694
    JMP _tern_f_692
_skip_694:
    LDA #$16
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_693
_tern_f_692:
    LDA $94
    STA $72
    LDA $95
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
    BNE _cmp_f_695
    LDA $73
    CMP $75
    BNE _cmp_f_695
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_696
_cmp_f_695:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_696:
    LDA $72
    ORA $73
    BNE _skip_699
    JMP _tern_f_697
_skip_699:
    LDA #$20
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_698
_tern_f_697:
    LDA #$2D
    STA $72
    LDA #$00
    STA $73
_tern_end_698:
_tern_end_693:
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $84
    STA $72
    LDA $85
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
    BVC _noov_703
    EOR #$80
_noov_703:
    BMI _rel_t_700
    JMP _rel_f_701
_rel_t_700:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_702
_rel_f_701:
    STZ $72
    STZ $73
_rel_end_702:
    LDA $72
    ORA $73
    BNE _skip_706
    JMP _tern_f_704
_skip_706:
    LDA $84
    STA $72
    LDA $85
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
    JMP _tern_end_705
_tern_f_704:
    LDA #$10
    STA $72
    LDA #$00
    STA $73
_tern_end_705:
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
    BVC _noov_710
    EOR #$80
_noov_710:
    BPL _rel_t_707
    JMP _rel_f_708
_rel_t_707:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_709
_rel_f_708:
    STZ $72
    STZ $73
_rel_end_709:
    LDA $72
    ORA $73
    BNE _skip_713
    JMP _else_711
_skip_713:
;#CLINE:855
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $227D
    LDA $73
    STA $227E
;#CLINE:856
    JSR _next_rand
    LDA $76
    STA $72
    LDA $77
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
    JSR __rt_div16
    LDA $74
    STA $72
    LDA $75
    STA $73
    LDA $72
    STA $227F
    LDA $73
    STA $2280
;#CLINE:857
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $227F
    STA $72
    LDA $2280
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
    ORA $73
    BNE _skip_716
    JMP _and_false_714
_skip_716:
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $227F
    STA $72
    LDA $2280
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
    LDA #$30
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
    ORA $73
    BNE _skip_719
    JMP _not_z_717
_skip_719:
    STZ $72
    STZ $73
    JMP _not_end_718
_not_z_717:
    LDA #$01
    STA $72
    STZ $73
_not_end_718:
    LDA $72
    ORA $73
    BNE _skip_720
    JMP _and_false_714
_skip_720:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_715
_and_false_714:
    STZ $72
    STZ $73
_and_end_715:
    LDA $72
    ORA $73
    BNE _skip_723
    JMP _else_721
_skip_723:
;#CLINE:859
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $227F
    STA $72
    LDA $2280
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
    LDA #$30
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:860
    LDA $9E
    STA $72
    LDA $9F
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $9E
    LDA $73
    STA $9F
_else_721:
_else_711:
;#CLINE:864
    LDA $8A
    STA $72
    LDA $8B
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
    BVC _noov_727
    EOR #$80
_noov_727:
    BMI _rel_f_725
    ORA $78
    BNE _rel_t_724
    JMP _rel_f_725
_rel_t_724:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_726
_rel_f_725:
    STZ $72
    STZ $73
_rel_end_726:
    LDA $72
    ORA $73
    BNE _skip_730
    JMP _else_728
_skip_730:
;#CLINE:864
    LDA $8A
    STA $72
    LDA $8B
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $8A
    LDA $73
    STA $8B
_else_728:
;#CLINE:866
    LDA $9C
    STA $72
    LDA $9D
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
    BNE _cmp_f_731
    LDA $73
    CMP $75
    BNE _cmp_f_731
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_732
_cmp_f_731:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_732:
    LDA $72
    ORA $73
    BEQ _skip_735
    JMP _or_true_733
_skip_735:
    LDA $9E
    STA $72
    LDA $9F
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
    BVC _noov_739
    EOR #$80
_noov_739:
    BMI _rel_f_737
    ORA $78
    BNE _rel_t_736
    JMP _rel_f_737
_rel_t_736:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_738
_rel_f_737:
    STZ $72
    STZ $73
_rel_end_738:
    LDA $72
    ORA $73
    BEQ _skip_740
    JMP _or_true_733
_skip_740:
    STZ $72
    STZ $73
    JMP _or_end_734
_or_true_733:
    LDA #$01
    STA $72
    STZ $73
_or_end_734:
    LDA $72
    ORA $73
    BNE _skip_743
    JMP _else_741
_skip_743:
;#CLINE:868
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2271
    LDA $73
    STA $2272
_for_cond_744:
    LDA $2271
    STA $72
    LDA $2272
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
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_751
    EOR #$80
_noov_751:
    BMI _rel_t_748
    JMP _rel_f_749
_rel_t_748:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_750
_rel_f_749:
    STZ $72
    STZ $73
_rel_end_750:
    LDA $72
    ORA $73
    BNE _skip_752
    JMP _for_end_747
_skip_752:
    JMP _for_body_746
_for_step_745:
    LDA $2271
    STA $72
    LDA $2272
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $2271
    LDA $73
    STA $2272
    JMP _for_cond_744
_for_body_746:
;#CLINE:870
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    ORA $73
    BNE _skip_755
    JMP _not_z_753
_skip_755:
    STZ $72
    STZ $73
    JMP _not_end_754
_not_z_753:
    LDA #$01
    STA $72
    STZ $73
_not_end_754:
    LDA $72
    ORA $73
    BNE _skip_758
    JMP _else_756
_skip_758:
;#CLINE:870
    JMP _for_step_745
_else_756:
;#CLINE:871
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$30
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
    ORA $73
    BNE _skip_761
    JMP _not_z_759
_skip_761:
    STZ $72
    STZ $73
    JMP _not_end_760
_not_z_759:
    LDA #$01
    STA $72
    STZ $73
_not_end_760:
    LDA $72
    ORA $73
    BNE _skip_764
    JMP _else_762
_skip_764:
;#CLINE:873
    LDA $9C
    STA $72
    LDA $9D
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
    BNE _cmp_f_765
    LDA $73
    CMP $75
    BNE _cmp_f_765
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_766
_cmp_f_765:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_766:
    LDA $72
    ORA $73
    BNE _skip_769
    JMP _else_767
_skip_769:
;#CLINE:873
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$18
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
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$3C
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
    LDA $8E
    STA $72
    LDA $8F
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
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
_else_767:
    JMP _endif_763
_else_762:
;#CLINE:877
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$24
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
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
    STA $71
    PLA
    STA $70
    LDA $72
    PHA
    LDA $73
    PHA
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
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
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:878
    LDA $90
    STA $72
    LDA $91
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
    BNE _cmp_f_770
    LDA $73
    CMP $75
    BNE _cmp_f_770
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_771
_cmp_f_770:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_771:
    LDA $72
    ORA $73
    BEQ _skip_774
    JMP _or_true_772
_skip_774:
    LDA $94
    STA $72
    LDA $95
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
    BNE _cmp_f_775
    LDA $73
    CMP $75
    BNE _cmp_f_775
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_776
_cmp_f_775:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_776:
    LDA $72
    ORA $73
    BEQ _skip_777
    JMP _or_true_772
_skip_777:
    STZ $72
    STZ $73
    JMP _or_end_773
_or_true_772:
    LDA #$01
    STA $72
    STZ $73
_or_end_773:
    LDA $72
    ORA $73
    BNE _skip_780
    JMP _else_778
_skip_780:
;#CLINE:880
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$18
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
    BVC _noov_784
    EOR #$80
_noov_784:
    BMI _rel_t_781
    JMP _rel_f_782
_rel_t_781:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_783
_rel_f_782:
    STZ $72
    STZ $73
_rel_end_783:
    LDA $72
    ORA $73
    BNE _skip_787
    JMP _else_785
_skip_787:
;#CLINE:880
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$18
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDY #$00
    LDA $72
    STA ($70),Y
    JMP _endif_786
_else_785:
;#CLINE:881
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$18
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
;#CLINE:881
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$18
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDY #$00
    LDA $72
    STA ($70),Y
_else_792:
_endif_786:
_else_778:
;#CLINE:884
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$24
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
    LDA #$5E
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
    BVC _noov_798
    EOR #$80
_noov_798:
    BPL _rel_t_795
    JMP _rel_f_796
_rel_t_795:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_797
_rel_f_796:
    STZ $72
    STZ $73
_rel_end_797:
    LDA $72
    ORA $73
    BNE _skip_801
    JMP _and_false_799
_skip_801:
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$24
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
    LDA #$61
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
    BVC _noov_805
    EOR #$80
_noov_805:
    BMI _rel_t_802
    ORA $78
    BEQ _rel_t_802
    JMP _rel_f_803
_rel_t_802:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_804
_rel_f_803:
    STZ $72
    STZ $73
_rel_end_804:
    LDA $72
    ORA $73
    BNE _skip_806
    JMP _and_false_799
_skip_806:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_800
_and_false_799:
    STZ $72
    STZ $73
_and_end_800:
    LDA $72
    ORA $73
    BEQ _skip_809
    JMP _or_true_807
_skip_809:
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$24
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
    LDA #$86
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
    BVC _noov_813
    EOR #$80
_noov_813:
    BPL _rel_t_810
    JMP _rel_f_811
_rel_t_810:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_812
_rel_f_811:
    STZ $72
    STZ $73
_rel_end_812:
    LDA $72
    ORA $73
    BNE _skip_816
    JMP _and_false_814
_skip_816:
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$24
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
    LDA #$89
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
    BVC _noov_820
    EOR #$80
_noov_820:
    BMI _rel_t_817
    ORA $78
    BEQ _rel_t_817
    JMP _rel_f_818
_rel_t_817:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_819
_rel_f_818:
    STZ $72
    STZ $73
_rel_end_819:
    LDA $72
    ORA $73
    BNE _skip_821
    JMP _and_false_814
_skip_821:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_815
_and_false_814:
    STZ $72
    STZ $73
_and_end_815:
    LDA $72
    ORA $73
    BEQ _skip_822
    JMP _or_true_807
_skip_822:
    STZ $72
    STZ $73
    JMP _or_end_808
_or_true_807:
    LDA #$01
    STA $72
    STZ $73
_or_end_808:
    LDA $72
    ORA $73
    BNE _skip_825
    JMP _else_823
_skip_825:
;#CLINE:886
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2273
    LDA $73
    STA $2274
_for_cond_826:
    LDA $2273
    STA $72
    LDA $2274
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
    BVC _noov_833
    EOR #$80
_noov_833:
    BMI _rel_t_830
    JMP _rel_f_831
_rel_t_830:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_832
_rel_f_831:
    STZ $72
    STZ $73
_rel_end_832:
    LDA $72
    ORA $73
    BNE _skip_834
    JMP _for_end_829
_skip_834:
    JMP _for_body_828
_for_step_827:
    LDA $2273
    STA $72
    LDA $2274
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $2273
    LDA $73
    STA $2274
    JMP _for_cond_826
_for_body_828:
;#CLINE:888
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2273
    STA $72
    LDA $2274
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
    LDA #$5A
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
    ORA $73
    BNE _skip_837
    JMP _not_z_835
_skip_837:
    STZ $72
    STZ $73
    JMP _not_end_836
_not_z_835:
    LDA #$01
    STA $72
    STZ $73
_not_end_836:
    LDA $72
    ORA $73
    BNE _skip_840
    JMP _else_838
_skip_840:
;#CLINE:890
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2273
    STA $72
    LDA $2274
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
    LDA #$5A
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:891
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2273
    STA $72
    LDA $2274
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
    LDA #$5D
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
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$18
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:892
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2273
    STA $72
    LDA $2274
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
    LDA #$60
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
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$24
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
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:893
    JMP _for_end_829
_else_838:
    JMP _for_step_827
_for_end_829:
_else_823:
;#CLINE:899
    LDA $8A
    STA $72
    LDA $8B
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
    BNE _cmp_f_841
    LDA $73
    CMP $75
    BNE _cmp_f_841
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_842
_cmp_f_841:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_842:
    LDA $72
    ORA $73
    BNE _skip_845
    JMP _and_false_843
_skip_845:
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$24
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
    LDA #$BD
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
    BVC _noov_849
    EOR #$80
_noov_849:
    BPL _rel_t_846
    JMP _rel_f_847
_rel_t_846:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_848
_rel_f_847:
    STZ $72
    STZ $73
_rel_end_848:
    LDA $72
    ORA $73
    BNE _skip_850
    JMP _and_false_843
_skip_850:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_844
_and_false_843:
    STZ $72
    STZ $73
_and_end_844:
    LDA $72
    ORA $73
    BNE _skip_853
    JMP _and_false_851
_skip_853:
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$24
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
    LDA #$D3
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
    BVC _noov_857
    EOR #$80
_noov_857:
    BMI _rel_t_854
    ORA $78
    BEQ _rel_t_854
    JMP _rel_f_855
_rel_t_854:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_856
_rel_f_855:
    STZ $72
    STZ $73
_rel_end_856:
    LDA $72
    ORA $73
    BNE _skip_858
    JMP _and_false_851
_skip_858:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_852
_and_false_851:
    STZ $72
    STZ $73
_and_end_852:
    LDA $72
    ORA $73
    BNE _skip_861
    JMP _else_859
_skip_861:
;#CLINE:901
    LDA $88
    STA $72
    LDA $89
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$18
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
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
    STA $2281
    LDA $73
    STA $2282
;#CLINE:901
    LDA $2281
    STA $72
    LDA $2282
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
    BVC _noov_865
    EOR #$80
_noov_865:
    BMI _rel_t_862
    JMP _rel_f_863
_rel_t_862:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_864
_rel_f_863:
    STZ $72
    STZ $73
_rel_end_864:
    LDA $72
    ORA $73
    BNE _skip_868
    JMP _else_866
_skip_868:
;#CLINE:901
    LDA $2281
    STA $72
    LDA $2282
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $2281
    LDA $73
    STA $2282
_else_866:
;#CLINE:902
    LDA $2281
    STA $72
    LDA $2282
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$0B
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
    BMI _rel_t_869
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
    JMP _else_873
_skip_875:
;#CLINE:904
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:905
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$30
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:906
    LDA $9E
    STA $72
    LDA $9F
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $9E
    LDA $73
    STA $9F
;#CLINE:907
    LDA $96
    STA $72
    LDA $97
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $96
    LDA $73
    STA $97
;#CLINE:908
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $9A
    LDA $73
    STA $9B
;#CLINE:909
    LDA $86
    STA $72
    LDA $87
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $86
    LDA $73
    STA $87
;#CLINE:910
    LDA #$5A
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $8A
    LDA $73
    STA $8B
;#CLINE:911
    LDA $88
    STA $72
    LDA $89
    STA $73
    LDA $72
    STA $DC
    LDA $73
    STA $DD
    LDA #$C8
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $DE
    LDA $73
    STA $DF
    JSR _spawn_explosion
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:912
    JSR _sfx_player_crash
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:913
    JSR _draw_hud_labels
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:914
    JSR _draw_hud
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:915
    JMP _for_step_745
_else_873:
_else_859:
;#CLINE:919
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$24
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
    JMP _else_880
_skip_882:
;#CLINE:921
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$30
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:922
    LDA $9E
    STA $72
    LDA $9F
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $9E
    LDA $73
    STA $9F
;#CLINE:923
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$18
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
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$3C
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
    LDA $8E
    STA $72
    LDA $8F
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
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:924
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$24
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
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$48
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
_else_880:
_endif_763:
    JMP _for_step_745
_for_end_747:
_else_741:
;#CLINE:931
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2271
    LDA $73
    STA $2272
_for_cond_883:
    LDA $2271
    STA $72
    LDA $2272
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
    BVC _noov_890
    EOR #$80
_noov_890:
    BMI _rel_t_887
    JMP _rel_f_888
_rel_t_887:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_889
_rel_f_888:
    STZ $72
    STZ $73
_rel_end_889:
    LDA $72
    ORA $73
    BNE _skip_891
    JMP _for_end_886
_skip_891:
    JMP _for_body_885
_for_step_884:
    LDA $2271
    STA $72
    LDA $2272
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $2271
    LDA $73
    STA $2272
    JMP _for_cond_883
_for_body_885:
;#CLINE:933
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$5A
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
    ORA $73
    BNE _skip_894
    JMP _else_892
_skip_894:
;#CLINE:935
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$60
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$02
    STA $72
    LDA #$00
    STA $73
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
    STA $71
    PLA
    STA $70
    LDA $72
    PHA
    LDA $73
    PHA
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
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
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:936
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$60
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
    BVC _noov_898
    EOR #$80
_noov_898:
    BMI _rel_f_896
    ORA $78
    BNE _rel_t_895
    JMP _rel_f_896
_rel_t_895:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_897
_rel_f_896:
    STZ $72
    STZ $73
_rel_end_897:
    LDA $72
    ORA $73
    BNE _skip_901
    JMP _else_899
_skip_901:
;#CLINE:938
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$5A
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
    JMP _endif_900
_else_899:
;#CLINE:940
    LDA $8A
    STA $72
    LDA $8B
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
    BNE _cmp_f_902
    LDA $73
    CMP $75
    BNE _cmp_f_902
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_903
_cmp_f_902:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_903:
    LDA $72
    ORA $73
    BNE _skip_906
    JMP _and_false_904
_skip_906:
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$60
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
    LDA #$BF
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
    BVC _noov_910
    EOR #$80
_noov_910:
    BPL _rel_t_907
    JMP _rel_f_908
_rel_t_907:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_909
_rel_f_908:
    STZ $72
    STZ $73
_rel_end_909:
    LDA $72
    ORA $73
    BNE _skip_911
    JMP _and_false_904
_skip_911:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_905
_and_false_904:
    STZ $72
    STZ $73
_and_end_905:
    LDA $72
    ORA $73
    BNE _skip_914
    JMP _and_false_912
_skip_914:
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$60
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
    LDA #$D1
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
    BVC _noov_918
    EOR #$80
_noov_918:
    BMI _rel_t_915
    ORA $78
    BEQ _rel_t_915
    JMP _rel_f_916
_rel_t_915:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_917
_rel_f_916:
    STZ $72
    STZ $73
_rel_end_917:
    LDA $72
    ORA $73
    BNE _skip_919
    JMP _and_false_912
_skip_919:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_913
_and_false_912:
    STZ $72
    STZ $73
_and_end_913:
    LDA $72
    ORA $73
    BNE _skip_922
    JMP _else_920
_skip_922:
;#CLINE:942
    LDA $88
    STA $72
    LDA $89
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$5D
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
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
    STA $2281
    LDA $73
    STA $2282
;#CLINE:942
    LDA $2281
    STA $72
    LDA $2282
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
    BVC _noov_926
    EOR #$80
_noov_926:
    BMI _rel_t_923
    JMP _rel_f_924
_rel_t_923:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_925
_rel_f_924:
    STZ $72
    STZ $73
_rel_end_925:
    LDA $72
    ORA $73
    BNE _skip_929
    JMP _else_927
_skip_929:
;#CLINE:942
    LDA $2281
    STA $72
    LDA $2282
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $2281
    LDA $73
    STA $2282
_else_927:
;#CLINE:943
    LDA $2281
    STA $72
    LDA $2282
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
    BVC _noov_933
    EOR #$80
_noov_933:
    BMI _rel_t_930
    JMP _rel_f_931
_rel_t_930:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_932
_rel_f_931:
    STZ $72
    STZ $73
_rel_end_932:
    LDA $72
    ORA $73
    BNE _skip_936
    JMP _else_934
_skip_936:
;#CLINE:945
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$5A
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:946
    LDA $86
    STA $72
    LDA $87
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $86
    LDA $73
    STA $87
;#CLINE:947
    LDA #$5A
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $8A
    LDA $73
    STA $8B
;#CLINE:948
    LDA $88
    STA $72
    LDA $89
    STA $73
    LDA $72
    STA $DC
    LDA $73
    STA $DD
    LDA #$C8
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $DE
    LDA $73
    STA $DF
    JSR _spawn_explosion
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:949
    JSR _sfx_player_crash
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:950
    JSR _draw_hud_labels
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:951
    JSR _draw_hud
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_934:
_else_920:
_endif_900:
_else_892:
    JMP _for_step_884
_for_end_886:
;#CLINE:958
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2271
    LDA $73
    STA $2272
_for_cond_937:
    LDA $2271
    STA $72
    LDA $2272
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
    BVC _noov_944
    EOR #$80
_noov_944:
    BMI _rel_t_941
    JMP _rel_f_942
_rel_t_941:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_943
_rel_f_942:
    STZ $72
    STZ $73
_rel_end_943:
    LDA $72
    ORA $73
    BNE _skip_945
    JMP _for_end_940
_skip_945:
    JMP _for_body_939
_for_step_938:
    LDA $2271
    STA $72
    LDA $2272
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $2271
    LDA $73
    STA $2272
    JMP _for_cond_937
_for_body_939:
;#CLINE:960
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$6B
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
    BVC _noov_949
    EOR #$80
_noov_949:
    BMI _rel_f_947
    ORA $78
    BNE _rel_t_946
    JMP _rel_f_947
_rel_t_946:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_948
_rel_f_947:
    STZ $72
    STZ $73
_rel_end_948:
    LDA $72
    ORA $73
    BNE _skip_952
    JMP _else_950
_skip_952:
;#CLINE:960
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $2271
    STA $72
    LDA $2272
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
    LDA #$6B
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDY #$00
    LDA $72
    STA ($70),Y
_else_950:
    JMP _for_step_938
_for_end_940:
;#CLINE:963
    JSR _render_all_sprites
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:966
    LDA $96
    STA $72
    LDA $97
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
    BVC _noov_956
    EOR #$80
_noov_956:
    BMI _rel_t_953
    ORA $78
    BEQ _rel_t_953
    JMP _rel_f_954
_rel_t_953:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_955
_rel_f_954:
    STZ $72
    STZ $73
_rel_end_955:
    LDA $72
    ORA $73
    BNE _skip_959
    JMP _else_957
_skip_959:
;#CLINE:968
    LDA $84
    STA $72
    LDA $85
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $84
    LDA $73
    STA $85
;#CLINE:969
    JSR _sfx_wave_clear
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:970
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2271
    LDA $73
    STA $2272
_for_cond_960:
    LDA $2271
    STA $72
    LDA $2272
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$2D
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
    BVC _noov_967
    EOR #$80
_noov_967:
    BMI _rel_t_964
    JMP _rel_f_965
_rel_t_964:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_966
_rel_f_965:
    STZ $72
    STZ $73
_rel_end_966:
    LDA $72
    ORA $73
    BNE _skip_968
    JMP _for_end_963
_skip_968:
    JMP _for_body_962
_for_step_961:
    LDA $2271
    STA $72
    LDA $2272
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $2271
    LDA $73
    STA $2272
    JMP _for_cond_960
_for_body_962:
;#CLINE:972
    JSR _vsync
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:973
    JSR _update_audio
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _for_step_961
_for_end_963:
;#CLINE:975
    JSR _init_wave
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:976
    JSR _draw_hud_labels
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:977
    JSR _draw_hud
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_957:
    JMP _while_start_498
_while_end_499:
;#CLINE:982
    JSR _stop_all_sound
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:983
    JSR _hide_all_sprites
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:984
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
;#CLINE:985
    LDA #<_str_969
    STA $72
    LDA #>_str_969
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
;#CLINE:986
    LDA #<_str_970
    STA $72
    LDA #>_str_970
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
    LDA #$0E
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
;#CLINE:987
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2271
    LDA $73
    STA $2272
_for_cond_971:
    LDA $2271
    STA $72
    LDA $2272
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$28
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
    BVC _noov_978
    EOR #$80
_noov_978:
    BMI _rel_t_975
    JMP _rel_f_976
_rel_t_975:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_977
_rel_f_976:
    STZ $72
    STZ $73
_rel_end_977:
    LDA $72
    ORA $73
    BNE _skip_979
    JMP _for_end_974
_skip_979:
    JMP _for_body_973
_for_step_972:
    LDA $2271
    STA $72
    LDA $2272
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $2271
    LDA $73
    STA $2272
    JMP _for_cond_971
_for_body_973:
;#CLINE:987
    JSR _vsync
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _for_step_972
_for_end_974:
;#CLINE:988
_while_start_980:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    ORA $73
    BNE _skip_982
    JMP _while_end_981
_skip_982:
;#CLINE:990
    JSR _vsync
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:991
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
    STA $2277
    LDA $73
    STA $2278
;#CLINE:992
    LDA $2277
    STA $72
    LDA $2278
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
    LDA #$02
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
    BNE _skip_985
    JMP _else_983
_skip_985:
;#CLINE:992
    JMP _while_end_981
_else_983:
    JMP _while_start_980
_while_end_981:
    JMP _while_start_462
_while_end_463:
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
_const_gfx_star_1:
    DW $0, $0, $0, $1000, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_spr_ship_p0_2:
    DW $180, $180, $3C0, $3C0, $7E0, $7E0, $FF0, $1FF8
    DW $3FFC, $7FFE, $FFFF, $FFFF, $E7E7, $C3C3, $8181, $0
_const_spr_ship_p1_3:
    DW $0, $0, $0, $180, $180, $3C0, $3C0, $FF0
    DW $1FF8, $399C, $718E, $6186, $4002, $0, $0, $0
_const_spr_bee_a_p0_4:
    DW $1818, $C30, $7E0, $FF0, $1FF8, $7FFE, $FFFF, $FFFF
    DW $7FFE, $3FFC, $FF0, $7E0, $DB0, $1818, $300C, $0
_const_spr_bee_a_p1_5:
    DW $0, $0, $0, $660, $DB0, $3C3C, $7E7E, $6FF6
    DW $3C3C, $FF0, $660, $3C0, $0, $0, $0, $0
_const_spr_bee_b_p0_6:
    DW $1818, $C30, $7E0, $FF0, $1FF8, $3FFC, $7FFE, $FFFF
    DW $FFFF, $7FFE, $3FFC, $FF0, $DB0, $1818, $300C, $0
_const_spr_bee_b_p1_7:
    DW $0, $0, $0, $660, $DB0, $1FF8, $3C3C, $7E7E
    DW $7E7E, $3C3C, $FF0, $660, $0, $0, $0, $0
_const_spr_boss_p0_8:
    DW $C30, $1E78, $3FFC, $7FFE, $7FFE, $FFFF, $FFFF, $FFFF
    DW $FFFF, $7FFE, $3FFC, $1FF8, $FF0, $1E78, $3C3C, $0
_const_spr_boss_p1_9:
    DW $C30, $1248, $2004, $4DB2, $5FF2, $7FF6, $6FF6, $4FF2
    DW $7FFE, $3FFC, $1FF8, $FF0, $7E0, $0, $0, $0
_const_spr_laser_p0_10:
    DW $180, $3C0, $3C0, $3C0, $3C0, $3C0, $3C0, $3C0
    DW $3C0, $3C0, $3C0, $3C0, $180, $180, $0, $0
_const_spr_laser_p1_11:
    DW $180, $180, $180, $180, $180, $180, $180, $180
    DW $180, $180, $180, $180, $0, $0, $0, $0
_const_spr_ebullet_p0_12:
    DW $0, $0, $180, $7E0, $FF0, $1FF8, $1FF8, $1FF8
    DW $1FF8, $FF0, $7E0, $180, $0, $0, $0, $0
_const_spr_ebullet_p1_13:
    DW $0, $0, $0, $180, $3C0, $7E0, $7E0, $7E0
    DW $7E0, $3C0, $180, $0, $0, $0, $0, $0
_const_spr_expl_p0_14:
    DW $8001, $4242, $2424, $1818, $FF0, $3FFC, $7FFE, $FFFF
    DW $FFFF, $7FFE, $3FFC, $FF0, $1818, $2424, $4242, $8001
_const_spr_expl_p1_15:
    DW $0, $0, $420, $810, $7E0, $1FF8, $3FFC, $3FFC
    DW $3FFC, $3FFC, $1FF8, $7E0, $810, $420, $0, $0
_const_bgm_lead_16:
    DW $1AA, $0, $152, $11C, $D5, $0, $11C, $152
    DW $17B, $0, $13F, $FD, $BE, $0, $FD, $13F
    DW $1AA, $152, $11C, $D5, $BE, $0, $D5, $FD
    DW $11C, $0, $13F, $0, $152, $0, $17B, $0
_const_bgm_bass_17:
    DW $353, $353, $1AA, $353, $353, $1AA, $353, $1AA
    DW $2F6, $2F6, $17B, $2F6, $2F6, $17B, $2F6, $17B
    DW $27E, $27E, $13F, $27E, $27E, $13F, $27E, $13F
    DW $238, $238, $11C, $238, $27E, $27E, $2F6, $2F6
_str_202:
    DB $53, $43, $4F, $52, $45, $00
_str_203:
    DB $48, $49, $00
_str_204:
    DB $57, $00
_str_205:
    DB $4C, $00
_str_465:
    DB $50, $43, $45, $20, $47, $41, $4C, $41, $47, $41, $00
_str_466:
    DB $4C, $49, $54, $54, $4C, $45, $20, $42, $45, $45, $20, $53, $48, $4F, $4F, $54, $45, $52, $00
_str_467:
    DB $3D, $20, $33, $30, $30, $20, $50, $54, $53, $00
_str_468:
    DB $3D, $20, $31, $35, $30, $20, $50, $54, $53, $00
_str_469:
    DB $3D, $20, $31, $30, $30, $20, $50, $54, $53, $00
_str_470:
    DB $53, $50, $45, $45, $44, $3A, $00
_str_471:
    DB $50, $52, $45, $53, $53, $20, $49, $20, $4F, $52, $20, $53, $54, $41, $52, $54, $00
_str_472:
    DB $55, $50, $2F, $44, $4E, $3A, $53, $50, $45, $45, $44, $20, $49, $3A, $46, $49, $52, $45, $00
_str_481:
    DB $4E, $4F, $52, $4D, $41, $4C, $00
_str_487:
    DB $46, $41, $53, $54, $20, $20, $00
_str_488:
    DB $54, $55, $52, $42, $4F, $20, $00
_str_969:
    DB $47, $41, $4D, $45, $20, $4F, $56, $45, $52, $00
_str_970:
    DB $50, $52, $45, $53, $53, $20, $53, $54, $41, $52, $54, $00
