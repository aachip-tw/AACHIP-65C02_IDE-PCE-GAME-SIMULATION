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
_next_rand:
;#CLINE:146
;#CLINE:147
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    EOR $72
    STA $72
    LDA $75
    EOR $73
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    EOR $72
    STA $72
    LDA $75
    EOR $73
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $9A
    STA $72
    LDA $9B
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
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    EOR $72
    STA $72
    LDA $75
    EOR $73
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
    STA $A8
    LDA $73
    STA $A9
;#CLINE:148
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    LSR $73
    ROR $72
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
    PHA
    LDA $73
    PHA
    LDA $A8
    STA $72
    LDA $A9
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
    LDA $74
    ORA $72
    STA $72
    LDA $75
    ORA $73
    STA $73
    LDA $72
    STA $9A
    LDA $73
    STA $9B
;#CLINE:149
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
    CMP $74
    BNE _cmp_f_9
    LDA $73
    CMP $75
    BNE _cmp_f_9
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_10
_cmp_f_9:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_10:
    LDA $72
    ORA $73
    BNE _skip_13
    JMP _else_11
_skip_13:
;#CLINE:149
    LDA #$E1
    STA $72
    LDA #$AC
    STA $73
    LDA $72
    STA $9A
    LDA $73
    STA $9B
_else_11:
;#CLINE:150
    LDA $9A
    STA $72
    LDA $9B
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
    STA $76
    LDA $73
    STA $77
    RTS
    RTS

_pick_piece:
;#CLINE:155
    JSR _next_rand
    LDA $76
    STA $72
    LDA $77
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
    LDA $74
    STA $72
    LDA $75
    STA $73
    LDA $72
    STA $76
    LDA $73
    STA $77
    RTS
    RTS

_init_psg:
;#CLINE:163
;#CLINE:164
    LDA #$FF
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0801
;#CLINE:167
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:168
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:169
    LDA #$FF
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0805
;#CLINE:170
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:171
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:172
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $AA
    LDA $73
    STA $AB
_for_cond_14:
    LDA $AA
    STA $72
    LDA $AB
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
    BVC _noov_21
    EOR #$80
_noov_21:
    BMI _rel_t_18
    JMP _rel_f_19
_rel_t_18:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_20
_rel_f_19:
    STZ $72
    STZ $73
_rel_end_20:
    LDA $72
    ORA $73
    BNE _skip_22
    JMP _for_end_17
_skip_22:
    JMP _for_body_16
_for_step_15:
    LDA $AA
    STA $72
    LDA $AB
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $AA
    LDA $73
    STA $AB
    JMP _for_cond_14
_for_body_16:
;#CLINE:172
    LDA #$1A
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0806
    JMP _for_step_15
_for_end_17:
;#CLINE:173
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $AA
    LDA $73
    STA $AB
_for_cond_23:
    LDA $AA
    STA $72
    LDA $AB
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
    BVC _noov_30
    EOR #$80
_noov_30:
    BMI _rel_t_27
    JMP _rel_f_28
_rel_t_27:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_29
_rel_f_28:
    STZ $72
    STZ $73
_rel_end_29:
    LDA $72
    ORA $73
    BNE _skip_31
    JMP _for_end_26
_skip_31:
    JMP _for_body_25
_for_step_24:
    LDA $AA
    STA $72
    LDA $AB
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $AA
    LDA $73
    STA $AB
    JMP _for_cond_23
_for_body_25:
;#CLINE:173
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0806
    JMP _for_step_24
_for_end_26:
;#CLINE:176
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:177
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:178
    LDA #$FA
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0805
;#CLINE:179
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:180
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:181
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $AA
    LDA $73
    STA $AB
_for_cond_32:
    LDA $AA
    STA $72
    LDA $AB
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
    BVC _noov_39
    EOR #$80
_noov_39:
    BMI _rel_t_36
    JMP _rel_f_37
_rel_t_36:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_38
_rel_f_37:
    STZ $72
    STZ $73
_rel_end_38:
    LDA $72
    ORA $73
    BNE _skip_40
    JMP _for_end_35
_skip_40:
    JMP _for_body_34
_for_step_33:
    LDA $AA
    STA $72
    LDA $AB
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $AA
    LDA $73
    STA $AB
    JMP _for_cond_32
_for_body_34:
;#CLINE:181
    LDA #$1C
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0806
    JMP _for_step_33
_for_end_35:
;#CLINE:182
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $AA
    LDA $73
    STA $AB
_for_cond_41:
    LDA $AA
    STA $72
    LDA $AB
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
    BVC _noov_48
    EOR #$80
_noov_48:
    BMI _rel_t_45
    JMP _rel_f_46
_rel_t_45:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_47
_rel_f_46:
    STZ $72
    STZ $73
_rel_end_47:
    LDA $72
    ORA $73
    BNE _skip_49
    JMP _for_end_44
_skip_49:
    JMP _for_body_43
_for_step_42:
    LDA $AA
    STA $72
    LDA $AB
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $AA
    LDA $73
    STA $AB
    JMP _for_cond_41
_for_body_43:
;#CLINE:182
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0806
    JMP _for_step_42
_for_end_44:
;#CLINE:185
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:186
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:187
    LDA #$AF
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0805
;#CLINE:188
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:189
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:190
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $AA
    LDA $73
    STA $AB
_for_cond_50:
    LDA $AA
    STA $72
    LDA $AB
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
    BVC _noov_57
    EOR #$80
_noov_57:
    BMI _rel_t_54
    JMP _rel_f_55
_rel_t_54:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_56
_rel_f_55:
    STZ $72
    STZ $73
_rel_end_56:
    LDA $72
    ORA $73
    BNE _skip_58
    JMP _for_end_53
_skip_58:
    JMP _for_body_52
_for_step_51:
    LDA $AA
    STA $72
    LDA $AB
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $AA
    LDA $73
    STA $AB
    JMP _for_cond_50
_for_body_52:
;#CLINE:190
    LDA #$18
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0806
    JMP _for_step_51
_for_end_53:
;#CLINE:191
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $AA
    LDA $73
    STA $AB
_for_cond_59:
    LDA $AA
    STA $72
    LDA $AB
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
    BVC _noov_66
    EOR #$80
_noov_66:
    BMI _rel_t_63
    JMP _rel_f_64
_rel_t_63:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_65
_rel_f_64:
    STZ $72
    STZ $73
_rel_end_65:
    LDA $72
    ORA $73
    BNE _skip_67
    JMP _for_end_62
_skip_67:
    JMP _for_body_61
_for_step_60:
    LDA $AA
    STA $72
    LDA $AB
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $AA
    LDA $73
    STA $AB
    JMP _for_cond_59
_for_body_61:
;#CLINE:191
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0806
    JMP _for_step_60
_for_end_62:
;#CLINE:193
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $9C
    LDA $73
    STA $9D
;#CLINE:194
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A0
    LDA $73
    STA $A1
;#CLINE:195
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A2
    LDA $73
    STA $A3
;#CLINE:196
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A4
    LDA $73
    STA $A5
;#CLINE:197
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A6
    LDA $73
    STA $A7
;#CLINE:198
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $206C
    RTS

_silence_bgm:
;#CLINE:203
    LDA #$01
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
;#CLINE:205
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:206
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
    RTS

_update_bgm:
;#CLINE:211
;#CLINE:213
    LDA $98
    STA $72
    LDA $99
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
    BNE _cmp_f_68
    LDA $73
    CMP $75
    BNE _cmp_f_68
    LDA #$00
    STA $72
    STZ $73
    JMP _cmp_end_69
_cmp_f_68:
    LDA #$01
    STA $72
    STZ $73
_cmp_end_69:
    LDA $72
    ORA $73
    BNE _skip_72
    JMP _else_70
_skip_72:
;#CLINE:214
    JSR _silence_bgm
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:215
    RTS
_else_70:
;#CLINE:218
    LDA $A4
    STA $72
    LDA $A5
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
    BVC _noov_76
    EOR #$80
_noov_76:
    BMI _rel_t_73
    ORA $78
    BEQ _rel_t_73
    JMP _rel_f_74
_rel_t_73:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_75
_rel_f_74:
    STZ $72
    STZ $73
_rel_end_75:
    LDA $72
    ORA $73
    BNE _skip_79
    JMP _else_77
_skip_79:
;#CLINE:219
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $A2
    STA $72
    LDA $A3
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
    LDA #<(_const_bgm_mel_7+0)
    ADC $7A
    STA $70
    LDA #>(_const_bgm_mel_7+0)
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
    LDA $72
    STA $AC
    LDA $73
    STA $AD
;#CLINE:220
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $A2
    STA $72
    LDA $A3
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
    LDA #<(_const_bgm_bass_8+0)
    ADC $7A
    STA $70
    LDA #>(_const_bgm_bass_8+0)
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
    LDA $72
    STA $AE
    LDA $73
    STA $AF
;#CLINE:221
    LDA $AC
    STA $72
    LDA $AD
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
    STA $B0
    LDA $73
    STA $B1
;#CLINE:222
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
    STA $B2
    LDA $73
    STA $B3
;#CLINE:223
    LDA $AC
    STA $72
    LDA $AD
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
    STA $B4
    LDA $73
    STA $B5
;#CLINE:224
    LDA $B4
    STA $72
    LDA $B5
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
    STA $A4
    LDA $73
    STA $A5
;#CLINE:225
    LDA #$18
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A6
    LDA $73
    STA $A7
;#CLINE:228
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:229
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $B0
    STA $72
    LDA $B1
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
    LDA #<(_const_bgm_periods_6+0)
    ADC $7A
    STA $70
    LDA #>(_const_bgm_periods_6+0)
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $B6
    LDA $73
    STA $B7
;#CLINE:230
    LDA $B6
    STA $72
    LDA $B7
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
    BVC _noov_83
    EOR #$80
_noov_83:
    BMI _rel_f_81
    ORA $78
    BNE _rel_t_80
    JMP _rel_f_81
_rel_t_80:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_82
_rel_f_81:
    STZ $72
    STZ $73
_rel_end_82:
    LDA $72
    ORA $73
    BNE _skip_86
    JMP _else_84
_skip_86:
;#CLINE:231
    LDA $B6
    STA $72
    LDA $B7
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
;#CLINE:232
    LDA $B6
    STA $72
    LDA $B7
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
;#CLINE:233
    LDA #$FA
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0805
;#CLINE:234
    LDA #$98
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
    JMP _endif_85
_else_84:
;#CLINE:236
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
_endif_85:
;#CLINE:240
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:241
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $B2
    STA $72
    LDA $B3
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
    LDA #<(_const_bgm_periods_6+0)
    ADC $7A
    STA $70
    LDA #>(_const_bgm_periods_6+0)
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $B6
    LDA $73
    STA $B7
;#CLINE:242
    LDA $B6
    STA $72
    LDA $B7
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
    BVC _noov_90
    EOR #$80
_noov_90:
    BMI _rel_f_88
    ORA $78
    BNE _rel_t_87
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
    BNE _skip_93
    JMP _else_91
_skip_93:
;#CLINE:243
    LDA $B6
    STA $72
    LDA $B7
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
;#CLINE:244
    LDA $B6
    STA $72
    LDA $B7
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
;#CLINE:245
    LDA #$AF
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0805
;#CLINE:246
    LDA #$94
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
    JMP _endif_92
_else_91:
;#CLINE:248
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
_endif_92:
;#CLINE:251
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
;#CLINE:252
    LDA $A2
    STA $72
    LDA $A3
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$25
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
    BPL _rel_t_94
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
    BNE _skip_100
    JMP _else_98
_skip_100:
;#CLINE:252
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A2
    LDA $73
    STA $A3
_else_98:
    JMP _endif_78
_else_77:
;#CLINE:254
    LDA $A4
    STA $72
    LDA $A5
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $A4
    LDA $73
    STA $A5
;#CLINE:256
    LDA $A4
    STA $72
    LDA $A5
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
    BNE _cmp_f_101
    LDA $73
    CMP $75
    BNE _cmp_f_101
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_102
_cmp_f_101:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_102:
    LDA $72
    ORA $73
    BNE _skip_105
    JMP _and_false_103
_skip_105:
    LDA $A6
    STA $72
    LDA $A7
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
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_109
    EOR #$80
_noov_109:
    BMI _rel_f_107
    ORA $78
    BNE _rel_t_106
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
    JMP _and_false_103
_skip_110:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_104
_and_false_103:
    STZ $72
    STZ $73
_and_end_104:
    LDA $72
    ORA $73
    BNE _skip_113
    JMP _else_111
_skip_113:
;#CLINE:257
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
;#CLINE:258
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:259
    LDA #$80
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
    LDA $74
    ORA $72
    STA $72
    LDA $75
    ORA $73
    STA $73
    LDA $72
    STA $B8
    LDA $73
    STA $B9
;#CLINE:260
    LDA $B8
    STA $72
    LDA $B9
    STA $73
    LDA $72
    STA $0804
_else_111:
;#CLINE:262
    LDA $A4
    STA $72
    LDA $A5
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
    BNE _cmp_f_114
    LDA $73
    CMP $75
    BNE _cmp_f_114
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_115
_cmp_f_114:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_115:
    LDA $72
    ORA $73
    BNE _skip_118
    JMP _else_116
_skip_118:
;#CLINE:263
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:264
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
_else_116:
_endif_78:
    RTS

_play_sfx:
;#CLINE:271
    LDA $BA
    STA $72
    LDA $BB
    STA $73
    LDA $72
    STA $9E
    LDA $73
    STA $9F
;#CLINE:272
    LDA $BC
    STA $72
    LDA $BD
    STA $73
    LDA $72
    STA $A0
    LDA $73
    STA $A1
    RTS

_update_sfx:
;#CLINE:277
    LDA $A0
    STA $72
    LDA $A1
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
    BVC _noov_122
    EOR #$80
_noov_122:
    BMI _rel_f_120
    ORA $78
    BNE _rel_t_119
    JMP _rel_f_120
_rel_t_119:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_121
_rel_f_120:
    STZ $72
    STZ $73
_rel_end_121:
    LDA $72
    ORA $73
    BNE _skip_125
    JMP _else_123
_skip_125:
;#CLINE:278
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:279
    LDA $9E
    STA $72
    LDA $9F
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
;#CLINE:280
    LDA $9E
    STA $72
    LDA $9F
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
;#CLINE:281
    LDA #$FF
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0805
;#CLINE:282
    LDA #$98
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
;#CLINE:283
    LDA $A0
    STA $72
    LDA $A1
    STA $73
    LDA $72
    STA $9C
    LDA $73
    STA $9D
;#CLINE:284
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $A0
    LDA $73
    STA $A1
    JMP _endif_124
_else_123:
;#CLINE:285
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
    BVC _noov_129
    EOR #$80
_noov_129:
    BMI _rel_f_127
    ORA $78
    BNE _rel_t_126
    JMP _rel_f_127
_rel_t_126:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_128
_rel_f_127:
    STZ $72
    STZ $73
_rel_end_128:
    LDA $72
    ORA $73
    BNE _skip_132
    JMP _else_130
_skip_132:
;#CLINE:286
    LDA $9C
    STA $72
    LDA $9D
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $9C
    LDA $73
    STA $9D
;#CLINE:287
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
    BNE _cmp_f_133
    LDA $73
    CMP $75
    BNE _cmp_f_133
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_134
_cmp_f_133:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_134:
    LDA $72
    ORA $73
    BNE _skip_137
    JMP _else_135
_skip_137:
;#CLINE:288
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0800
;#CLINE:289
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $0804
_else_135:
_else_130:
_endif_124:
    RTS

_set_piece_pal:
;#CLINE:299
;#CLINE:300
;#CLINE:301
;#CLINE:303
    LDA $BE
    STA $72
    LDA $BF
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
    STA $C6
    LDA $73
    STA $C7
;#CLINE:304
    LDA $C0
    STA $72
    LDA $C1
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
    BVC _noov_141
    EOR #$80
_noov_141:
    BMI _rel_f_139
    ORA $78
    BNE _rel_t_138
    JMP _rel_f_139
_rel_t_138:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_140
_rel_f_139:
    STZ $72
    STZ $73
_rel_end_140:
    LDA $72
    ORA $73
    BNE _skip_144
    JMP _tern_f_142
_skip_144:
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_143
_tern_f_142:
    LDA $C0
    STA $72
    LDA $C1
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
_tern_end_143:
    LDA $72
    STA $C8
    LDA $73
    STA $C9
;#CLINE:305
    LDA $C2
    STA $72
    LDA $C3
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
    BVC _noov_148
    EOR #$80
_noov_148:
    BMI _rel_f_146
    ORA $78
    BNE _rel_t_145
    JMP _rel_f_146
_rel_t_145:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_147
_rel_f_146:
    STZ $72
    STZ $73
_rel_end_147:
    LDA $72
    ORA $73
    BNE _skip_151
    JMP _tern_f_149
_skip_151:
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_150
_tern_f_149:
    LDA $C2
    STA $72
    LDA $C3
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
_tern_end_150:
    LDA $72
    STA $CA
    LDA $73
    STA $CB
;#CLINE:306
    LDA $C4
    STA $72
    LDA $C5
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
    BVC _noov_155
    EOR #$80
_noov_155:
    BMI _rel_f_153
    ORA $78
    BNE _rel_t_152
    JMP _rel_f_153
_rel_t_152:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_154
_rel_f_153:
    STZ $72
    STZ $73
_rel_end_154:
    LDA $72
    ORA $73
    BNE _skip_158
    JMP _tern_f_156
_skip_158:
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_157
_tern_f_156:
    LDA $C4
    STA $72
    LDA $C5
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
_tern_end_157:
    LDA $72
    STA $CC
    LDA $73
    STA $CD
;#CLINE:308
    LDA $C0
    STA $72
    LDA $C1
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
    BVC _noov_162
    EOR #$80
_noov_162:
    BPL _rel_t_159
    JMP _rel_f_160
_rel_t_159:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_161
_rel_f_160:
    STZ $72
    STZ $73
_rel_end_161:
    LDA $72
    ORA $73
    BNE _skip_165
    JMP _tern_f_163
_skip_165:
    LDA $C0
    STA $72
    LDA $C1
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
    STA $72
    LDA $73
    SBC $75
    STA $73
    JMP _tern_end_164
_tern_f_163:
    LDA #$00
    STA $72
    LDA #$00
    STA $73
_tern_end_164:
    LDA $72
    STA $CE
    LDA $73
    STA $CF
;#CLINE:309
    LDA $C2
    STA $72
    LDA $C3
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
    BVC _noov_169
    EOR #$80
_noov_169:
    BPL _rel_t_166
    JMP _rel_f_167
_rel_t_166:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_168
_rel_f_167:
    STZ $72
    STZ $73
_rel_end_168:
    LDA $72
    ORA $73
    BNE _skip_172
    JMP _tern_f_170
_skip_172:
    LDA $C2
    STA $72
    LDA $C3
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
    STA $72
    LDA $73
    SBC $75
    STA $73
    JMP _tern_end_171
_tern_f_170:
    LDA #$00
    STA $72
    LDA #$00
    STA $73
_tern_end_171:
    LDA $72
    STA $D0
    LDA $73
    STA $D1
;#CLINE:310
    LDA $C4
    STA $72
    LDA $C5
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
    BVC _noov_176
    EOR #$80
_noov_176:
    BPL _rel_t_173
    JMP _rel_f_174
_rel_t_173:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_175
_rel_f_174:
    STZ $72
    STZ $73
_rel_end_175:
    LDA $72
    ORA $73
    BNE _skip_179
    JMP _tern_f_177
_skip_179:
    LDA $C4
    STA $72
    LDA $C5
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
    STA $72
    LDA $73
    SBC $75
    STA $73
    JMP _tern_end_178
_tern_f_177:
    LDA #$00
    STA $72
    LDA #$00
    STA $73
_tern_end_178:
    LDA $72
    STA $D2
    LDA $73
    STA $D3
;#CLINE:312
    LDA $C6
    STA $72
    LDA $C7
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
;#CLINE:313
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
    STA $60
    LDA $73
    STA $61
    LDA $C8
    STA $72
    LDA $C9
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA $CA
    STA $72
    LDA $CB
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    LDA $CC
    STA $72
    LDA $CD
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
;#CLINE:314
    LDA $C6
    STA $72
    LDA $C7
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
    STA $60
    LDA $73
    STA $61
    LDA $C0
    STA $72
    LDA $C1
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA $C2
    STA $72
    LDA $C3
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    LDA $C4
    STA $72
    LDA $C5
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
;#CLINE:315
    LDA $C6
    STA $72
    LDA $C7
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
    STA $60
    LDA $73
    STA $61
    LDA $CE
    STA $72
    LDA $CF
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA $D0
    STA $72
    LDA $D1
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    LDA $D2
    STA $72
    LDA $D3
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
    RTS

_init_graphics:
;#CLINE:320
    JSR _disp_off
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:323
    JSR _load_default_font
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:324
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
;#CLINE:325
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
;#CLINE:326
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
;#CLINE:327
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$04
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
    LDA #$05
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
;#CLINE:330
    LDA #$00
    STA $72
    LDA #$10
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_tile_block_1
    STA $72
    LDA #>_const_tile_block_1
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
;#CLINE:331
    LDA #$10
    STA $72
    LDA #$10
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_tile_border_2
    STA $72
    LDA #>_const_tile_border_2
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
;#CLINE:332
    LDA #$20
    STA $72
    LDA #$10
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #<_const_tile_empty_3
    STA $72
    LDA #>_const_tile_empty_3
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
;#CLINE:335
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BE
    LDA $73
    STA $BF
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C0
    LDA $73
    STA $C1
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C2
    LDA $73
    STA $C3
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C4
    LDA $73
    STA $C5
    JSR _set_piece_pal
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:336
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BE
    LDA $73
    STA $BF
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C0
    LDA $73
    STA $C1
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C2
    LDA $73
    STA $C3
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C4
    LDA $73
    STA $C5
    JSR _set_piece_pal
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:337
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BE
    LDA $73
    STA $BF
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C0
    LDA $73
    STA $C1
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C2
    LDA $73
    STA $C3
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C4
    LDA $73
    STA $C5
    JSR _set_piece_pal
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:338
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BE
    LDA $73
    STA $BF
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C0
    LDA $73
    STA $C1
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C2
    LDA $73
    STA $C3
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C4
    LDA $73
    STA $C5
    JSR _set_piece_pal
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:339
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BE
    LDA $73
    STA $BF
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C0
    LDA $73
    STA $C1
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C2
    LDA $73
    STA $C3
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C4
    LDA $73
    STA $C5
    JSR _set_piece_pal
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:340
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BE
    LDA $73
    STA $BF
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C0
    LDA $73
    STA $C1
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C2
    LDA $73
    STA $C3
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C4
    LDA $73
    STA $C5
    JSR _set_piece_pal
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:341
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BE
    LDA $73
    STA $BF
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C0
    LDA $73
    STA $C1
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C2
    LDA $73
    STA $C3
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $C4
    LDA $73
    STA $C5
    JSR _set_piece_pal
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:344
    LDA #$08
    STA $72
    LDA #$00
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
;#CLINE:345
    LDA #$08
    STA $72
    LDA #$00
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
    LDA #$02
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
;#CLINE:346
    LDA #$08
    STA $72
    LDA #$00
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
    LDA #$04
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
    LDA #$05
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
;#CLINE:347
    LDA #$08
    STA $72
    LDA #$00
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
    LDA #$02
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
;#CLINE:349
    JSR _disp_on
    LDA $76
    STA $72
    LDA $77
    STA $73
    RTS

_draw_bat_tile:
;#CLINE:355
;#CLINE:356
;#CLINE:357
    LDA $DA
    STA $72
    LDA $DB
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
    LDA #$0F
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
    STA $DC
    LDA $73
    STA $DD
;#CLINE:358
    LDA $D6
    STA $72
    LDA $D7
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
    LDA $D4
    STA $72
    LDA $D5
    STA $73
    PLA
    STA $75
    PLA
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
    STA $DE
    LDA $73
    STA $DF
;#CLINE:359
    LDA $DE
    STA $72
    LDA $DF
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$DC
    STA $72
    LDA #$20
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
    JSR _load_vram
    LDA $76
    STA $72
    LDA $77
    STA $73
    RTS

_check_collision:
;#CLINE:367
;#CLINE:368
;#CLINE:370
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
    ASL $72
    ROL $73
    ASL $72
    ROL $73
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
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $E2
    STA $72
    LDA $E3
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
    LDA #<(_const_shapes_4+0)
    ADC $7A
    STA $70
    LDA #>(_const_shapes_4+0)
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $E8
    LDA $73
    STA $E9
;#CLINE:371
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $EA
    LDA $73
    STA $EB
_for_cond_180:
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
    BVC _noov_187
    EOR #$80
_noov_187:
    BMI _rel_t_184
    JMP _rel_f_185
_rel_t_184:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_186
_rel_f_185:
    STZ $72
    STZ $73
_rel_end_186:
    LDA $72
    ORA $73
    BNE _skip_188
    JMP _for_end_183
_skip_188:
    JMP _for_body_182
_for_step_181:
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
    JMP _for_cond_180
_for_body_182:
;#CLINE:372
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $EC
    LDA $73
    STA $ED
_for_cond_189:
    LDA $EC
    STA $72
    LDA $ED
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
    BVC _noov_196
    EOR #$80
_noov_196:
    BMI _rel_t_193
    JMP _rel_f_194
_rel_t_193:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_195
_rel_f_194:
    STZ $72
    STZ $73
_rel_end_195:
    LDA $72
    ORA $73
    BNE _skip_197
    JMP _for_end_192
_skip_197:
    JMP _for_body_191
_for_step_190:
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
    JMP _for_cond_189
_for_body_191:
;#CLINE:373
    LDA $E8
    STA $72
    LDA $E9
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$80
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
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
    JSR __rt_mul16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $EC
    STA $72
    LDA $ED
    STA $73
    PLA
    STA $75
    PLA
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
    LDX $72
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    STA $72
    LDA $75
    STA $73
_sh_loop_198:
    CPX #$00
    BEQ _sh_done_199
    LSR $73
    ROR $72
    DEX
    BRA _sh_loop_198
_sh_done_199:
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
    BNE _skip_202
    JMP _else_200
_skip_202:
;#CLINE:374
    LDA $E4
    STA $72
    LDA $E5
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $EC
    STA $72
    LDA $ED
    STA $73
    PLA
    STA $75
    PLA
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
;#CLINE:375
    LDA $E6
    STA $72
    LDA $E7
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
    STA $22C8
    LDA $73
    STA $22C9
;#CLINE:376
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
    BVC _noov_206
    EOR #$80
_noov_206:
    BMI _rel_t_203
    JMP _rel_f_204
_rel_t_203:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_205
_rel_f_204:
    STZ $72
    STZ $73
_rel_end_205:
    LDA $72
    ORA $73
    BEQ _skip_209
    JMP _or_true_207
_skip_209:
    LDA $EE
    STA $72
    LDA $EF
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
    BEQ _skip_214
    JMP _or_true_207
_skip_214:
    STZ $72
    STZ $73
    JMP _or_end_208
_or_true_207:
    LDA #$01
    STA $72
    STZ $73
_or_end_208:
    LDA $72
    ORA $73
    BEQ _skip_217
    JMP _or_true_215
_skip_217:
    LDA $22C8
    STA $72
    LDA $22C9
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
    BVC _noov_221
    EOR #$80
_noov_221:
    BPL _rel_t_218
    JMP _rel_f_219
_rel_t_218:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_220
_rel_f_219:
    STZ $72
    STZ $73
_rel_end_220:
    LDA $72
    ORA $73
    BEQ _skip_222
    JMP _or_true_215
_skip_222:
    STZ $72
    STZ $73
    JMP _or_end_216
_or_true_215:
    LDA #$01
    STA $72
    STZ $73
_or_end_216:
    LDA $72
    ORA $73
    BNE _skip_225
    JMP _else_223
_skip_225:
;#CLINE:377
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $76
    LDA $73
    STA $77
    RTS
_else_223:
;#CLINE:379
    LDA $22C8
    STA $72
    LDA $22C9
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
    BVC _noov_229
    EOR #$80
_noov_229:
    BPL _rel_t_226
    JMP _rel_f_227
_rel_t_226:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_228
_rel_f_227:
    STZ $72
    STZ $73
_rel_end_228:
    LDA $72
    ORA $73
    BNE _skip_232
    JMP _and_false_230
_skip_232:
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $22C8
    STA $72
    LDA $22C9
    STA $73
    LDA #$0A
    STA $74
    LDA #$00
    STA $75
    JSR __rt_mul16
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
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $EE
    STA $72
    LDA $EF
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
    BNE _cmp_f_233
    LDA $73
    CMP $75
    BNE _cmp_f_233
    LDA #$00
    STA $72
    STZ $73
    JMP _cmp_end_234
_cmp_f_233:
    LDA #$01
    STA $72
    STZ $73
_cmp_end_234:
    LDA $72
    ORA $73
    BNE _skip_235
    JMP _and_false_230
_skip_235:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_231
_and_false_230:
    STZ $72
    STZ $73
_and_end_231:
    LDA $72
    ORA $73
    BNE _skip_238
    JMP _else_236
_skip_238:
;#CLINE:380
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $76
    LDA $73
    STA $77
    RTS
_else_236:
_else_200:
    JMP _for_step_190
_for_end_192:
    JMP _for_step_181
_for_end_183:
;#CLINE:385
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $76
    LDA $73
    STA $77
    RTS
    RTS

_lock_piece:
;#CLINE:390
;#CLINE:391
;#CLINE:393
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $80
    STA $72
    LDA $81
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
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
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $82
    STA $72
    LDA $83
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
    LDA #<(_const_shapes_4+0)
    ADC $7A
    STA $70
    LDA #>(_const_shapes_4+0)
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $22CA
    LDA $73
    STA $22CB
;#CLINE:394
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $22CC
    LDA $73
    STA $22CD
_for_cond_239:
    LDA $22CC
    STA $72
    LDA $22CD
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
    BVC _noov_246
    EOR #$80
_noov_246:
    BMI _rel_t_243
    JMP _rel_f_244
_rel_t_243:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_245
_rel_f_244:
    STZ $72
    STZ $73
_rel_end_245:
    LDA $72
    ORA $73
    BNE _skip_247
    JMP _for_end_242
_skip_247:
    JMP _for_body_241
_for_step_240:
    LDA $22CC
    STA $72
    LDA $22CD
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $22CC
    LDA $73
    STA $22CD
    JMP _for_cond_239
_for_body_241:
;#CLINE:395
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $22CE
    LDA $73
    STA $22CF
_for_cond_248:
    LDA $22CE
    STA $72
    LDA $22CF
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
    LDA $22CE
    STA $72
    LDA $22CF
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $22CE
    LDA $73
    STA $22CF
    JMP _for_cond_248
_for_body_250:
;#CLINE:396
    LDA $22CA
    STA $72
    LDA $22CB
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$80
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22CC
    STA $72
    LDA $22CD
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
    JSR __rt_mul16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22CE
    STA $72
    LDA $22CF
    STA $73
    PLA
    STA $75
    PLA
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
    LDX $72
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    STA $72
    LDA $75
    STA $73
_sh_loop_257:
    CPX #$00
    BEQ _sh_done_258
    LSR $73
    ROR $72
    DEX
    BRA _sh_loop_257
_sh_done_258:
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
    BNE _skip_261
    JMP _else_259
_skip_261:
;#CLINE:397
    LDA $84
    STA $72
    LDA $85
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22CE
    STA $72
    LDA $22CF
    STA $73
    PLA
    STA $75
    PLA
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
    STA $22D0
    LDA $73
    STA $22D1
;#CLINE:398
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22CC
    STA $72
    LDA $22CD
    STA $73
    PLA
    STA $75
    PLA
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
    STA $22D2
    LDA $73
    STA $22D3
;#CLINE:399
    LDA $22D2
    STA $72
    LDA $22D3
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
    BVC _noov_265
    EOR #$80
_noov_265:
    BPL _rel_t_262
    JMP _rel_f_263
_rel_t_262:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_264
_rel_f_263:
    STZ $72
    STZ $73
_rel_end_264:
    LDA $72
    ORA $73
    BNE _skip_268
    JMP _and_false_266
_skip_268:
    LDA $22D2
    STA $72
    LDA $22D3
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
    BVC _noov_272
    EOR #$80
_noov_272:
    BMI _rel_t_269
    JMP _rel_f_270
_rel_t_269:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_271
_rel_f_270:
    STZ $72
    STZ $73
_rel_end_271:
    LDA $72
    ORA $73
    BNE _skip_273
    JMP _and_false_266
_skip_273:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_267
_and_false_266:
    STZ $72
    STZ $73
_and_end_267:
    LDA $72
    ORA $73
    BNE _skip_276
    JMP _and_false_274
_skip_276:
    LDA $22D0
    STA $72
    LDA $22D1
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
    BVC _noov_280
    EOR #$80
_noov_280:
    BPL _rel_t_277
    JMP _rel_f_278
_rel_t_277:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_279
_rel_f_278:
    STZ $72
    STZ $73
_rel_end_279:
    LDA $72
    ORA $73
    BNE _skip_281
    JMP _and_false_274
_skip_281:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_275
_and_false_274:
    STZ $72
    STZ $73
_and_end_275:
    LDA $72
    ORA $73
    BNE _skip_284
    JMP _and_false_282
_skip_284:
    LDA $22D0
    STA $72
    LDA $22D1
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
    STA $78
    LDA $73
    SBC $75
    BVC _noov_288
    EOR #$80
_noov_288:
    BMI _rel_t_285
    JMP _rel_f_286
_rel_t_285:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_287
_rel_f_286:
    STZ $72
    STZ $73
_rel_end_287:
    LDA $72
    ORA $73
    BNE _skip_289
    JMP _and_false_282
_skip_289:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_283
_and_false_282:
    STZ $72
    STZ $73
_and_end_283:
    LDA $72
    ORA $73
    BNE _skip_292
    JMP _else_290
_skip_292:
;#CLINE:400
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $22D2
    STA $72
    LDA $22D3
    STA $73
    LDA #$0A
    STA $74
    LDA #$00
    STA $75
    JSR __rt_mul16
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
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $22D0
    STA $72
    LDA $22D1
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
_else_290:
_else_259:
    JMP _for_step_249
_for_end_251:
    JMP _for_step_240
_for_end_242:
    RTS

_clear_lines:
;#CLINE:409
;#CLINE:410
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $22DC
    LDA $73
    STA $22DD
;#CLINE:412
    LDA #$14
    STA $72
    LDA #$00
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
    LDA $72
    STA $22D4
    LDA $73
    STA $22D5
_for_cond_293:
    LDA $22D4
    STA $72
    LDA $22D5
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
    BVC _noov_300
    EOR #$80
_noov_300:
    BPL _rel_t_297
    JMP _rel_f_298
_rel_t_297:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_299
_rel_f_298:
    STZ $72
    STZ $73
_rel_end_299:
    LDA $72
    ORA $73
    BNE _skip_301
    JMP _for_end_296
_skip_301:
    JMP _for_body_295
_for_step_294:
    LDA $22D4
    STA $72
    LDA $22D5
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $22D4
    LDA $73
    STA $22D5
    JMP _for_cond_293
_for_body_295:
;#CLINE:413
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $22DA
    LDA $73
    STA $22DB
;#CLINE:414
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $22D6
    LDA $73
    STA $22D7
_for_cond_302:
    LDA $22D6
    STA $72
    LDA $22D7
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
    STA $78
    LDA $73
    SBC $75
    BVC _noov_309
    EOR #$80
_noov_309:
    BMI _rel_t_306
    JMP _rel_f_307
_rel_t_306:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_308
_rel_f_307:
    STZ $72
    STZ $73
_rel_end_308:
    LDA $72
    ORA $73
    BNE _skip_310
    JMP _for_end_305
_skip_310:
    JMP _for_body_304
_for_step_303:
    LDA $22D6
    STA $72
    LDA $22D7
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $22D6
    LDA $73
    STA $22D7
    JMP _for_cond_302
_for_body_304:
;#CLINE:415
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $22D4
    STA $72
    LDA $22D5
    STA $73
    LDA #$0A
    STA $74
    LDA #$00
    STA $75
    JSR __rt_mul16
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
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $22D6
    STA $72
    LDA $22D7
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
    BNE _cmp_f_311
    LDA $73
    CMP $75
    BNE _cmp_f_311
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_312
_cmp_f_311:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_312:
    LDA $72
    ORA $73
    BNE _skip_315
    JMP _else_313
_skip_315:
;#CLINE:416
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $22DA
    LDA $73
    STA $22DB
;#CLINE:417
    JMP _for_end_305
_else_313:
    JMP _for_step_303
_for_end_305:
;#CLINE:420
    LDA $22DA
    STA $72
    LDA $22DB
    STA $73
    LDA $72
    ORA $73
    BNE _skip_318
    JMP _else_316
_skip_318:
;#CLINE:421
    LDA $22DC
    STA $72
    LDA $22DD
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $22DC
    LDA $73
    STA $22DD
;#CLINE:422
    LDA $22D4
    STA $72
    LDA $22D5
    STA $73
    LDA $72
    STA $22D8
    LDA $73
    STA $22D9
_for_cond_319:
    LDA $22D8
    STA $72
    LDA $22D9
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
    BVC _noov_326
    EOR #$80
_noov_326:
    BMI _rel_f_324
    ORA $78
    BNE _rel_t_323
    JMP _rel_f_324
_rel_t_323:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_325
_rel_f_324:
    STZ $72
    STZ $73
_rel_end_325:
    LDA $72
    ORA $73
    BNE _skip_327
    JMP _for_end_322
_skip_327:
    JMP _for_body_321
_for_step_320:
    LDA $22D8
    STA $72
    LDA $22D9
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $22D8
    LDA $73
    STA $22D9
    JMP _for_cond_319
_for_body_321:
;#CLINE:423
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $22D6
    LDA $73
    STA $22D7
_for_cond_328:
    LDA $22D6
    STA $72
    LDA $22D7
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
    STA $78
    LDA $73
    SBC $75
    BVC _noov_335
    EOR #$80
_noov_335:
    BMI _rel_t_332
    JMP _rel_f_333
_rel_t_332:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_334
_rel_f_333:
    STZ $72
    STZ $73
_rel_end_334:
    LDA $72
    ORA $73
    BNE _skip_336
    JMP _for_end_331
_skip_336:
    JMP _for_body_330
_for_step_329:
    LDA $22D6
    STA $72
    LDA $22D7
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $22D6
    LDA $73
    STA $22D7
    JMP _for_cond_328
_for_body_330:
;#CLINE:424
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $22D8
    STA $72
    LDA $22D9
    STA $73
    LDA #$0A
    STA $74
    LDA #$00
    STA $75
    JSR __rt_mul16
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
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $22D6
    STA $72
    LDA $22D7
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
    LDA $22D8
    STA $72
    LDA $22D9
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
    LDA #$0A
    STA $74
    LDA #$00
    STA $75
    JSR __rt_mul16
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
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $22D6
    STA $72
    LDA $22D7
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
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
    JMP _for_step_329
_for_end_331:
    JMP _for_step_320
_for_end_322:
;#CLINE:427
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $22D6
    LDA $73
    STA $22D7
_for_cond_337:
    LDA $22D6
    STA $72
    LDA $22D7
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
    STA $78
    LDA $73
    SBC $75
    BVC _noov_344
    EOR #$80
_noov_344:
    BMI _rel_t_341
    JMP _rel_f_342
_rel_t_341:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_343
_rel_f_342:
    STZ $72
    STZ $73
_rel_end_343:
    LDA $72
    ORA $73
    BNE _skip_345
    JMP _for_end_340
_skip_345:
    JMP _for_body_339
_for_step_338:
    LDA $22D6
    STA $72
    LDA $22D7
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $22D6
    LDA $73
    STA $22D7
    JMP _for_cond_337
_for_body_339:
;#CLINE:428
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $22D6
    STA $72
    LDA $22D7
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
    JMP _for_step_338
_for_end_340:
;#CLINE:430
    LDA $22D4
    STA $72
    LDA $22D5
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $22D4
    LDA $73
    STA $22D5
_else_316:
    JMP _for_step_294
_for_end_296:
;#CLINE:433
    LDA $22DC
    STA $72
    LDA $22DD
    STA $73
    LDA $72
    STA $76
    LDA $73
    STA $77
    RTS
    RTS

_draw_frame_border:
;#CLINE:441
;#CLINE:442
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $22E0
    LDA $73
    STA $22E1
_for_cond_346:
    LDA $22E0
    STA $72
    LDA $22E1
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$14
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
    BVC _noov_353
    EOR #$80
_noov_353:
    BMI _rel_t_350
    JMP _rel_f_351
_rel_t_350:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_352
_rel_f_351:
    STZ $72
    STZ $73
_rel_end_352:
    LDA $72
    ORA $73
    BNE _skip_354
    JMP _for_end_349
_skip_354:
    JMP _for_body_348
_for_step_347:
    LDA $22E0
    STA $72
    LDA $22E1
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $22E0
    LDA $73
    STA $22E1
    JMP _for_cond_346
_for_body_348:
;#CLINE:443
    LDA #$06
    STA $72
    LDA #$00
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
    LDA $72
    STA $D4
    LDA $73
    STA $D5
    LDA #$04
    STA $72
    LDA #$00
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
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22E0
    STA $72
    LDA $22E1
    STA $73
    PLA
    STA $75
    PLA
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
    STA $D6
    LDA $73
    STA $D7
    LDA #$01
    STA $72
    LDA #$01
    STA $73
    LDA $72
    STA $D8
    LDA $73
    STA $D9
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _draw_bat_tile
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:444
    LDA #$06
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
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $D4
    LDA $73
    STA $D5
    LDA #$04
    STA $72
    LDA #$00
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
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22E0
    STA $72
    LDA $22E1
    STA $73
    PLA
    STA $75
    PLA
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
    STA $D6
    LDA $73
    STA $D7
    LDA #$01
    STA $72
    LDA #$01
    STA $73
    LDA $72
    STA $D8
    LDA $73
    STA $D9
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _draw_bat_tile
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _for_step_347
_for_end_349:
;#CLINE:446
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $22DE
    LDA $73
    STA $22DF
_for_cond_355:
    LDA $22DE
    STA $72
    LDA $22DF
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
    STA $78
    LDA $73
    SBC $75
    BVC _noov_362
    EOR #$80
_noov_362:
    BMI _rel_t_359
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
    BNE _skip_363
    JMP _for_end_358
_skip_363:
    JMP _for_body_357
_for_step_356:
    LDA $22DE
    STA $72
    LDA $22DF
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $22DE
    LDA $73
    STA $22DF
    JMP _for_cond_355
_for_body_357:
;#CLINE:447
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22DE
    STA $72
    LDA $22DF
    STA $73
    PLA
    STA $75
    PLA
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
    STA $D4
    LDA $73
    STA $D5
    LDA #$04
    STA $72
    LDA #$00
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
    LDA $72
    STA $D6
    LDA $73
    STA $D7
    LDA #$01
    STA $72
    LDA #$01
    STA $73
    LDA $72
    STA $D8
    LDA $73
    STA $D9
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _draw_bat_tile
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:448
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22DE
    STA $72
    LDA $22DF
    STA $73
    PLA
    STA $75
    PLA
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
    STA $D4
    LDA $73
    STA $D5
    LDA #$04
    STA $72
    LDA #$00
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
    STA $D6
    LDA $73
    STA $D7
    LDA #$01
    STA $72
    LDA #$01
    STA $73
    LDA $72
    STA $D8
    LDA $73
    STA $D9
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _draw_bat_tile
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _for_step_356
_for_end_358:
;#CLINE:451
    LDA #<_str_364
    STA $72
    LDA #>_str_364
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$13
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
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:452
    LDA #<_str_365
    STA $72
    LDA #>_str_365
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$14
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
;#CLINE:453
    LDA #<_str_366
    STA $72
    LDA #>_str_366
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$14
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
;#CLINE:454
    LDA #<_str_367
    STA $72
    LDA #>_str_367
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$14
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
;#CLINE:455
    LDA #<_str_368
    STA $72
    LDA #>_str_368
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$14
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
    RTS

_draw_board_and_piece:
;#CLINE:460
;#CLINE:463
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $22E4
    LDA $73
    STA $22E5
_for_cond_369:
    LDA $22E4
    STA $72
    LDA $22E5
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
    BVC _noov_376
    EOR #$80
_noov_376:
    BMI _rel_t_373
    JMP _rel_f_374
_rel_t_373:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_375
_rel_f_374:
    STZ $72
    STZ $73
_rel_end_375:
    LDA $72
    ORA $73
    BNE _skip_377
    JMP _for_end_372
_skip_377:
    JMP _for_body_371
_for_step_370:
    LDA $22E4
    STA $72
    LDA $22E5
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $22E4
    LDA $73
    STA $22E5
    JMP _for_cond_369
_for_body_371:
;#CLINE:464
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $22E2
    LDA $73
    STA $22E3
_for_cond_378:
    LDA $22E2
    STA $72
    LDA $22E3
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
    STA $78
    LDA $73
    SBC $75
    BVC _noov_385
    EOR #$80
_noov_385:
    BMI _rel_t_382
    JMP _rel_f_383
_rel_t_382:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_384
_rel_f_383:
    STZ $72
    STZ $73
_rel_end_384:
    LDA $72
    ORA $73
    BNE _skip_386
    JMP _for_end_381
_skip_386:
    JMP _for_body_380
_for_step_379:
    LDA $22E2
    STA $72
    LDA $22E3
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $22E2
    LDA $73
    STA $22E3
    JMP _for_cond_378
_for_body_380:
;#CLINE:465
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $22E4
    STA $72
    LDA $22E5
    STA $73
    LDA #$0A
    STA $74
    LDA #$00
    STA $75
    JSR __rt_mul16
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
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $22E2
    STA $72
    LDA $22E3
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
    STA $22EC
    LDA $73
    STA $22ED
;#CLINE:466
    LDA $22EC
    STA $72
    LDA $22ED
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
    BNE _cmp_f_387
    LDA $73
    CMP $75
    BNE _cmp_f_387
    LDA #$00
    STA $72
    STZ $73
    JMP _cmp_end_388
_cmp_f_387:
    LDA #$01
    STA $72
    STZ $73
_cmp_end_388:
    LDA $72
    ORA $73
    BNE _skip_391
    JMP _else_389
_skip_391:
;#CLINE:467
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22E2
    STA $72
    LDA $22E3
    STA $73
    PLA
    STA $75
    PLA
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
    STA $D4
    LDA $73
    STA $D5
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22E4
    STA $72
    LDA $22E5
    STA $73
    PLA
    STA $75
    PLA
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
    STA $D6
    LDA $73
    STA $D7
    LDA #$00
    STA $72
    LDA #$01
    STA $73
    LDA $72
    STA $D8
    LDA $73
    STA $D9
    LDA $22EC
    STA $72
    LDA $22ED
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _draw_bat_tile
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _endif_390
_else_389:
;#CLINE:469
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22E2
    STA $72
    LDA $22E3
    STA $73
    PLA
    STA $75
    PLA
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
    STA $D4
    LDA $73
    STA $D5
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22E4
    STA $72
    LDA $22E5
    STA $73
    PLA
    STA $75
    PLA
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
    STA $D6
    LDA $73
    STA $D7
    LDA #$02
    STA $72
    LDA #$01
    STA $73
    LDA $72
    STA $D8
    LDA $73
    STA $D9
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _draw_bat_tile
    LDA $76
    STA $72
    LDA $77
    STA $73
_endif_390:
    JMP _for_step_379
_for_end_381:
    JMP _for_step_370
_for_end_372:
;#CLINE:475
    LDA $98
    STA $72
    LDA $99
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
    BNE _skip_396
    JMP _else_394
_skip_396:
;#CLINE:476
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $80
    STA $72
    LDA $81
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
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
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $82
    STA $72
    LDA $83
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
    LDA #<(_const_shapes_4+0)
    ADC $7A
    STA $70
    LDA #>(_const_shapes_4+0)
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $22EA
    LDA $73
    STA $22EB
;#CLINE:477
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $22E6
    LDA $73
    STA $22E7
_for_cond_397:
    LDA $22E6
    STA $72
    LDA $22E7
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
    BVC _noov_404
    EOR #$80
_noov_404:
    BMI _rel_t_401
    JMP _rel_f_402
_rel_t_401:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_403
_rel_f_402:
    STZ $72
    STZ $73
_rel_end_403:
    LDA $72
    ORA $73
    BNE _skip_405
    JMP _for_end_400
_skip_405:
    JMP _for_body_399
_for_step_398:
    LDA $22E6
    STA $72
    LDA $22E7
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $22E6
    LDA $73
    STA $22E7
    JMP _for_cond_397
_for_body_399:
;#CLINE:478
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $22E8
    LDA $73
    STA $22E9
_for_cond_406:
    LDA $22E8
    STA $72
    LDA $22E9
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
    BVC _noov_413
    EOR #$80
_noov_413:
    BMI _rel_t_410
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
    BNE _skip_414
    JMP _for_end_409
_skip_414:
    JMP _for_body_408
_for_step_407:
    LDA $22E8
    STA $72
    LDA $22E9
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $22E8
    LDA $73
    STA $22E9
    JMP _for_cond_406
_for_body_408:
;#CLINE:479
    LDA $22EA
    STA $72
    LDA $22EB
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$80
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22E6
    STA $72
    LDA $22E7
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
    JSR __rt_mul16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22E8
    STA $72
    LDA $22E9
    STA $73
    PLA
    STA $75
    PLA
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
    LDX $72
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    STA $72
    LDA $75
    STA $73
_sh_loop_415:
    CPX #$00
    BEQ _sh_done_416
    LSR $73
    ROR $72
    DEX
    BRA _sh_loop_415
_sh_done_416:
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
    BNE _skip_419
    JMP _else_417
_skip_419:
;#CLINE:480
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22E6
    STA $72
    LDA $22E7
    STA $73
    PLA
    STA $75
    PLA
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
    STA $22E4
    LDA $73
    STA $22E5
;#CLINE:481
    LDA $84
    STA $72
    LDA $85
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22E8
    STA $72
    LDA $22E9
    STA $73
    PLA
    STA $75
    PLA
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
    STA $22E2
    LDA $73
    STA $22E3
;#CLINE:482
    LDA $22E4
    STA $72
    LDA $22E5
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
    BVC _noov_423
    EOR #$80
_noov_423:
    BPL _rel_t_420
    JMP _rel_f_421
_rel_t_420:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_422
_rel_f_421:
    STZ $72
    STZ $73
_rel_end_422:
    LDA $72
    ORA $73
    BNE _skip_426
    JMP _and_false_424
_skip_426:
    LDA $22E4
    STA $72
    LDA $22E5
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
    BVC _noov_430
    EOR #$80
_noov_430:
    BMI _rel_t_427
    JMP _rel_f_428
_rel_t_427:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_429
_rel_f_428:
    STZ $72
    STZ $73
_rel_end_429:
    LDA $72
    ORA $73
    BNE _skip_431
    JMP _and_false_424
_skip_431:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_425
_and_false_424:
    STZ $72
    STZ $73
_and_end_425:
    LDA $72
    ORA $73
    BNE _skip_434
    JMP _and_false_432
_skip_434:
    LDA $22E2
    STA $72
    LDA $22E3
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
    BVC _noov_438
    EOR #$80
_noov_438:
    BPL _rel_t_435
    JMP _rel_f_436
_rel_t_435:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_437
_rel_f_436:
    STZ $72
    STZ $73
_rel_end_437:
    LDA $72
    ORA $73
    BNE _skip_439
    JMP _and_false_432
_skip_439:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_433
_and_false_432:
    STZ $72
    STZ $73
_and_end_433:
    LDA $72
    ORA $73
    BNE _skip_442
    JMP _and_false_440
_skip_442:
    LDA $22E2
    STA $72
    LDA $22E3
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
    STA $78
    LDA $73
    SBC $75
    BVC _noov_446
    EOR #$80
_noov_446:
    BMI _rel_t_443
    JMP _rel_f_444
_rel_t_443:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_445
_rel_f_444:
    STZ $72
    STZ $73
_rel_end_445:
    LDA $72
    ORA $73
    BNE _skip_447
    JMP _and_false_440
_skip_447:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_441
_and_false_440:
    STZ $72
    STZ $73
_and_end_441:
    LDA $72
    ORA $73
    BNE _skip_450
    JMP _else_448
_skip_450:
;#CLINE:483
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22E2
    STA $72
    LDA $22E3
    STA $73
    PLA
    STA $75
    PLA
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
    STA $D4
    LDA $73
    STA $D5
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22E4
    STA $72
    LDA $22E5
    STA $73
    PLA
    STA $75
    PLA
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
    STA $D6
    LDA $73
    STA $D7
    LDA #$00
    STA $72
    LDA #$01
    STA $73
    LDA $72
    STA $D8
    LDA $73
    STA $D9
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
    JSR _draw_bat_tile
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_448:
_else_417:
    JMP _for_step_407
_for_end_409:
    JMP _for_step_398
_for_end_400:
_else_394:
    RTS

_draw_next_piece:
;#CLINE:493
;#CLINE:494
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $88
    STA $72
    LDA $89
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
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
    LDA #<(_const_shapes_4+0)
    ADC $7A
    STA $70
    LDA #>(_const_shapes_4+0)
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $22F2
    LDA $73
    STA $22F3
;#CLINE:495
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $22EE
    LDA $73
    STA $22EF
_for_cond_451:
    LDA $22EE
    STA $72
    LDA $22EF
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
    BVC _noov_458
    EOR #$80
_noov_458:
    BMI _rel_t_455
    JMP _rel_f_456
_rel_t_455:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_457
_rel_f_456:
    STZ $72
    STZ $73
_rel_end_457:
    LDA $72
    ORA $73
    BNE _skip_459
    JMP _for_end_454
_skip_459:
    JMP _for_body_453
_for_step_452:
    LDA $22EE
    STA $72
    LDA $22EF
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $22EE
    LDA $73
    STA $22EF
    JMP _for_cond_451
_for_body_453:
;#CLINE:496
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $22F0
    LDA $73
    STA $22F1
_for_cond_460:
    LDA $22F0
    STA $72
    LDA $22F1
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
    BVC _noov_467
    EOR #$80
_noov_467:
    BMI _rel_t_464
    JMP _rel_f_465
_rel_t_464:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_466
_rel_f_465:
    STZ $72
    STZ $73
_rel_end_466:
    LDA $72
    ORA $73
    BNE _skip_468
    JMP _for_end_463
_skip_468:
    JMP _for_body_462
_for_step_461:
    LDA $22F0
    STA $72
    LDA $22F1
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $22F0
    LDA $73
    STA $22F1
    JMP _for_cond_460
_for_body_462:
;#CLINE:497
    LDA $22F2
    STA $72
    LDA $22F3
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$80
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22EE
    STA $72
    LDA $22EF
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
    JSR __rt_mul16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22F0
    STA $72
    LDA $22F1
    STA $73
    PLA
    STA $75
    PLA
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
    LDX $72
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    STA $72
    LDA $75
    STA $73
_sh_loop_469:
    CPX #$00
    BEQ _sh_done_470
    LSR $73
    ROR $72
    DEX
    BRA _sh_loop_469
_sh_done_470:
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
    BNE _skip_473
    JMP _else_471
_skip_473:
;#CLINE:498
    LDA #$14
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22F0
    STA $72
    LDA $22F1
    STA $73
    PLA
    STA $75
    PLA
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
    STA $D4
    LDA $73
    STA $D5
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22EE
    STA $72
    LDA $22EF
    STA $73
    PLA
    STA $75
    PLA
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
    STA $D6
    LDA $73
    STA $D7
    LDA #$00
    STA $72
    LDA #$01
    STA $73
    LDA $72
    STA $D8
    LDA $73
    STA $D9
    LDA $88
    STA $72
    LDA $89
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
    STA $DA
    LDA $73
    STA $DB
    JSR _draw_bat_tile
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _endif_472
_else_471:
;#CLINE:500
    LDA #$14
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22F0
    STA $72
    LDA $22F1
    STA $73
    PLA
    STA $75
    PLA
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
    STA $D4
    LDA $73
    STA $D5
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22EE
    STA $72
    LDA $22EF
    STA $73
    PLA
    STA $75
    PLA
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
    STA $D6
    LDA $73
    STA $D7
    LDA #$02
    STA $72
    LDA #$01
    STA $73
    LDA $72
    STA $D8
    LDA $73
    STA $D9
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _draw_bat_tile
    LDA $76
    STA $72
    LDA $77
    STA $73
_endif_472:
    JMP _for_step_461
_for_end_463:
    JMP _for_step_452
_for_end_454:
    RTS

_draw_hud:
;#CLINE:508
    LDA $8A
    STA $72
    LDA $8B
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
    LDA #$14
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $64
    LDA $73
    STA $65
    LDA #$0E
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
;#CLINE:509
    LDA $8E
    STA $72
    LDA $8F
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$04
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
    LDA #$12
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
    LDA #$02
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
    LDA #$16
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

_spawn_piece:
;#CLINE:518
    LDA $88
    STA $72
    LDA $89
    STA $73
    LDA $72
    STA $80
    LDA $73
    STA $81
;#CLINE:519
    JSR _pick_piece
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    STA $88
    LDA $73
    STA $89
;#CLINE:520
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $82
    LDA $73
    STA $83
;#CLINE:521
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $84
    LDA $73
    STA $85
;#CLINE:522
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $86
    LDA $73
    STA $87
;#CLINE:523
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $92
    LDA $73
    STA $93
;#CLINE:525
    JSR _draw_next_piece
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:527
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    STA $E0
    LDA $73
    STA $E1
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    STA $E2
    LDA $73
    STA $E3
    LDA $84
    STA $72
    LDA $85
    STA $73
    LDA $72
    STA $E4
    LDA $73
    STA $E5
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    STA $E6
    LDA $73
    STA $E7
    JSR _check_collision
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    ORA $73
    BNE _skip_476
    JMP _else_474
_skip_476:
;#CLINE:528
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $98
    LDA $73
    STA $99
;#CLINE:529
    LDA #$80
    STA $72
    LDA #$03
    STA $73
    LDA $72
    STA $BA
    LDA $73
    STA $BB
    LDA #$1E
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BC
    LDA $73
    STA $BD
    JSR _play_sfx
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:530
    LDA #<_str_477
    STA $72
    LDA #>_str_477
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
    LDA #$04
    STA $72
    LDA #$00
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
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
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
;#CLINE:531
    LDA #<_str_478
    STA $72
    LDA #>_str_478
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
    LDA #$04
    STA $72
    LDA #$00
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
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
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
_else_474:
    RTS

_start_new_game:
;#CLINE:537
;#CLINE:538
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $22F4
    LDA $73
    STA $22F5
_for_cond_479:
    LDA $22F4
    STA $72
    LDA $22F5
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
    BVC _noov_486
    EOR #$80
_noov_486:
    BMI _rel_t_483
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
    BNE _skip_487
    JMP _for_end_482
_skip_487:
    JMP _for_body_481
_for_step_480:
    LDA $22F4
    STA $72
    LDA $22F5
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $22F4
    LDA $73
    STA $22F5
    JMP _for_cond_479
_for_body_481:
;#CLINE:539
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $22F6
    LDA $73
    STA $22F7
_for_cond_488:
    LDA $22F6
    STA $72
    LDA $22F7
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
    STA $78
    LDA $73
    SBC $75
    BVC _noov_495
    EOR #$80
_noov_495:
    BMI _rel_t_492
    JMP _rel_f_493
_rel_t_492:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_494
_rel_f_493:
    STZ $72
    STZ $73
_rel_end_494:
    LDA $72
    ORA $73
    BNE _skip_496
    JMP _for_end_491
_skip_496:
    JMP _for_body_490
_for_step_489:
    LDA $22F6
    STA $72
    LDA $22F7
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $22F6
    LDA $73
    STA $22F7
    JMP _for_cond_488
_for_body_490:
;#CLINE:540
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $22F4
    STA $72
    LDA $22F5
    STA $73
    LDA #$0A
    STA $74
    LDA #$00
    STA $75
    JSR __rt_mul16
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
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $22F6
    STA $72
    LDA $22F7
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
    JMP _for_step_489
_for_end_491:
    JMP _for_step_480
_for_end_482:
;#CLINE:543
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $8A
    LDA $73
    STA $8B
;#CLINE:544
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $8E
    LDA $73
    STA $8F
;#CLINE:545
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $90
    LDA $73
    STA $91
;#CLINE:546
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $94
    LDA $73
    STA $95
;#CLINE:547
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $96
    LDA $73
    STA $97
;#CLINE:548
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $98
    LDA $73
    STA $99
;#CLINE:550
    JSR _pick_piece
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    STA $88
    LDA $73
    STA $89
;#CLINE:551
    JSR _draw_frame_border
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:552
    JSR _spawn_piece
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:553
    JSR _draw_board_and_piece
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:554
    JSR _draw_hud
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:555
    LDA #$F0
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BA
    LDA $73
    STA $BB
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BC
    LDA $73
    STA $BD
    JSR _play_sfx
    LDA $76
    STA $72
    LDA $77
    STA $73
    RTS

_try_rotate:
;#CLINE:560
;#CLINE:561
;#CLINE:562
;#CLINE:564
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $22F8
    STA $72
    LDA $22F9
    STA $73
    PLA
    STA $75
    PLA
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
    STA $22FA
    LDA $73
    STA $22FB
;#CLINE:565
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $22FC
    LDA $73
    STA $22FD
;#CLINE:566
    LDA #$01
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
    STA $22FE
    LDA $73
    STA $22FF
;#CLINE:567
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2300
    LDA $73
    STA $2301
;#CLINE:568
    LDA #$02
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
    STA $2302
    LDA $73
    STA $2303
;#CLINE:569
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2304
    LDA $73
    STA $2305
;#CLINE:571
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2306
    LDA $73
    STA $2307
_for_cond_497:
    LDA $2306
    STA $72
    LDA $2307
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
    BVC _noov_504
    EOR #$80
_noov_504:
    BMI _rel_t_501
    JMP _rel_f_502
_rel_t_501:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_503
_rel_f_502:
    STZ $72
    STZ $73
_rel_end_503:
    LDA $72
    ORA $73
    BNE _skip_505
    JMP _for_end_500
_skip_505:
    JMP _for_body_499
_for_step_498:
    LDA $2306
    STA $72
    LDA $2307
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $2306
    LDA $73
    STA $2307
    JMP _for_cond_497
_for_body_499:
;#CLINE:572
    LDA $84
    STA $72
    LDA $85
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
    LDA $2306
    STA $72
    LDA $2307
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
    LDA #$FC
    ADC $7A
    STA $70
    LDA #$22
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    PLA
    STA $75
    PLA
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
    STA $2308
    LDA $73
    STA $2309
;#CLINE:573
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    STA $E0
    LDA $73
    STA $E1
    LDA $22FA
    STA $72
    LDA $22FB
    STA $73
    LDA $72
    STA $E2
    LDA $73
    STA $E3
    LDA $2308
    STA $72
    LDA $2309
    STA $73
    LDA $72
    STA $E4
    LDA $73
    STA $E5
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    STA $E6
    LDA $73
    STA $E7
    JSR _check_collision
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    ORA $73
    BNE _skip_508
    JMP _not_z_506
_skip_508:
    STZ $72
    STZ $73
    JMP _not_end_507
_not_z_506:
    LDA #$01
    STA $72
    STZ $73
_not_end_507:
    LDA $72
    ORA $73
    BNE _skip_511
    JMP _else_509
_skip_511:
;#CLINE:574
    LDA $22FA
    STA $72
    LDA $22FB
    STA $73
    LDA $72
    STA $82
    LDA $73
    STA $83
;#CLINE:575
    LDA $2308
    STA $72
    LDA $2309
    STA $73
    LDA $72
    STA $84
    LDA $73
    STA $85
;#CLINE:576
    LDA #$10
    STA $72
    LDA #$01
    STA $73
    LDA $72
    STA $BA
    LDA $73
    STA $BB
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BC
    LDA $73
    STA $BD
    JSR _play_sfx
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:577
    RTS
_else_509:
    JMP _for_step_498
_for_end_500:
    RTS

_step_lock_and_clear:
;#CLINE:584
;#CLINE:585
    JSR _lock_piece
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:586
    JSR _clear_lines
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    STA $230A
    LDA $73
    STA $230B
;#CLINE:587
    LDA $230A
    STA $72
    LDA $230B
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
    BVC _noov_515
    EOR #$80
_noov_515:
    BMI _rel_f_513
    ORA $78
    BNE _rel_t_512
    JMP _rel_f_513
_rel_t_512:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_514
_rel_f_513:
    STZ $72
    STZ $73
_rel_end_514:
    LDA $72
    ORA $73
    BNE _skip_518
    JMP _else_516
_skip_518:
;#CLINE:588
    LDA $230A
    STA $72
    LDA $230B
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
;#CLINE:589
    LDA $230A
    STA $72
    LDA $230B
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
    BNE _cmp_f_519
    LDA $73
    CMP $75
    BNE _cmp_f_519
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_520
_cmp_f_519:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_520:
    LDA $72
    ORA $73
    BNE _skip_523
    JMP _else_521
_skip_523:
;#CLINE:589
    LDA #$28
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $230C
    LDA $73
    STA $230D
    JMP _endif_522
_else_521:
;#CLINE:590
    LDA $230A
    STA $72
    LDA $230B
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
    BNE _cmp_f_524
    LDA $73
    CMP $75
    BNE _cmp_f_524
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_525
_cmp_f_524:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_525:
    LDA $72
    ORA $73
    BNE _skip_528
    JMP _else_526
_skip_528:
;#CLINE:590
    LDA #$64
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $230C
    LDA $73
    STA $230D
    JMP _endif_527
_else_526:
;#CLINE:591
    LDA $230A
    STA $72
    LDA $230B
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
    BNE _cmp_f_529
    LDA $73
    CMP $75
    BNE _cmp_f_529
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_530
_cmp_f_529:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_530:
    LDA $72
    ORA $73
    BNE _skip_533
    JMP _else_531
_skip_533:
;#CLINE:591
    LDA #$2C
    STA $72
    LDA #$01
    STA $73
    LDA $72
    STA $230C
    LDA $73
    STA $230D
    JMP _endif_532
_else_531:
;#CLINE:592
    LDA #$B0
    STA $72
    LDA #$04
    STA $73
    LDA $72
    STA $230C
    LDA $73
    STA $230D
_endif_532:
_endif_527:
_endif_522:
;#CLINE:593
    LDA $230C
    STA $72
    LDA $230D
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
    PLA
    STA $75
    PLA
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
    LDA $8A
    STA $72
    LDA $8B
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
    STA $8A
    LDA $73
    STA $8B
;#CLINE:594
    LDA $8A
    STA $72
    LDA $8B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $8C
    STA $72
    LDA $8D
    STA $73
    PLA
    STA $75
    PLA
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
    BVC _noov_537
    EOR #$80
_noov_537:
    BMI _rel_f_535
    ORA $78
    BNE _rel_t_534
    JMP _rel_f_535
_rel_t_534:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_536
_rel_f_535:
    STZ $72
    STZ $73
_rel_end_536:
    LDA $72
    ORA $73
    BNE _skip_540
    JMP _else_538
_skip_540:
;#CLINE:594
    LDA $8A
    STA $72
    LDA $8B
    STA $73
    LDA $72
    STA $8C
    LDA $73
    STA $8D
_else_538:
;#CLINE:595
    LDA $8E
    STA $72
    LDA $8F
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
    JSR __rt_div16
    LDA $72
    STA $90
    LDA $73
    STA $91
;#CLINE:596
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
    BVC _noov_544
    EOR #$80
_noov_544:
    BMI _rel_f_542
    ORA $78
    BNE _rel_t_541
    JMP _rel_f_542
_rel_t_541:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_543
_rel_f_542:
    STZ $72
    STZ $73
_rel_end_543:
    LDA $72
    ORA $73
    BNE _skip_547
    JMP _else_545
_skip_547:
;#CLINE:596
    LDA #$0F
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $90
    LDA $73
    STA $91
_else_545:
;#CLINE:597
    LDA $230A
    STA $72
    LDA $230B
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
    BNE _skip_552
    JMP _tern_f_550
_skip_552:
    LDA #$70
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_551
_tern_f_550:
    LDA #$B0
    STA $72
    LDA #$00
    STA $73
_tern_end_551:
    LDA $72
    STA $BA
    LDA $73
    STA $BB
    LDA #$0C
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BC
    LDA $73
    STA $BD
    JSR _play_sfx
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _endif_517
_else_516:
;#CLINE:599
    LDA #$20
    STA $72
    LDA #$02
    STA $73
    LDA $72
    STA $BA
    LDA $73
    STA $BB
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BC
    LDA $73
    STA $BD
    JSR _play_sfx
    LDA $76
    STA $72
    LDA $77
    STA $73
_endif_517:
;#CLINE:601
    JSR _spawn_piece
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:602
    JSR _draw_hud
    LDA $76
    STA $72
    LDA $77
    STA $73
    RTS

_update_gameplay:
;#CLINE:607
;#CLINE:608
;#CLINE:610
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
    STA $230E
    LDA $73
    STA $230F
;#CLINE:611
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
    STA $2310
    LDA $73
    STA $2311
;#CLINE:612
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2314
    LDA $73
    STA $2315
;#CLINE:614
    LDA $2310
    STA $72
    LDA $2311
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
    BNE _skip_555
    JMP _else_553
_skip_555:
;#CLINE:615
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $98
    LDA $73
    STA $99
;#CLINE:616
    LDA #<_str_556
    STA $72
    LDA #>_str_556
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
    LDA #$04
    STA $72
    LDA #$00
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
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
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
;#CLINE:617
    RTS
_else_553:
;#CLINE:621
    LDA $2310
    STA $72
    LDA $2311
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
    BNE _skip_559
    JMP _else_557
_skip_559:
;#CLINE:622
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    STA $E0
    LDA $73
    STA $E1
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    STA $E2
    LDA $73
    STA $E3
    LDA $84
    STA $72
    LDA $85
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
    LDA $72
    STA $E4
    LDA $73
    STA $E5
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    STA $E6
    LDA $73
    STA $E7
    JSR _check_collision
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    ORA $73
    BNE _skip_562
    JMP _not_z_560
_skip_562:
    STZ $72
    STZ $73
    JMP _not_end_561
_not_z_560:
    LDA #$01
    STA $72
    STZ $73
_not_end_561:
    LDA $72
    ORA $73
    BNE _skip_565
    JMP _else_563
_skip_565:
;#CLINE:623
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
;#CLINE:624
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2314
    LDA $73
    STA $2315
;#CLINE:625
    LDA #$80
    STA $72
    LDA #$01
    STA $73
    LDA $72
    STA $BA
    LDA $73
    STA $BB
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BC
    LDA $73
    STA $BD
    JSR _play_sfx
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_563:
;#CLINE:627
    LDA #$01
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
    STA $94
    LDA $73
    STA $95
;#CLINE:628
    LDA #$0E
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $96
    LDA $73
    STA $97
    JMP _endif_558
_else_557:
;#CLINE:629
    LDA $2310
    STA $72
    LDA $2311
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
    BNE _skip_568
    JMP _else_566
_skip_568:
;#CLINE:630
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    STA $E0
    LDA $73
    STA $E1
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    STA $E2
    LDA $73
    STA $E3
    LDA $84
    STA $72
    LDA $85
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
    STA $E4
    LDA $73
    STA $E5
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    STA $E6
    LDA $73
    STA $E7
    JSR _check_collision
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    ORA $73
    BNE _skip_571
    JMP _not_z_569
_skip_571:
    STZ $72
    STZ $73
    JMP _not_end_570
_not_z_569:
    LDA #$01
    STA $72
    STZ $73
_not_end_570:
    LDA $72
    ORA $73
    BNE _skip_574
    JMP _else_572
_skip_574:
;#CLINE:631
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
;#CLINE:632
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2314
    LDA $73
    STA $2315
;#CLINE:633
    LDA #$80
    STA $72
    LDA #$01
    STA $73
    LDA $72
    STA $BA
    LDA $73
    STA $BB
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $BC
    LDA $73
    STA $BD
    JSR _play_sfx
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_572:
;#CLINE:635
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $94
    LDA $73
    STA $95
;#CLINE:636
    LDA #$0E
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $96
    LDA $73
    STA $97
    JMP _endif_567
_else_566:
;#CLINE:637
    LDA $230E
    STA $72
    LDA $230F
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
    BNE _skip_577
    JMP _and_false_575
_skip_577:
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
    CMP $74
    BNE _cmp_f_578
    LDA $73
    CMP $75
    BNE _cmp_f_578
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_579
_cmp_f_578:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_579:
    LDA $72
    ORA $73
    BNE _skip_580
    JMP _and_false_575
_skip_580:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_576
_and_false_575:
    STZ $72
    STZ $73
_and_end_576:
    LDA $72
    ORA $73
    BNE _skip_583
    JMP _else_581
_skip_583:
;#CLINE:638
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
;#CLINE:639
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
    BVC _noov_587
    EOR #$80
_noov_587:
    BMI _rel_t_584
    ORA $78
    BEQ _rel_t_584
    JMP _rel_f_585
_rel_t_584:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_586
_rel_f_585:
    STZ $72
    STZ $73
_rel_end_586:
    LDA $72
    ORA $73
    BNE _skip_590
    JMP _else_588
_skip_590:
;#CLINE:640
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $96
    LDA $73
    STA $97
;#CLINE:641
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    STA $E0
    LDA $73
    STA $E1
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    STA $E2
    LDA $73
    STA $E3
    LDA $84
    STA $72
    LDA $85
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
    LDA $72
    STA $E4
    LDA $73
    STA $E5
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    STA $E6
    LDA $73
    STA $E7
    JSR _check_collision
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    ORA $73
    BNE _skip_593
    JMP _not_z_591
_skip_593:
    STZ $72
    STZ $73
    JMP _not_end_592
_not_z_591:
    LDA #$01
    STA $72
    STZ $73
_not_end_592:
    LDA $72
    ORA $73
    BNE _skip_596
    JMP _else_594
_skip_596:
;#CLINE:642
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
;#CLINE:643
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2314
    LDA $73
    STA $2315
_else_594:
_else_588:
    JMP _endif_582
_else_581:
;#CLINE:646
    LDA $230E
    STA $72
    LDA $230F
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
    BNE _skip_599
    JMP _and_false_597
_skip_599:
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
    BNE _cmp_f_600
    LDA $73
    CMP $75
    BNE _cmp_f_600
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_601
_cmp_f_600:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_601:
    LDA $72
    ORA $73
    BNE _skip_602
    JMP _and_false_597
_skip_602:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_598
_and_false_597:
    STZ $72
    STZ $73
_and_end_598:
    LDA $72
    ORA $73
    BNE _skip_605
    JMP _else_603
_skip_605:
;#CLINE:647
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
;#CLINE:648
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
    BVC _noov_609
    EOR #$80
_noov_609:
    BMI _rel_t_606
    ORA $78
    BEQ _rel_t_606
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
    JMP _else_610
_skip_612:
;#CLINE:649
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $96
    LDA $73
    STA $97
;#CLINE:650
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    STA $E0
    LDA $73
    STA $E1
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    STA $E2
    LDA $73
    STA $E3
    LDA $84
    STA $72
    LDA $85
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
    STA $E4
    LDA $73
    STA $E5
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    STA $E6
    LDA $73
    STA $E7
    JSR _check_collision
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    ORA $73
    BNE _skip_615
    JMP _not_z_613
_skip_615:
    STZ $72
    STZ $73
    JMP _not_end_614
_not_z_613:
    LDA #$01
    STA $72
    STZ $73
_not_end_614:
    LDA $72
    ORA $73
    BNE _skip_618
    JMP _else_616
_skip_618:
;#CLINE:651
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
;#CLINE:652
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2314
    LDA $73
    STA $2315
_else_616:
_else_610:
    JMP _endif_604
_else_603:
;#CLINE:656
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $94
    LDA $73
    STA $95
_endif_604:
_endif_582:
_endif_567:
_endif_558:
;#CLINE:660
    LDA $2310
    STA $72
    LDA $2311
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
    BNE _skip_621
    JMP _else_619
_skip_621:
;#CLINE:661
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $22F8
    LDA $73
    STA $22F9
    JSR _try_rotate
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:662
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2314
    LDA $73
    STA $2315
_else_619:
;#CLINE:664
    LDA $2310
    STA $72
    LDA $2311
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
    BNE _skip_624
    JMP _else_622
_skip_624:
;#CLINE:665
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $22F8
    LDA $73
    STA $22F9
    JSR _try_rotate
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:666
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2314
    LDA $73
    STA $2315
_else_622:
;#CLINE:670
    LDA $2310
    STA $72
    LDA $2311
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
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    ORA $73
    BNE _skip_627
    JMP _else_625
_skip_627:
;#CLINE:671
_while_start_628:
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    STA $E0
    LDA $73
    STA $E1
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    STA $E2
    LDA $73
    STA $E3
    LDA $84
    STA $72
    LDA $85
    STA $73
    LDA $72
    STA $E4
    LDA $73
    STA $E5
    LDA $86
    STA $72
    LDA $87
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
    STA $E6
    LDA $73
    STA $E7
    JSR _check_collision
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    ORA $73
    BNE _skip_632
    JMP _not_z_630
_skip_632:
    STZ $72
    STZ $73
    JMP _not_end_631
_not_z_630:
    LDA #$01
    STA $72
    STZ $73
_not_end_631:
    LDA $72
    ORA $73
    BNE _skip_633
    JMP _while_end_629
_skip_633:
;#CLINE:672
    LDA $86
    STA $72
    LDA $87
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $86
    LDA $73
    STA $87
;#CLINE:673
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $8A
    STA $72
    LDA $8B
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
    STA $8A
    LDA $73
    STA $8B
    JMP _while_start_628
_while_end_629:
;#CLINE:675
    JSR _step_lock_and_clear
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:676
    JSR _draw_board_and_piece
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:677
    RTS
_else_625:
;#CLINE:681
    LDA $230E
    STA $72
    LDA $230F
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
    BNE _skip_636
    JMP _tern_f_634
_skip_636:
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_635
_tern_f_634:
    STZ $7A
    STZ $7B
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $90
    STA $72
    LDA $91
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
    LDA #<(_const_gravity_table_5+0)
    ADC $7A
    STA $70
    LDA #>(_const_gravity_table_5+0)
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
_tern_end_635:
    LDA $72
    STA $2312
    LDA $73
    STA $2313
;#CLINE:682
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
;#CLINE:683
    LDA $92
    STA $72
    LDA $93
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $2312
    STA $72
    LDA $2313
    STA $73
    PLA
    STA $75
    PLA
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
    BVC _noov_640
    EOR #$80
_noov_640:
    BPL _rel_t_637
    JMP _rel_f_638
_rel_t_637:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_639
_rel_f_638:
    STZ $72
    STZ $73
_rel_end_639:
    LDA $72
    ORA $73
    BNE _skip_643
    JMP _else_641
_skip_643:
;#CLINE:684
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $92
    LDA $73
    STA $93
;#CLINE:685
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    STA $E0
    LDA $73
    STA $E1
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    STA $E2
    LDA $73
    STA $E3
    LDA $84
    STA $72
    LDA $85
    STA $73
    LDA $72
    STA $E4
    LDA $73
    STA $E5
    LDA $86
    STA $72
    LDA $87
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
    STA $E6
    LDA $73
    STA $E7
    JSR _check_collision
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    ORA $73
    BNE _skip_646
    JMP _not_z_644
_skip_646:
    STZ $72
    STZ $73
    JMP _not_end_645
_not_z_644:
    LDA #$01
    STA $72
    STZ $73
_not_end_645:
    LDA $72
    ORA $73
    BNE _skip_649
    JMP _else_647
_skip_649:
;#CLINE:686
    LDA $86
    STA $72
    LDA $87
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $86
    LDA $73
    STA $87
;#CLINE:687
    LDA $230E
    STA $72
    LDA $230F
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
    BNE _skip_652
    JMP _else_650
_skip_652:
;#CLINE:688
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $8A
    STA $72
    LDA $8B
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
    STA $8A
    LDA $73
    STA $8B
;#CLINE:689
    JSR _draw_hud
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_650:
;#CLINE:691
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2314
    LDA $73
    STA $2315
    JMP _endif_648
_else_647:
;#CLINE:693
    JSR _step_lock_and_clear
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:694
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $2314
    LDA $73
    STA $2315
_endif_648:
_else_641:
;#CLINE:698
    LDA $2314
    STA $72
    LDA $2315
    STA $73
    LDA $72
    ORA $73
    BNE _skip_655
    JMP _and_false_653
_skip_655:
    LDA $98
    STA $72
    LDA $99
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
    BNE _skip_658
    JMP _and_false_653
_skip_658:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_654
_and_false_653:
    STZ $72
    STZ $73
_and_end_654:
    LDA $72
    ORA $73
    BNE _skip_661
    JMP _else_659
_skip_661:
;#CLINE:699
    JSR _draw_board_and_piece
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_659:
    RTS

_main:
;#CLINE:708
;#CLINE:710
    LDA #$89
    STA $72
    LDA #$19
    STA $73
    LDA $72
    STA $9A
    LDA $73
    STA $9B
;#CLINE:711
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $8C
    LDA $73
    STA $8D
;#CLINE:712
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $98
    LDA $73
    STA $99
;#CLINE:714
    JSR _init_graphics
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:715
    JSR _init_psg
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:717
    JSR _draw_frame_border
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:718
    LDA #<_str_662
    STA $72
    LDA #>_str_662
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
    LDA #$04
    STA $72
    LDA #$00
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
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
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
    LDA #<_str_663
    STA $72
    LDA #>_str_663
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
    LDA #$04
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
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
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
;#CLINE:721
_while_start_664:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    ORA $73
    BNE _skip_666
    JMP _while_end_665
_skip_666:
;#CLINE:722
    JSR _vsync
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:724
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
    CMP $74
    BNE _cmp_f_667
    LDA $73
    CMP $75
    BNE _cmp_f_667
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_668
_cmp_f_667:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_668:
    LDA $72
    ORA $73
    BEQ _skip_671
    JMP _or_true_669
_skip_671:
    LDA $98
    STA $72
    LDA $99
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
    BNE _cmp_f_672
    LDA $73
    CMP $75
    BNE _cmp_f_672
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_673
_cmp_f_672:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_673:
    LDA $72
    ORA $73
    BEQ _skip_674
    JMP _or_true_669
_skip_674:
    STZ $72
    STZ $73
    JMP _or_end_670
_or_true_669:
    LDA #$01
    STA $72
    STZ $73
_or_end_670:
    LDA $72
    ORA $73
    BNE _skip_677
    JMP _else_675
_skip_677:
;#CLINE:725
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $9A
    LDA $73
    STA $9B
;#CLINE:726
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
    STA $2316
    LDA $73
    STA $2317
;#CLINE:727
    LDA $2316
    STA $72
    LDA $2317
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
    BNE _skip_680
    JMP _else_678
_skip_680:
;#CLINE:728
    JSR _start_new_game
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_678:
    JMP _endif_676
_else_675:
;#CLINE:730
    LDA $98
    STA $72
    LDA $99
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
    BNE _cmp_f_681
    LDA $73
    CMP $75
    BNE _cmp_f_681
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_682
_cmp_f_681:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_682:
    LDA $72
    ORA $73
    BNE _skip_685
    JMP _else_683
_skip_685:
;#CLINE:731
    JSR _update_gameplay
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _endif_684
_else_683:
;#CLINE:732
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
    CMP $74
    BNE _cmp_f_686
    LDA $73
    CMP $75
    BNE _cmp_f_686
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_687
_cmp_f_686:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_687:
    LDA $72
    ORA $73
    BNE _skip_690
    JMP _else_688
_skip_690:
;#CLINE:733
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
    STA $2316
    LDA $73
    STA $2317
;#CLINE:734
    LDA $2316
    STA $72
    LDA $2317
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
    BNE _skip_693
    JMP _else_691
_skip_693:
;#CLINE:735
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $98
    LDA $73
    STA $99
;#CLINE:736
    JSR _draw_board_and_piece
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_691:
_else_688:
_endif_684:
_endif_676:
    JMP _while_start_664
_while_end_665:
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

; --- PC Engine HuC6270/HuC6260/Joypad Runtime ---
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

_disp_on:
    ST0 #$05
    ST1 #$88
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
    JSR _update_sfx
    JSR _update_bgm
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
_const_tile_block_1:
    DW $FF, $7E81, $7E81, $7E81, $7E81, $7E81, $7E81, $FF00
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_tile_border_2:
    DW $FF, $7F80, $6D92, $7F80, $FF, $F708, $B649, $FF00
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_tile_empty_3:
    DW $0, $0, $0, $8, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_shapes_4:
    DW $F00, $2222, $F0, $4444, $6600, $6600, $6600, $6600
    DW $4E00, $4640, $E40, $4C40, $6C00, $4620, $6C0, $8C40
    DW $C600, $2640, $C60, $4C80, $8E00, $6440, $E20, $44C0
    DW $2E00, $4460, $E80, $C440
_const_gravity_table_5:
    DB $30, $2B, $26, $21, $1C, $17, $12, $D
    DB $8, $6, $5, $5, $4, $4, $3, $2
_const_bgm_periods_6:
    DW $0, $FE, $E2, $D6, $BE, $AA, $A0, $8F
    DW $7F, $153, $10D, $54D, $3F9, $38A, $357, $2FA
_const_bgm_mel_7:
    DB $52, $21, $31, $42, $31, $21, $12, $11
    DB $31, $52, $41, $31, $23, $31, $42, $52
    DB $32, $12, $14, $43, $61, $82, $71, $61
    DB $53, $31, $52, $41, $31, $22, $21, $31
    DB $42, $52, $32, $12, $14, $0
_const_bgm_bass_8:
    DB $B2, $B1, $B1, $B2, $B1, $B1, $C2, $C1
    DB $C1, $C2, $C1, $C1, $D3, $D1, $B2, $B2
    DB $C2, $C2, $C4, $F3, $F1, $F2, $F1, $F1
    DB $E3, $E1, $E2, $E1, $E1, $D2, $D1, $D1
    DB $B2, $B2, $C2, $C2, $C4, $0
_str_364:
    DB $50, $43, $45, $20, $54, $45, $54, $52, $49, $53, $00
_str_365:
    DB $4E, $45, $58, $54, $00
_str_366:
    DB $53, $43, $4F, $52, $45, $00
_str_367:
    DB $4C, $49, $4E, $45, $53, $00
_str_368:
    DB $4C, $45, $56, $45, $4C, $00
_str_477:
    DB $47, $41, $4D, $45, $20, $4F, $56, $45, $52, $21, $00
_str_478:
    DB $50, $52, $45, $53, $53, $20, $52, $55, $4E, $20, $00
_str_556:
    DB $20, $20, $50, $41, $55, $53, $45, $44, $20, $20, $00
_str_662:
    DB $50, $43, $45, $20, $54, $45, $54, $52, $49, $53, $00
_str_663:
    DB $50, $52, $45, $53, $53, $20, $52, $55, $4E, $21, $00
