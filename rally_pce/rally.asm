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
;#CLINE:371
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $0000
;#CLINE:371
    LDA $C4
    STA $72
    LDA $C5
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$FF
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$FF
    STA $72
    LDA $75
    AND #$00
; optimized dead scratch store
    LDA $72
    STA $0002
;#CLINE:371
    LDA $C4
    STA $72
    LDA $C5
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
    STA $74
    LDA $73
    STA $75
    LDA #$FF
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$FF
    STA $72
    LDA $75
    AND #$00
; optimized dead scratch store
    LDA $72
    STA $0003
;#CLINE:371
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA #$02
    STA $0000
    RTS

_word:
;#CLINE:373
    LDA $C6
    STA $72
    LDA $C7
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$FF
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$FF
    STA $72
    LDA $75
    AND #$00
; optimized dead scratch store
    LDA $72
    STA $0002
;#CLINE:373
    LDA $C6
    STA $72
    LDA $C7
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
    STA $74
    LDA $73
    STA $75
    LDA #$FF
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$FF
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    STA $0003
    RTS

_sprite:
;#CLINE:375
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $0000
;#CLINE:375
    LDA $C8
    STA $72
    LDA $C9
    STA $73
    ASL $72
    ROL $73
    ASL $72
    ROL $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$FF
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$FF
    STA $72
    LDA $75
    AND #$00
; optimized dead scratch store
    LDA $72
    STA $0002
;#CLINE:375
    LDA #$7F
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$7F
    STA $0003
;#CLINE:375
    LDA #$02
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$02
    STA $0000
;#CLINE:376
    LDA $CC
    STA $72
    LDA $CD
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$40
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$40
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    CLC
    LDA $72
    ADC #$40
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$FF
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$FF
    STA $72
    LDA $75
    AND #$00
; optimized dead scratch store
    LDA $72
    STA $0002
;#CLINE:376
    LDA $CC
    STA $72
    LDA $CD
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$40
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$40
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    CLC
    LDA $72
    ADC #$40
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$00
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$01
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
; optimized dead scratch store
    LDA $73
    SBC #$01
    BVC _noov_50
    EOR #$80
_noov_50:
    BPL _rel_t_47
    JMP _rel_f_48
_rel_t_47:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_49
_rel_f_48:
    STZ $72
    STZ $73
_rel_end_49:
    LDA $72
    ORA $73
    BNE _skip_53
    JMP _tern_f_51
_skip_53:
    LDA #$01
    STA $72
    LDA #$00
; optimized dead scratch store
    JMP _tern_end_52
_tern_f_51:
    LDA #$00
    STA $72
; optimized redundant immediate load
; optimized dead scratch store
_tern_end_52:
    LDA $72
    STA $0003
;#CLINE:377
    LDA $CA
    STA $72
    LDA $CB
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$20
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$20
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    CLC
    LDA $72
    ADC #$20
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$FF
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$FF
    STA $72
    LDA $75
    AND #$00
; optimized dead scratch store
    LDA $72
    STA $0002
;#CLINE:377
    LDA $CA
    STA $72
    LDA $CB
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$20
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$20
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    CLC
    LDA $72
    ADC #$20
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$00
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$01
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$01
    BVC _noov_57
    EOR #$80
_noov_57:
    BPL _rel_t_54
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
    BNE _skip_60
    JMP _tern_f_58
_skip_60:
    LDA #$01
    STA $72
    LDA #$00
; optimized dead scratch store
    JMP _tern_end_59
_tern_f_58:
    LDA #$00
    STA $72
; optimized redundant immediate load
; optimized dead scratch store
_tern_end_59:
    LDA $72
    STA $0003
;#CLINE:378
    LDA $CE
    STA $72
    LDA $CF
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$FF
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$FF
    STA $72
    LDA $75
    AND #$00
; optimized dead scratch store
    LDA $72
    STA $0002
;#CLINE:378
    LDA #$02
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$02
    STA $0003
;#CLINE:379
    LDA #$80
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$80
    PHA
    LDA #$00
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
; optimized dead scratch store
    LDA $72
    STA $0002
;#CLINE:379
    LDA #$00
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $0003
    RTS

_hide:
;#CLINE:381
    LDA $D2
    STA $72
    LDA $D3
    STA $73
    LDA $72
    STA $C8
    LDA $73
    STA $C9
    LDA #$20
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    SEC
; optimized redundant immediate load
    SBC #$20
    STA $72
    LDA #$00
    SBC #$00
    STA $73
    LDA $72
    STA $CA
    LDA $73
    STA $CB
    LDA #$20
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    SEC
; optimized redundant immediate load
    SBC #$20
    STA $72
    LDA #$00
    SBC #$00
    STA $73
    LDA $72
    STA $CC
    LDA $73
    STA $CD
    LDA #$00
; optimized dead scratch store
    LDA #$02
; optimized dead scratch store
    LDA #$00
    STA $CE
    LDA #$02
    STA $CF
    LDA #$00
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $D0
; optimized redundant immediate load
    STA $D1
    JSR _sprite
    LDA $76
    STA $72
    LDA $77
    STA $73
    RTS

_hide_all:
;#CLINE:383
;#CLINE:383
    LDA #$00
    STA $72
    LDA #$7F
    STA $73
    LDA #$00
    STA $C4
    LDA #$7F
    STA $C5
    JSR _vram_at
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:384
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $D4
; optimized redundant immediate load
    STA $D5
_for_cond_61:
    LDA $D4
    STA $72
    LDA $D5
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$00
    LDX $74
    STX $72
    STA $74
    LDA #$01
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$01
    BVC _noov_68
    EOR #$80
_noov_68:
    BMI _rel_t_65
    JMP _rel_f_66
_rel_t_65:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_67
_rel_f_66:
    STZ $72
    STZ $73
_rel_end_67:
    LDA $72
    ORA $73
    BNE _skip_69
    JMP _for_end_64
_skip_69:
    JMP _for_body_63
_for_step_62:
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
    JMP _for_cond_61
_for_body_63:
;#CLINE:384
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $0002
;#CLINE:384
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $0003
    JMP _for_step_62
_for_end_64:
    RTS

_note:
;#CLINE:387
    LDA $D6
    STA $72
    LDA $D7
; optimized dead scratch store
    LDA $72
    STA $0800
;#CLINE:388
    LDA $D8
    STA $72
    LDA $D9
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_70
    LDA $73
    CMP $75
    BNE _cmp_f_70
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_71
_cmp_f_70:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_71:
    LDA $72
    ORA $73
    BNE _skip_74
    JMP _else_72
_skip_74:
;#CLINE:388
    LDA #$00
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $0804
    JMP _endif_73
_else_72:
;#CLINE:389
    LDA $D8
    STA $72
    LDA $D9
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$FF
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$FF
    STA $72
    LDA $75
    AND #$00
; optimized dead scratch store
    LDA $72
    STA $0802
;#CLINE:389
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
    STA $74
    LDA $73
    STA $75
    LDA #$0F
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$0F
    STA $72
    LDA $75
    AND #$00
; optimized dead scratch store
    LDA $72
    STA $0803
;#CLINE:389
    LDA #$80
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$80
    PHA
    LDA #$00
    PHA
    LDA $DA
    STA $72
    LDA $DB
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
_endif_73:
    RTS

_sound:
;#CLINE:392
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $BA
    LDA #$00
    STA $BB
;#CLINE:392
    LDA #$A0
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$A0
    STA $BC
    LDA #$00
    STA $BD
;#CLINE:392
    LDA #$0C
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    SEC
; optimized redundant immediate load
    SBC #$0C
    STA $72
    LDA #$00
    SBC #$00
    STA $73
    LDA $72
    STA $BE
    LDA $73
    STA $BF
;#CLINE:393
    LDA $DC
    STA $72
    LDA $DD
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$01
    CMP $74
    BNE _cmp_f_75
    LDA $73
    CMP $75
    BNE _cmp_f_75
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_76
_cmp_f_75:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_76:
    LDA $72
    ORA $73
    BNE _skip_79
    JMP _else_77
_skip_79:
;#CLINE:393
    LDA #$10
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$10
    STA $BA
    LDA #$00
    STA $BB
;#CLINE:393
    LDA #$18
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$18
    STA $BC
    LDA #$01
    STA $BD
;#CLINE:393
    LDA #$0C
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    SEC
; optimized redundant immediate load
    SBC #$0C
    STA $72
    LDA #$00
    SBC #$00
    STA $73
    LDA $72
    STA $BE
    LDA $73
    STA $BF
_else_77:
;#CLINE:394
    LDA $DC
    STA $72
    LDA $DD
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$02
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$02
    CMP $74
    BNE _cmp_f_80
    LDA $73
    CMP $75
    BNE _cmp_f_80
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_81
_cmp_f_80:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_81:
    LDA $72
    ORA $73
    BNE _skip_84
    JMP _else_82
_skip_84:
;#CLINE:394
    LDA #$16
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$16
    STA $BA
    LDA #$00
    STA $BB
;#CLINE:394
    LDA #$50
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$50
    STA $BC
    LDA #$00
    STA $BD
;#CLINE:394
    LDA #$18
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$18
    STA $BE
    LDA #$00
    STA $BF
_else_82:
;#CLINE:395
    LDA $DC
    STA $72
    LDA $DD
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$03
    CMP $74
    BNE _cmp_f_85
    LDA $73
    CMP $75
    BNE _cmp_f_85
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_86
_cmp_f_85:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_86:
    LDA $72
    ORA $73
    BNE _skip_89
    JMP _else_87
_skip_89:
;#CLINE:395
    LDA #$14
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$14
    STA $BA
    LDA #$00
    STA $BB
;#CLINE:395
    LDA #$90
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$90
    STA $BC
    LDA #$01
    STA $BD
;#CLINE:395
    LDA #$10
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    SEC
; optimized redundant immediate load
    SBC #$10
    STA $72
    LDA #$00
    SBC #$00
    STA $73
    LDA $72
    STA $BE
    LDA $73
    STA $BF
_else_87:
;#CLINE:396
    LDA $DC
    STA $72
    LDA $DD
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$04
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$04
    CMP $74
    BNE _cmp_f_90
    LDA $73
    CMP $75
    BNE _cmp_f_90
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_91
_cmp_f_90:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_91:
    LDA $72
    ORA $73
    BNE _skip_94
    JMP _else_92
_skip_94:
;#CLINE:396
    LDA #$0C
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0C
    STA $BA
    LDA #$00
    STA $BB
;#CLINE:396
    LDA #$C8
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$C8
    STA $BC
    LDA #$00
    STA $BD
;#CLINE:396
    LDA #$0C
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0C
    STA $BE
    LDA #$00
    STA $BF
_else_92:
;#CLINE:397
    LDA $DC
    STA $72
    LDA $DD
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$05
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$05
    CMP $74
    BNE _cmp_f_95
    LDA $73
    CMP $75
    BNE _cmp_f_95
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_96
_cmp_f_95:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_96:
    LDA $72
    ORA $73
    BNE _skip_99
    JMP _else_97
_skip_99:
;#CLINE:397
    LDA #$1E
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$1E
    STA $BA
    LDA #$00
    STA $BB
;#CLINE:397
    LDA #$8A
; optimized dead scratch store
    LDA #$02
; optimized dead scratch store
    LDA #$8A
    STA $BC
    LDA #$02
    STA $BD
;#CLINE:397
    LDA #$12
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    SEC
; optimized redundant immediate load
    SBC #$12
    STA $72
    LDA #$00
    SBC #$00
    STA $73
    LDA $72
    STA $BE
    LDA $73
    STA $BF
_else_97:
;#CLINE:398
    LDA $DC
    STA $72
    LDA $DD
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$02
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$02
    CMP $74
    BNE _cmp_f_100
    LDA $73
    CMP $75
    BNE _cmp_f_100
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_101
_cmp_f_100:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_101:
    LDA $72
    ORA $73
    BEQ _skip_104
    JMP _or_true_102
_skip_104:
    LDA $DC
    STA $72
    LDA $DD
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$04
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$04
    CMP $74
    BNE _cmp_f_105
    LDA $73
    CMP $75
    BNE _cmp_f_105
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_106
_cmp_f_105:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_106:
    LDA $72
    ORA $73
    BEQ _skip_107
    JMP _or_true_102
_skip_107:
    STZ $72
    STZ $73
    JMP _or_end_103
_or_true_102:
    LDA #$01
    STA $72
    STZ $73
_or_end_103:
    LDA $72
    ORA $73
    BNE _skip_110
    JMP _else_108
_skip_110:
;#CLINE:398
    LDA $DC
    STA $72
    LDA $DD
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$02
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$02
    CMP $74
    BNE _cmp_f_111
    LDA $73
    CMP $75
    BNE _cmp_f_111
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_112
_cmp_f_111:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_112:
    LDA $72
    ORA $73
    BNE _skip_115
    JMP _tern_f_113
_skip_115:
    LDA #$16
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_114
_tern_f_113:
    LDA #$0C
    STA $72
    LDA #$00
    STA $73
_tern_end_114:
    LDA $72
    STA $C0
    LDA $73
    STA $C1
;#CLINE:398
    LDA #$05
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$05
    STA $0800
;#CLINE:398
    LDA #$92
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$92
    STA $0807
;#CLINE:398
    LDA #$9A
    STA $72
    LDA #$00
    STA $73
    LDA #$9A
    STA $0804
_else_108:
    RTS

_init_audio:
;#CLINE:401
;#CLINE:402
    LDA #$FF
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$FF
    STA $0801
;#CLINE:403
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $DE
; optimized redundant immediate load
    STA $DF
_for_cond_116:
    LDA $DE
    STA $72
    LDA $DF
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$04
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$04
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$04
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_123
    EOR #$80
_noov_123:
    BMI _rel_t_120
    JMP _rel_f_121
_rel_t_120:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_122
_rel_f_121:
    STZ $72
    STZ $73
_rel_end_122:
    LDA $72
    ORA $73
    BNE _skip_124
    JMP _for_end_119
_skip_124:
    JMP _for_body_118
_for_step_117:
    LDA $DE
    STA $72
    LDA $DF
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $DE
    LDA $73
    STA $DF
    JMP _for_cond_116
_for_body_118:
;#CLINE:404
    LDA $DE
    STA $72
    LDA $DF
; optimized dead scratch store
    LDA $72
    STA $0800
;#CLINE:404
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $0804
;#CLINE:404
    LDA $DE
    STA $72
    LDA $DF
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$01
    CMP $74
    BNE _cmp_f_125
    LDA $73
    CMP $75
    BNE _cmp_f_125
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_126
_cmp_f_125:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_126:
    LDA $72
    ORA $73
    BNE _skip_129
    JMP _tern_f_127
_skip_129:
    LDA #$FD
    STA $72
    LDA #$00
; optimized dead scratch store
    JMP _tern_end_128
_tern_f_127:
    LDA $DE
    STA $72
    LDA $DF
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$03
    CMP $74
    BNE _cmp_f_130
    LDA $73
    CMP $75
    BNE _cmp_f_130
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_131
_cmp_f_130:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_131:
    LDA $72
    ORA $73
    BNE _skip_134
    JMP _tern_f_132
_skip_134:
    LDA #$BF
    STA $72
    LDA #$00
; optimized dead scratch store
    JMP _tern_end_133
_tern_f_132:
    LDA #$FF
    STA $72
    LDA #$00
; optimized dead scratch store
_tern_end_133:
_tern_end_128:
    LDA $72
    STA $0805
;#CLINE:405
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $E0
; optimized redundant immediate load
    STA $E1
_for_cond_135:
    LDA $E0
    STA $72
    LDA $E1
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$20
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$20
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$20
; optimized dead scratch store
    LDA $73
    SBC #$00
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
    BNE _skip_143
    JMP _for_end_138
_skip_143:
    JMP _for_body_137
_for_step_136:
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
    JMP _for_cond_135
_for_body_137:
;#CLINE:406
    LDA $DE
    STA $72
    LDA $DF
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$01
    CMP $74
    BNE _cmp_f_144
    LDA $73
    CMP $75
    BNE _cmp_f_144
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_145
_cmp_f_144:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_145:
    LDA $72
    ORA $73
    BNE _skip_148
    JMP _else_146
_skip_148:
;#CLINE:406
    LDA $E0
    STA $72
    LDA $E1
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$0C
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0C
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$0C
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_152
    EOR #$80
_noov_152:
    BMI _rel_t_149
    JMP _rel_f_150
_rel_t_149:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_151
_rel_f_150:
    STZ $72
    STZ $73
_rel_end_151:
    LDA $72
    ORA $73
    BNE _skip_155
    JMP _tern_f_153
_skip_155:
    LDA #$1A
    STA $72
    LDA #$00
; optimized dead scratch store
    JMP _tern_end_154
_tern_f_153:
    LDA #$07
    STA $72
    LDA #$00
; optimized dead scratch store
_tern_end_154:
    LDA $72
    STA $0806
    JMP _endif_147
_else_146:
;#CLINE:407
    LDA $DE
    STA $72
    LDA $DF
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$02
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$02
    CMP $74
    BNE _cmp_f_156
    LDA $73
    CMP $75
    BNE _cmp_f_156
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_157
_cmp_f_156:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_157:
    LDA $72
    ORA $73
    BNE _skip_160
    JMP _else_158
_skip_160:
;#CLINE:407
    LDA $E0
    STA $72
    LDA $E1
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$10
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$10
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$10
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_164
    EOR #$80
_noov_164:
    BMI _rel_t_161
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
    JMP _tern_f_165
_skip_167:
    LDA $E0
    STA $72
    LDA $E1
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$02
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$02
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    JMP _tern_end_166
_tern_f_165:
    LDA #$3E
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$3E
    PHA
    LDA #$00
    PHA
    LDA $E0
    STA $72
    LDA $E1
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$02
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$02
    LDX $74
    STX $72
    STA $74
    LDA #$00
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
; optimized dead scratch store
_tern_end_166:
    LDA $72
    STA $0806
    JMP _endif_159
_else_158:
;#CLINE:408
    LDA $E0
    STA $72
    LDA $E1
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$10
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$10
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$10
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_171
    EOR #$80
_noov_171:
    BMI _rel_t_168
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
    JMP _tern_f_172
_skip_174:
    LDA #$18
    STA $72
    LDA #$00
; optimized dead scratch store
    JMP _tern_end_173
_tern_f_172:
    LDA #$07
    STA $72
    LDA #$00
; optimized dead scratch store
_tern_end_173:
    LDA $72
    STA $0806
_endif_159:
_endif_147:
    JMP _for_step_136
_for_end_138:
    JMP _for_step_117
_for_end_119:
;#CLINE:411
    LDA #$04
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$04
    STA $0800
;#CLINE:411
    LDA #$CC
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$CC
    STA $0805
;#CLINE:411
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $0804
;#CLINE:411
    LDA #$9F
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$9F
    STA $0807
;#CLINE:412
    LDA #$05
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$05
    STA $0800
;#CLINE:412
    LDA #$FF
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$FF
    STA $0805
;#CLINE:412
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $0804
;#CLINE:412
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $0807
;#CLINE:413
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $B8
; optimized redundant immediate load
    STA $B9
;#CLINE:413
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $B4
; optimized redundant immediate load
    STA $B5
;#CLINE:413
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $B6
; optimized redundant immediate load
    STA $B7
;#CLINE:413
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $B2
; optimized redundant immediate load
    STA $B3
;#CLINE:413
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $BA
; optimized redundant immediate load
    STA $BB
;#CLINE:413
; optimized redundant immediate load
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $C0
; optimized redundant immediate load
    STA $C1
    RTS

_audio_update:
;#CLINE:416
;#CLINE:417
    LDA $BA
    STA $72
    LDA $BB
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_178
    EOR #$80
_noov_178:
    BMI _rel_f_176
    ORA $78
    BNE _rel_t_175
    JMP _rel_f_176
_rel_t_175:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_177
_rel_f_176:
    STZ $72
    STZ $73
_rel_end_177:
    LDA $72
    ORA $73
    BNE _skip_181
    JMP _else_179
_skip_181:
;#CLINE:418
    LDA $BE
    STA $72
    LDA $BF
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $BC
    STA $72
    LDA $BD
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
    STA $BC
    LDA $73
    STA $BD
;#CLINE:418
    LDA $BC
    STA $72
    LDA $BD
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$28
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$28
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$28
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_185
    EOR #$80
_noov_185:
    BMI _rel_t_182
    JMP _rel_f_183
_rel_t_182:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_184
_rel_f_183:
    STZ $72
    STZ $73
_rel_end_184:
    LDA $72
    ORA $73
    BNE _skip_188
    JMP _else_186
_skip_188:
;#CLINE:418
    LDA #$28
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$28
    STA $BC
    LDA #$00
    STA $BD
_else_186:
;#CLINE:419
    LDA $BA
    STA $72
    LDA $BB
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$10
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$10
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    CLC
    LDA $72
    ADC #$10
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $E8
    LDA $73
    STA $E9
;#CLINE:419
    LDA $E8
    STA $72
    LDA $E9
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$1D
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$1D
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$1D
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_192
    EOR #$80
_noov_192:
    BMI _rel_f_190
    ORA $78
    BNE _rel_t_189
    JMP _rel_f_190
_rel_t_189:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_191
_rel_f_190:
    STZ $72
    STZ $73
_rel_end_191:
    LDA $72
    ORA $73
    BNE _skip_195
    JMP _else_193
_skip_195:
;#CLINE:419
    LDA #$1D
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$1D
    STA $E8
    LDA #$00
    STA $E9
_else_193:
;#CLINE:420
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $D6
; optimized redundant immediate load
    STA $D7
    LDA $BC
    STA $72
    LDA $BD
    STA $73
    LDA $72
    STA $D8
    LDA $73
    STA $D9
    LDA $E8
    STA $72
    LDA $E9
    STA $73
    LDA $72
    STA $DA
    LDA $73
    STA $DB
    JSR _note
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:420
    LDA $BA
    STA $72
    LDA $BB
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $BA
    LDA $73
    STA $BB
;#CLINE:421
    LDA $BA
    STA $72
    LDA $BB
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_196
    LDA $73
    CMP $75
    BNE _cmp_f_196
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_197
_cmp_f_196:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_197:
    LDA $72
    ORA $73
    BNE _skip_200
    JMP _else_198
_skip_200:
;#CLINE:421
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $0800
;#CLINE:421
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $0804
_else_198:
_else_179:
;#CLINE:423
    LDA $C0
    STA $72
    LDA $C1
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_204
    EOR #$80
_noov_204:
    BMI _rel_f_202
    ORA $78
    BNE _rel_t_201
    JMP _rel_f_202
_rel_t_201:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_203
_rel_f_202:
    STZ $72
    STZ $73
_rel_end_203:
    LDA $72
    ORA $73
    BNE _skip_207
    JMP _else_205
_skip_207:
;#CLINE:424
    LDA $C0
    STA $72
    LDA $C1
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $C0
    LDA $73
    STA $C1
;#CLINE:424
    LDA #$05
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$05
    STA $0800
;#CLINE:425
    LDA $C0
    STA $72
    LDA $C1
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$0C
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0C
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    CLC
    LDA $72
    ADC #$0C
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $E8
    LDA $73
    STA $E9
;#CLINE:425
    LDA $E8
    STA $72
    LDA $E9
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$1C
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$1C
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$1C
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_211
    EOR #$80
_noov_211:
    BMI _rel_f_209
    ORA $78
    BNE _rel_t_208
    JMP _rel_f_209
_rel_t_208:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_210
_rel_f_209:
    STZ $72
    STZ $73
_rel_end_210:
    LDA $72
    ORA $73
    BNE _skip_214
    JMP _else_212
_skip_214:
;#CLINE:425
    LDA #$1C
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$1C
    STA $E8
    LDA #$00
    STA $E9
_else_212:
;#CLINE:426
    LDA $C0
    STA $72
    LDA $C1
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_218
    EOR #$80
_noov_218:
    BMI _rel_f_216
    ORA $78
    BNE _rel_t_215
    JMP _rel_f_216
_rel_t_215:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_217
_rel_f_216:
    STZ $72
    STZ $73
_rel_end_217:
    LDA $72
    ORA $73
    BNE _skip_221
    JMP _tern_f_219
_skip_221:
    LDA #$80
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$80
    PHA
    LDA #$00
    PHA
    LDA $E8
    STA $72
    LDA $E9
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
; optimized dead scratch store
    JMP _tern_end_220
_tern_f_219:
    LDA #$00
    STA $72
; optimized redundant immediate load
; optimized dead scratch store
_tern_end_220:
    LDA $72
    STA $0804
_else_205:
;#CLINE:428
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
;#CLINE:429
    LDA $B2
    STA $72
    LDA $B3
    STA $73
    LDA $72
    ORA $73
    BNE _skip_224
    JMP _not_z_222
_skip_224:
    STZ $72
    STZ $73
    JMP _not_end_223
_not_z_222:
    LDA #$01
    STA $72
    STZ $73
_not_end_223:
    LDA $72
    ORA $73
    BNE _skip_227
    JMP _else_225
_skip_227:
;#CLINE:430
    LDA $B6
    STA $72
    LDA $B7
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$01
    CMP $74
    BNE _cmp_f_228
    LDA $73
    CMP $75
    BNE _cmp_f_228
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_229
_cmp_f_228:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_229:
    LDA $72
    ORA $73
    BNE _skip_232
    JMP _else_230
_skip_232:
;#CLINE:431
    LDA $B8
    STA $72
    LDA $B9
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
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    PLA
    STA $75
    PLA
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
    STA $E2
    LDA $73
    STA $E3
;#CLINE:432
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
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
    LDA #<(_const_music_lead_42+0)
    ADC $7A
    STA $70
    LDA #>(_const_music_lead_42+0)
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $E6
    LDA $73
    STA $E7
;#CLINE:432
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $D6
    LDA #$00
    STA $D7
    LDA $E6
    STA $72
    LDA $E7
    STA $73
    LDA $72
    STA $D8
    LDA $73
    STA $D9
    LDA #$1A
    STA $72
    LDA #$00
    STA $73
    LDA #$1A
    STA $DA
    LDA #$00
    STA $DB
    JSR _note
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:433
    LDA $B8
    STA $72
    LDA $B9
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
    PHA
    LDA $73
    PHA
    LDA $B4
    STA $72
    LDA $B5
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
;#CLINE:434
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$03
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_233
    LDA $73
    CMP $75
    BNE _cmp_f_233
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_234
_cmp_f_233:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_234:
    LDA $72
    ORA $73
    BNE _skip_237
    JMP _else_235
_skip_237:
;#CLINE:434
    LDA #$02
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$02
    STA $D6
    LDA #$00
    STA $D7
; optimized dead scratch store
; optimized dead scratch store
; optimized redundant immediate load
    PHA
; optimized redundant immediate load
    PHA
    LDA $E4
    STA $72
    LDA $E5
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
    LDA #<(_const_music_bass_43+0)
    ADC $7A
    STA $70
    LDA #>(_const_music_bass_43+0)
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $D8
    LDA $73
    STA $D9
    LDA #$18
    STA $72
    LDA #$00
    STA $73
    LDA #$18
    STA $DA
    LDA #$00
    STA $DB
    JSR _note
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
_else_235:
;#CLINE:435
    LDA $E4
    STA $72
    LDA $E5
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$03
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$03
    STA $72
    LDA $75
    AND #$00
    STA $73
    PLA
    STA $75
    PLA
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
    STA $E2
    LDA $73
    STA $E3
;#CLINE:436
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$03
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$03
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
    JMP _else_240
_skip_242:
;#CLINE:436
    LDA $E4
    STA $72
    LDA $E5
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$03
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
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
_else_240:
;#CLINE:437
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$03
    STA $D6
    LDA #$00
    STA $D7
; optimized dead scratch store
; optimized dead scratch store
; optimized redundant immediate load
    PHA
; optimized redundant immediate load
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
    LDA #<(_const_music_chords_44+0)
    ADC $7A
    STA $70
    LDA #>(_const_music_chords_44+0)
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $D8
    LDA $73
    STA $D9
    LDA #$15
    STA $72
    LDA #$00
    STA $73
    LDA #$15
    STA $DA
    LDA #$00
    STA $DB
    JSR _note
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:438
    LDA #$04
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$04
    STA $0800
;#CLINE:439
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$07
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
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
    LDA #$87
    STA $72
    LDA #$00
; optimized dead scratch store
    JMP _tern_end_246
_tern_f_245:
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$07
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$04
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$04
    CMP $74
    BNE _cmp_f_248
    LDA $73
    CMP $75
    BNE _cmp_f_248
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_249
_cmp_f_248:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_249:
    LDA $72
    ORA $73
    BNE _skip_252
    JMP _tern_f_250
_skip_252:
    LDA #$91
    STA $72
    LDA #$00
; optimized dead scratch store
    JMP _tern_end_251
_tern_f_250:
    LDA #$9F
    STA $72
    LDA #$00
; optimized dead scratch store
_tern_end_251:
_tern_end_246:
    LDA $72
    STA $0807
;#CLINE:440
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$03
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_253
    LDA $73
    CMP $75
    BNE _cmp_f_253
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_254
_cmp_f_253:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_254:
    LDA $72
    ORA $73
    BNE _skip_257
    JMP _tern_f_255
_skip_257:
    LDA #$17
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_256
_tern_f_255:
    LDA #$11
    STA $72
    LDA #$00
    STA $73
_tern_end_256:
    LDA $72
    STA $E8
    LDA $73
    STA $E9
;#CLINE:441
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$1F
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$1F
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$1C
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$1C
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$1C
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_261
    EOR #$80
_noov_261:
    BPL _rel_t_258
    JMP _rel_f_259
_rel_t_258:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_260
_rel_f_259:
    STZ $72
    STZ $73
_rel_end_260:
    LDA $72
    ORA $73
    BNE _skip_264
    JMP _else_262
_skip_264:
;#CLINE:441
    LDA #$15
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$15
    STA $E8
    LDA #$00
    STA $E9
_else_262:
;#CLINE:442
    LDA #$80
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$80
    PHA
    LDA #$00
    PHA
    LDA $E8
    STA $72
    LDA $E9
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
; optimized dead scratch store
    LDA $72
    STA $0804
_else_230:
;#CLINE:444
    LDA $B6
    STA $72
    LDA $B7
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$03
    CMP $74
    BNE _cmp_f_265
    LDA $73
    CMP $75
    BNE _cmp_f_265
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_266
_cmp_f_265:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_266:
    LDA $72
    ORA $73
    BNE _skip_269
    JMP _else_267
_skip_269:
;#CLINE:444
    LDA #$04
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$04
    STA $0800
;#CLINE:444
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $0804
_else_267:
;#CLINE:445
    LDA $B6
    STA $72
    LDA $B7
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$06
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$06
    CMP $74
    BNE _cmp_f_270
    LDA $73
    CMP $75
    BNE _cmp_f_270
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_271
_cmp_f_270:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_271:
    LDA $72
    ORA $73
    BNE _skip_274
    JMP _and_false_272
_skip_274:
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $B8
    STA $72
    LDA $B9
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
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    PLA
    STA $75
    PLA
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
    LDA #<(_const_music_lead_42+0)
    ADC $7A
    STA $70
    LDA #>(_const_music_lead_42+0)
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_278
    EOR #$80
_noov_278:
    BMI _rel_f_276
    ORA $78
    BNE _rel_t_275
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
    JMP _and_false_272
_skip_279:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_273
_and_false_272:
    STZ $72
    STZ $73
_and_end_273:
    LDA $72
    ORA $73
    BNE _skip_282
    JMP _else_280
_skip_282:
;#CLINE:445
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $0800
;#CLINE:445
    LDA #$97
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$97
    STA $0804
_else_280:
;#CLINE:446
    LDA $B6
    STA $72
    LDA $B7
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$08
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$08
    CMP $74
    BNE _cmp_f_283
    LDA $73
    CMP $75
    BNE _cmp_f_283
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_284
_cmp_f_283:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_284:
    LDA $72
    ORA $73
    BNE _skip_287
    JMP _else_285
_skip_287:
;#CLINE:446
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$03
    STA $0800
;#CLINE:446
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $0804
_else_285:
_else_225:
;#CLINE:448
    LDA $B6
    STA $72
    LDA $B7
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$0A
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0A
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$0A
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_291
    EOR #$80
_noov_291:
    BPL _rel_t_288
    JMP _rel_f_289
_rel_t_288:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_290
_rel_f_289:
    STZ $72
    STZ $73
_rel_end_290:
    LDA $72
    ORA $73
    BNE _skip_294
    JMP _else_292
_skip_294:
;#CLINE:448
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $B6
; optimized redundant immediate load
    STA $B7
;#CLINE:448
    LDA $B4
    STA $72
    LDA $B5
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$7F
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$7F
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    STA $B4
    LDA $73
    STA $B5
_else_292:
    RTS

_toggle_music:
;#CLINE:451
;#CLINE:451
    LDA $B2
    STA $72
    LDA $B3
    STA $73
    LDA $72
    ORA $73
    BNE _skip_297
    JMP _not_z_295
_skip_297:
    STZ $72
    STZ $73
    JMP _not_end_296
_not_z_295:
    LDA #$01
    STA $72
    STZ $73
_not_end_296:
    LDA $72
    STA $B2
    LDA $73
    STA $B3
;#CLINE:452
    LDA $B2
    STA $72
    LDA $B3
    STA $73
    LDA $72
    ORA $73
    BNE _skip_300
    JMP _else_298
_skip_300:
;#CLINE:452
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $EA
    LDA #$00
    STA $EB
_for_cond_301:
    LDA $EA
    STA $72
    LDA $EB
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$05
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$05
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$05
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_308
    EOR #$80
_noov_308:
    BMI _rel_t_305
    JMP _rel_f_306
_rel_t_305:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_307
_rel_f_306:
    STZ $72
    STZ $73
_rel_end_307:
    LDA $72
    ORA $73
    BNE _skip_309
    JMP _for_end_304
_skip_309:
    JMP _for_body_303
_for_step_302:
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
    JMP _for_cond_301
_for_body_303:
;#CLINE:452
    LDA $EA
    STA $72
    LDA $EB
; optimized dead scratch store
    LDA $72
    STA $0800
;#CLINE:452
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $0804
    JMP _for_step_302
_for_end_304:
_else_298:
;#CLINE:453
    LDA #$00
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $B6
; optimized redundant immediate load
    STA $B7
    RTS

_init_video:
;#CLINE:456
    JSR _disp_off
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:456
    JSR _load_default_font
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:457
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $60
; optimized redundant immediate load
    STA $61
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $62
; optimized redundant immediate load
    STA $63
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $64
; optimized redundant immediate load
    STA $65
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA #$01
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:457
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $60
    LDA #$00
    STA $61
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $62
    LDA #$00
    STA $63
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $64
    LDA #$00
    STA $65
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA #$07
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:458
    LDA #$11
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$11
    STA $60
    LDA #$00
    STA $61
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $62
; optimized redundant immediate load
    STA $63
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$03
    STA $64
    LDA #$00
    STA $65
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    LDA #$06
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:458
    LDA #$12
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$12
    STA $60
    LDA #$00
    STA $61
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $62
; optimized redundant immediate load
    STA $63
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $64
    LDA #$00
    STA $65
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA #$03
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:458
    LDA #$13
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$13
    STA $60
    LDA #$00
    STA $61
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $62
; optimized redundant immediate load
    STA $63
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $64
    LDA #$00
    STA $65
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA #$07
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:459
    LDA #$21
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$21
    STA $60
    LDA #$00
    STA $61
    LDA #$04
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$04
    STA $62
    LDA #$00
    STA $63
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $64
    LDA #$00
    STA $65
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA #$05
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:459
    LDA #$22
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$22
    STA $60
    LDA #$00
    STA $61
    LDA #$02
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$02
    STA $62
    LDA #$00
    STA $63
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $64
; optimized redundant immediate load
    STA $65
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA #$03
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:459
    LDA #$23
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$23
    STA $60
    LDA #$00
    STA $61
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $62
    LDA #$00
    STA $63
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$03
    STA $64
    LDA #$00
    STA $65
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA #$07
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:460
    LDA #$31
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$31
    STA $60
    LDA #$00
    STA $61
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $62
; optimized redundant immediate load
    STA $63
    LDA #$04
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$04
    STA $64
    LDA #$00
    STA $65
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA #$02
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:460
    LDA #$32
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$32
    STA $60
    LDA #$00
    STA $61
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $62
; optimized redundant immediate load
    STA $63
    LDA #$02
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$02
    STA $64
    LDA #$00
    STA $65
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA #$01
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:460
    LDA #$33
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$33
    STA $60
    LDA #$00
    STA $61
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$03
    STA $62
    LDA #$00
    STA $63
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $64
    LDA #$00
    STA $65
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA #$04
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:461
    LDA #$01
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $60
; optimized redundant immediate load
    STA $61
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $62
    LDA #$00
    STA $63
    LDA #$06
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$06
    STA $64
    LDA #$00
    STA $65
; optimized redundant immediate load
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $66
; optimized redundant immediate load
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:461
    LDA #$02
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$02
    STA $60
    LDA #$01
    STA $61
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $62
; optimized redundant immediate load
    STA $63
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $64
    LDA #$00
    STA $65
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA #$03
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:461
    LDA #$03
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$03
    STA $60
    LDA #$01
    STA $61
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $62
    LDA #$00
    STA $63
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $64
    LDA #$00
    STA $65
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA #$07
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:462
    LDA #$11
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$11
    STA $60
    LDA #$01
    STA $61
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $62
    LDA #$00
    STA $63
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $64
; optimized redundant immediate load
    STA $65
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA #$01
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:462
    LDA #$12
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$12
    STA $60
    LDA #$01
    STA $61
; optimized redundant immediate load
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $62
    LDA #$00
    STA $63
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $64
; optimized redundant immediate load
    STA $65
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA #$02
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:462
    LDA #$13
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$13
    STA $60
    LDA #$01
    STA $61
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $62
    LDA #$00
    STA $63
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $64
    LDA #$00
    STA $65
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA #$07
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:463
    LDA #$21
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$21
    STA $60
    LDA #$01
    STA $61
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $62
    LDA #$00
    STA $63
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$03
    STA $64
    LDA #$00
    STA $65
; optimized redundant immediate load
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $66
; optimized redundant immediate load
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:463
    LDA #$22
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$22
    STA $60
    LDA #$01
    STA $61
    LDA #$02
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$02
    STA $62
    LDA #$00
    STA $63
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $64
; optimized redundant immediate load
    STA $65
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA #$01
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:463
    LDA #$23
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$23
    STA $60
    LDA #$01
    STA $61
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $62
    LDA #$00
    STA $63
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $64
    LDA #$00
    STA $65
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA #$07
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:464
    LDA #$31
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$31
    STA $60
    LDA #$01
    STA $61
; optimized redundant immediate load
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $62
    LDA #$00
    STA $63
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$03
    STA $64
    LDA #$00
    STA $65
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA #$07
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:464
    LDA #$32
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$32
    STA $60
    LDA #$01
    STA $61
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $62
; optimized redundant immediate load
    STA $63
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $64
; optimized redundant immediate load
    STA $65
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA #$02
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:464
    LDA #$33
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$33
    STA $60
    LDA #$01
    STA $61
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $62
    LDA #$00
    STA $63
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $64
    LDA #$00
    STA $65
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA #$07
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:465
    LDA #$41
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$41
    STA $60
    LDA #$01
    STA $61
    LDA #$04
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$04
    STA $62
    LDA #$00
    STA $63
    LDA #$04
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$04
    STA $64
    LDA #$00
    STA $65
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA #$05
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:465
    LDA #$42
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$42
    STA $60
    LDA #$01
    STA $61
    LDA #$02
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$02
    STA $62
    LDA #$00
    STA $63
    LDA #$02
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$02
    STA $64
    LDA #$00
    STA $65
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA #$03
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:465
    LDA #$43
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$43
    STA $60
    LDA #$01
    STA $61
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $62
    LDA #$00
    STA $63
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $64
    LDA #$00
    STA $65
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA #$07
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:466
    LDA #$51
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$51
    STA $60
    LDA #$01
    STA $61
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $62
; optimized redundant immediate load
    STA $63
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $64
; optimized redundant immediate load
    STA $65
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA #$01
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:466
    LDA #$52
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$52
    STA $60
    LDA #$01
    STA $61
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $62
; optimized redundant immediate load
    STA $63
    LDA #$06
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$06
    STA $64
    LDA #$00
    STA $65
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA #$07
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:466
    LDA #$53
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$53
    STA $60
    LDA #$01
    STA $61
; optimized redundant immediate load
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $62
    LDA #$00
    STA $63
    LDA #$02
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$02
    STA $64
    LDA #$00
    STA $65
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA #$03
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:467
    LDA #$63
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$63
    STA $60
    LDA #$01
    STA $61
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $62
    LDA #$00
    STA $63
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $64
    LDA #$00
    STA $65
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA #$07
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:467
    LDA #$73
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$73
    STA $60
    LDA #$01
    STA $61
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $62
    LDA #$00
    STA $63
    LDA #$06
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$06
    STA $64
    LDA #$00
    STA $65
; optimized redundant immediate load
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $66
; optimized redundant immediate load
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:467
    LDA #$83
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$83
    STA $60
    LDA #$01
    STA $61
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $62
; optimized redundant immediate load
    STA $63
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $64
    LDA #$00
    STA $65
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA #$04
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:467
    LDA #$93
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$93
    STA $60
    LDA #$01
    STA $61
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $62
    LDA #$00
    STA $63
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $64
; optimized redundant immediate load
    STA $65
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA #$01
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:468
    LDA #$A1
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$A1
    STA $60
    LDA #$01
    STA $61
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $62
; optimized redundant immediate load
    STA $63
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $64
; optimized redundant immediate load
    STA $65
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA #$01
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:468
    LDA #$A3
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$A3
    STA $60
    LDA #$01
    STA $61
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $62
    LDA #$00
    STA $63
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $64
    LDA #$00
    STA $65
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA #$07
    STA $66
    LDA #$00
    STA $67
    JSR _set_color_rgb
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:469
    LDA #$00
; optimized dead scratch store
    LDA #$18
; optimized dead scratch store
    LDA #$00
    STA $60
    LDA #$18
    STA $61
    LDA #<_const_tile_0_4
    STA $72
    LDA #>_const_tile_0_4
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    LDA #$10
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:469
    LDA #$10
; optimized dead scratch store
    LDA #$18
; optimized dead scratch store
    LDA #$10
    STA $60
    LDA #$18
    STA $61
    LDA #<_const_tile_1_5
    STA $72
    LDA #>_const_tile_1_5
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    LDA #$10
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:469
    LDA #$20
; optimized dead scratch store
    LDA #$18
; optimized dead scratch store
    LDA #$20
    STA $60
    LDA #$18
    STA $61
    LDA #<_const_tile_2_6
    STA $72
    LDA #>_const_tile_2_6
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    LDA #$10
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:469
    LDA #$30
; optimized dead scratch store
    LDA #$18
; optimized dead scratch store
    LDA #$30
    STA $60
    LDA #$18
    STA $61
    LDA #<_const_tile_3_7
    STA $72
    LDA #>_const_tile_3_7
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    LDA #$10
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:470
    LDA #$40
; optimized dead scratch store
    LDA #$18
; optimized dead scratch store
    LDA #$40
    STA $60
    LDA #$18
    STA $61
    LDA #<_const_tile_4_8
    STA $72
    LDA #>_const_tile_4_8
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    LDA #$10
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:470
    LDA #$50
; optimized dead scratch store
    LDA #$18
; optimized dead scratch store
    LDA #$50
    STA $60
    LDA #$18
    STA $61
    LDA #<_const_tile_5_9
    STA $72
    LDA #>_const_tile_5_9
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    LDA #$10
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:471
    LDA #$00
; optimized dead scratch store
    LDA #$40
; optimized dead scratch store
    LDA #$00
    STA $60
    LDA #$40
    STA $61
    LDA #<_const_car_0_12
    STA $72
    LDA #>_const_car_0_12
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:471
    LDA #$40
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $60
; optimized redundant immediate load
    STA $61
    LDA #<_const_car_1_13
    STA $72
    LDA #>_const_car_1_13
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:471
    LDA #$80
; optimized dead scratch store
    LDA #$40
; optimized dead scratch store
    LDA #$80
    STA $60
    LDA #$40
    STA $61
    LDA #<_const_car_2_14
    STA $72
    LDA #>_const_car_2_14
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:471
    LDA #$C0
; optimized dead scratch store
    LDA #$40
; optimized dead scratch store
    LDA #$C0
    STA $60
    LDA #$40
    STA $61
    LDA #<_const_car_3_15
    STA $72
    LDA #>_const_car_3_15
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:472
    LDA #$00
; optimized dead scratch store
    LDA #$41
; optimized dead scratch store
    LDA #$00
    STA $60
    LDA #$41
    STA $61
    LDA #<_const_flag_art_16
    STA $72
    LDA #>_const_flag_art_16
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:472
    LDA #$40
; optimized dead scratch store
    LDA #$41
; optimized dead scratch store
    LDA #$40
    STA $60
    LDA #$41
    STA $61
    LDA #<_const_smoke_art_17
    STA $72
    LDA #>_const_smoke_art_17
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:472
    LDA #$80
; optimized dead scratch store
    LDA #$41
; optimized dead scratch store
    LDA #$80
    STA $60
    LDA #$41
    STA $61
    LDA #<_const_dot_art_18
    STA $72
    LDA #>_const_dot_art_18
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:473
    LDA #$00
; optimized dead scratch store
    LDA #$44
; optimized dead scratch store
    LDA #$00
    STA $60
    LDA #$44
    STA $61
    LDA #<_const_radar_0_19
    STA $72
    LDA #>_const_radar_0_19
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:473
    LDA #$40
; optimized dead scratch store
    LDA #$44
; optimized dead scratch store
    LDA #$40
    STA $60
    LDA #$44
    STA $61
    LDA #<_const_radar_1_20
    STA $72
    LDA #>_const_radar_1_20
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:473
    LDA #$80
; optimized dead scratch store
    LDA #$44
; optimized dead scratch store
    LDA #$80
    STA $60
    LDA #$44
    STA $61
    LDA #<_const_radar_2_21
    STA $72
    LDA #>_const_radar_2_21
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:474
    LDA #$C0
; optimized dead scratch store
    LDA #$44
; optimized dead scratch store
    LDA #$C0
    STA $60
    LDA #$44
    STA $61
    LDA #<_const_radar_3_22
    STA $72
    LDA #>_const_radar_3_22
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:474
    LDA #$00
; optimized dead scratch store
    LDA #$45
; optimized dead scratch store
    LDA #$00
    STA $60
    LDA #$45
    STA $61
    LDA #<_const_radar_4_23
    STA $72
    LDA #>_const_radar_4_23
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:474
    LDA #$40
; optimized dead scratch store
    LDA #$45
; optimized dead scratch store
    LDA #$40
    STA $60
    LDA #$45
    STA $61
    LDA #<_const_radar_5_24
    STA $72
    LDA #>_const_radar_5_24
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:475
    LDA #$80
; optimized dead scratch store
    LDA #$45
; optimized dead scratch store
    LDA #$80
    STA $60
    LDA #$45
    STA $61
    LDA #<_const_radar_6_25
    STA $72
    LDA #>_const_radar_6_25
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:475
    LDA #$C0
; optimized dead scratch store
    LDA #$45
; optimized dead scratch store
    LDA #$C0
    STA $60
    LDA #$45
    STA $61
    LDA #<_const_radar_7_26
    STA $72
    LDA #>_const_radar_7_26
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:475
    LDA #$00
; optimized dead scratch store
    LDA #$46
; optimized dead scratch store
    LDA #$00
    STA $60
    LDA #$46
    STA $61
    LDA #<_const_radar_8_27
    STA $72
    LDA #>_const_radar_8_27
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:476
    LDA #$00
; optimized dead scratch store
    LDA #$48
; optimized dead scratch store
    LDA #$00
    STA $60
    LDA #$48
    STA $61
    LDA #<_const_digit_0_28
    STA $72
    LDA #>_const_digit_0_28
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:476
    LDA #$40
; optimized dead scratch store
    LDA #$48
; optimized dead scratch store
    LDA #$40
    STA $60
    LDA #$48
    STA $61
    LDA #<_const_digit_1_29
    STA $72
    LDA #>_const_digit_1_29
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:476
    LDA #$80
; optimized dead scratch store
    LDA #$48
; optimized dead scratch store
    LDA #$80
    STA $60
    LDA #$48
    STA $61
    LDA #<_const_digit_2_30
    STA $72
    LDA #>_const_digit_2_30
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:476
    LDA #$C0
; optimized dead scratch store
    LDA #$48
; optimized dead scratch store
    LDA #$C0
    STA $60
    LDA #$48
    STA $61
    LDA #<_const_digit_3_31
    STA $72
    LDA #>_const_digit_3_31
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:477
    LDA #$00
; optimized dead scratch store
    LDA #$49
; optimized dead scratch store
    LDA #$00
    STA $60
    LDA #$49
    STA $61
    LDA #<_const_digit_4_32
    STA $72
    LDA #>_const_digit_4_32
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:477
    LDA #$40
; optimized dead scratch store
    LDA #$49
; optimized dead scratch store
    LDA #$40
    STA $60
    LDA #$49
    STA $61
    LDA #<_const_digit_5_33
    STA $72
    LDA #>_const_digit_5_33
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:477
    LDA #$80
; optimized dead scratch store
    LDA #$49
; optimized dead scratch store
    LDA #$80
    STA $60
    LDA #$49
    STA $61
    LDA #<_const_digit_6_34
    STA $72
    LDA #>_const_digit_6_34
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:477
    LDA #$C0
; optimized dead scratch store
    LDA #$49
; optimized dead scratch store
    LDA #$C0
    STA $60
    LDA #$49
    STA $61
    LDA #<_const_digit_7_35
    STA $72
    LDA #>_const_digit_7_35
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:478
    LDA #$00
; optimized dead scratch store
    LDA #$4A
; optimized dead scratch store
    LDA #$00
    STA $60
    LDA #$4A
    STA $61
    LDA #<_const_digit_8_36
    STA $72
    LDA #>_const_digit_8_36
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:478
    LDA #$40
; optimized dead scratch store
    LDA #$4A
; optimized dead scratch store
    LDA #$40
    STA $60
    LDA #$4A
    STA $61
    LDA #<_const_digit_9_37
    STA $72
    LDA #>_const_digit_9_37
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:478
    LDA #$80
; optimized dead scratch store
    LDA #$4A
; optimized dead scratch store
    LDA #$80
    STA $60
    LDA #$4A
    STA $61
    LDA #<_const_digit_S_38
    STA $72
    LDA #>_const_digit_S_38
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:478
    LDA #$C0
; optimized dead scratch store
    LDA #$4A
; optimized dead scratch store
    LDA #$C0
    STA $60
    LDA #$4A
    STA $61
    LDA #<_const_digit_F_39
    STA $72
    LDA #>_const_digit_F_39
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:479
    LDA #$00
; optimized dead scratch store
    LDA #$4B
; optimized dead scratch store
    LDA #$00
    STA $60
    LDA #$4B
    STA $61
    LDA #<_const_digit_L_40
    STA $72
    LDA #>_const_digit_L_40
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:479
    LDA #$40
; optimized dead scratch store
    LDA #$4B
; optimized dead scratch store
    LDA #$40
    STA $60
    LDA #$4B
    STA $61
    LDA #<_const_digit_C_41
    STA $72
    LDA #>_const_digit_C_41
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:479
    LDA #$80
; optimized dead scratch store
    LDA #$4B
; optimized dead scratch store
    LDA #$80
    STA $60
    LDA #$4B
    STA $61
    LDA #<_const_digit_P_45
    STA $72
    LDA #>_const_digit_P_45
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:479
    LDA #$C0
; optimized dead scratch store
    LDA #$4B
; optimized dead scratch store
    LDA #$C0
    STA $60
    LDA #$4B
    STA $61
    LDA #<_const_digit_R_46
    STA $72
    LDA #>_const_digit_R_46
    STA $73
    LDA $72
    STA $62
    LDA $73
    STA $63
    LDA #$40
    STA $72
    LDA #$00
    STA $73
    LDA #$40
    STA $64
    LDA #$00
    STA $65
    JSR _load_vram
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:480
    JSR _hide_all
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:480
    LDA #$13
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$13
    STA $0000
;#CLINE:480
    LDA #$00
    STA $72
    LDA #$7F
    STA $73
    LDA #$00
    STA $C6
    LDA #$7F
    STA $C7
    JSR _word
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:480
    LDA #$0F
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0F
    STA $0000
;#CLINE:480
    LDA #$10
    STA $72
    LDA #$00
    STA $73
    LDA #$10
    STA $C6
    LDA #$00
    STA $C7
    JSR _word
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:480
    LDA #$05
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$05
    STA $0000
;#CLINE:480
    LDA #$C8
    STA $72
    LDA #$00
    STA $73
    LDA #$C8
    STA $C6
    LDA #$00
    STA $C7
    JSR _word
    LDA $76
    STA $72
    LDA $77
    STA $73
    RTS

_title_clear:
;#CLINE:483
;#CLINE:483
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $98
; optimized redundant immediate load
    STA $99
;#CLINE:483
; optimized redundant immediate load
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $9A
; optimized redundant immediate load
    STA $9B
;#CLINE:483
    JSR _hide_all
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:483
    LDA #$09
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$09
    STA $0000
;#CLINE:483
    LDA #$00
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $C6
; optimized redundant immediate load
    STA $C7
    JSR _word
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:483
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $0000
;#CLINE:483
    LDA #$00
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $C6
; optimized redundant immediate load
    STA $C7
    JSR _word
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:483
    LDA #$08
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$08
    STA $0000
;#CLINE:483
    LDA #$00
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $C6
; optimized redundant immediate load
    STA $C7
    JSR _word
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:483
    LDA #$00
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $C4
; optimized redundant immediate load
    STA $C5
    JSR _vram_at
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:484
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $EC
; optimized redundant immediate load
    STA $ED
_for_cond_310:
    LDA $EC
    STA $72
    LDA $ED
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
    LDA #$04
; optimized dead scratch store
    LDA #$00
    LDX $74
    STX $72
    STA $74
    LDA #$04
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$04
    BVC _noov_317
    EOR #$80
_noov_317:
    BMI _rel_t_314
    JMP _rel_f_315
_rel_t_314:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_316
_rel_f_315:
    STZ $72
    STZ $73
_rel_end_316:
    LDA $72
    ORA $73
    BNE _skip_318
    JMP _for_end_313
_skip_318:
    JMP _for_body_312
_for_step_311:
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
    JMP _for_cond_310
_for_body_312:
;#CLINE:484
    LDA #$20
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$20
    STA $0002
;#CLINE:484
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $0003
    JMP _for_step_311
_for_end_313:
;#CLINE:485
    LDA #$00
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $60
; optimized redundant immediate load
    STA $61
    JSR _set_font_pal
    LDA $76
    STA $72
    LDA $77
    STA $73
    RTS

_title:
;#CLINE:488
    JSR _title_clear
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:489
    LDA #<_str_319
    STA $72
    LDA #>_str_319
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$08
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$08
    STA $62
    LDA #$00
    STA $63
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA #$03
    STA $64
    LDA #$00
    STA $65
    JSR _put_string
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:489
    LDA #<_str_320
    STA $72
    LDA #>_str_320
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $62
    LDA #$00
    STA $63
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA #$05
    STA $64
    LDA #$00
    STA $65
    JSR _put_string
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:490
    LDA #<_str_321
    STA $72
    LDA #>_str_321
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$06
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$06
    STA $62
    LDA #$00
    STA $63
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    LDA #$08
    STA $64
    LDA #$00
    STA $65
    JSR _put_string
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:490
    LDA #<_str_322
    STA $72
    LDA #>_str_322
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$06
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$06
    STA $62
    LDA #$00
    STA $63
    LDA #$0A
    STA $72
    LDA #$00
    STA $73
    LDA #$0A
    STA $64
    LDA #$00
    STA $65
    JSR _put_string
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:491
    LDA #<_str_323
    STA $72
    LDA #>_str_323
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $62
    LDA #$00
    STA $63
    LDA #$0C
    STA $72
    LDA #$00
    STA $73
    LDA #$0C
    STA $64
    LDA #$00
    STA $65
    JSR _put_string
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:491
    LDA #<_str_324
    STA $72
    LDA #>_str_324
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$06
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$06
    STA $62
    LDA #$00
    STA $63
    LDA #$0E
    STA $72
    LDA #$00
    STA $73
    LDA #$0E
    STA $64
    LDA #$00
    STA $65
    JSR _put_string
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:492
    LDA #<_str_325
    STA $72
    LDA #>_str_325
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$06
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$06
    STA $62
    LDA #$00
    STA $63
    LDA #$11
    STA $72
    LDA #$00
    STA $73
    LDA #$11
    STA $64
    LDA #$00
    STA $65
    JSR _put_string
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:492
    LDA #<_str_326
    STA $72
    LDA #>_str_326
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $62
    LDA #$00
    STA $63
    LDA #$13
    STA $72
    LDA #$00
    STA $73
    LDA #$13
    STA $64
    LDA #$00
    STA $65
    JSR _put_string
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:493
    LDA #<_str_327
    STA $72
    LDA #>_str_327
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $62
    LDA #$00
    STA $63
    LDA #$15
    STA $72
    LDA #$00
    STA $73
    LDA #$15
    STA $64
    LDA #$00
    STA $65
    JSR _put_string
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:493
    LDA #<_str_328
    STA $72
    LDA #>_str_328
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$08
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$08
    STA $62
    LDA #$00
    STA $63
    LDA #$18
    STA $72
    LDA #$00
    STA $73
    LDA #$18
    STA $64
    LDA #$00
    STA $65
    JSR _put_string
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:494
    LDA #<_str_329
    STA $72
    LDA #>_str_329
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$08
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$08
    STA $62
    LDA #$00
    STA $63
    LDA #$1B
    STA $72
    LDA #$00
    STA $73
    LDA #$1B
    STA $64
    LDA #$00
    STA $65
    JSR _put_string
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:494
    LDA #$00
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $80
; optimized redundant immediate load
    STA $81
    RTS

_map_load:
;#CLINE:497
;#CLINE:498
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $EE
; optimized redundant immediate load
    STA $EF
_for_cond_330:
    LDA $EE
    STA $72
    LDA $EF
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$19
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$19
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$19
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_337
    EOR #$80
_noov_337:
    BMI _rel_t_334
    JMP _rel_f_335
_rel_t_334:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_336
_rel_f_335:
    STZ $72
    STZ $73
_rel_end_336:
    LDA $72
    ORA $73
    BNE _skip_338
    JMP _for_end_333
_skip_338:
    JMP _for_body_332
_for_step_331:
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
    JMP _for_cond_330
_for_body_332:
;#CLINE:499
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$32
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$32
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $EE
    STA $72
    LDA $EF
    STA $73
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
    STA $2575
    LDA $73
    STA $2576
;#CLINE:499
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $2575
    STA $72
    LDA $2576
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
    LDA #<(_const_maze_rows_1+0)
    ADC $7A
    STA $70
    LDA #>(_const_maze_rows_1+0)
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $2573
    LDA $73
    STA $2574
;#CLINE:500
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $2571
; optimized redundant immediate load
    STA $2572
_for_cond_339:
    LDA $2571
    STA $72
    LDA $2572
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$1F
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$1F
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$1F
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_346
    EOR #$80
_noov_346:
    BMI _rel_t_343
    JMP _rel_f_344
_rel_t_343:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_345
_rel_f_344:
    STZ $72
    STZ $73
_rel_end_345:
    LDA $72
    ORA $73
    BNE _skip_347
    JMP _for_end_342
_skip_347:
    JMP _for_body_341
_for_step_340:
    LDA $2571
    STA $72
    LDA $2572
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $2571
    LDA $73
    STA $2572
    JMP _for_cond_339
_for_body_341:
;#CLINE:501
    LDA $2571
    STA $72
    LDA $2572
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$10
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$10
    CMP $74
    BNE _cmp_f_348
    LDA $73
    CMP $75
    BNE _cmp_f_348
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_349
_cmp_f_348:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_349:
    LDA $72
    ORA $73
    BNE _skip_352
    JMP _else_350
_skip_352:
;#CLINE:501
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $2575
    STA $72
    LDA $2576
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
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
    LDA #<(_const_maze_rows_1+0)
    ADC $7A
    STA $70
    LDA #>(_const_maze_rows_1+0)
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $2573
    LDA $73
    STA $2574
_else_350:
;#CLINE:502
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $EE
    STA $72
    LDA $EF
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
    LDA $EE
    STA $72
    LDA $EF
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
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
    LDA $2571
    STA $72
    LDA $2572
    STA $73
    PLA
    STA $75
    PLA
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
    LDA $2573
    STA $72
    LDA $2574
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$01
    STA $72
    LDA $75
    AND #$00
; optimized dead scratch store
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
;#CLINE:502
    LDA $2573
    STA $72
    LDA $2574
    STA $73
    LSR $73
    ROR $72
    LDA $72
    STA $2573
    LDA $73
    STA $2574
    JMP _for_step_340
_for_end_342:
    JMP _for_step_331
_for_end_333:
    RTS

_map_draw:
;#CLINE:507
;#CLINE:508
    LDA #$09
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$09
    STA $0000
;#CLINE:508
    LDA #$50
    STA $72
    LDA #$00
    STA $73
    LDA #$50
    STA $C6
    LDA #$00
    STA $C7
    JSR _word
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:508
    LDA #$00
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $C4
; optimized redundant immediate load
    STA $C5
    JSR _vram_at
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:509
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $257B
; optimized redundant immediate load
    STA $257C
_for_cond_353:
    LDA $257B
    STA $72
    LDA $257C
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
    LDA #$10
; optimized dead scratch store
    LDA #$00
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$10
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$10
    BVC _noov_360
    EOR #$80
_noov_360:
    BMI _rel_t_357
    JMP _rel_f_358
_rel_t_357:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_359
_rel_f_358:
    STZ $72
    STZ $73
_rel_end_359:
    LDA $72
    ORA $73
    BNE _skip_361
    JMP _for_end_356
_skip_361:
    JMP _for_body_355
_for_step_354:
    LDA $257B
    STA $72
    LDA $257C
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $257B
    LDA $73
    STA $257C
    JMP _for_cond_353
_for_body_355:
;#CLINE:509
    LDA #$84
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$84
    STA $0002
;#CLINE:509
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $0003
    JMP _for_step_354
_for_end_356:
;#CLINE:510
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$03
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    JSR __rt_div16
    LDA $74
    STA $72
    LDA $75
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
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
    STA $2581
    LDA $73
    STA $2582
;#CLINE:511
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $2577
; optimized redundant immediate load
    STA $2578
_for_cond_362:
    LDA $2577
    STA $72
    LDA $2578
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$19
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$19
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$19
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_369
    EOR #$80
_noov_369:
    BMI _rel_t_366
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
    BNE _skip_370
    JMP _for_end_365
_skip_370:
    JMP _for_body_364
_for_step_363:
    LDA $2577
    STA $72
    LDA $2578
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $2577
    LDA $73
    STA $2578
    JMP _for_cond_362
_for_body_364:
;#CLINE:512
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $257B
; optimized redundant immediate load
    STA $257C
_for_cond_371:
    LDA $257B
    STA $72
    LDA $257C
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$02
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$02
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$02
    STA $78
    LDA $73
    SBC #$00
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
    JMP _for_end_374
_skip_379:
    JMP _for_body_373
_for_step_372:
    LDA $257B
    STA $72
    LDA $257C
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $257B
    LDA $73
    STA $257C
    JMP _for_cond_371
_for_body_373:
;#CLINE:513
    LDA $2577
    STA $72
    LDA $2578
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$80
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$80
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $257B
    STA $72
    LDA $257C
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
    PLA
    STA $75
    PLA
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
    STA $C4
    LDA $73
    STA $C5
    JSR _vram_at
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:514
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $2579
; optimized redundant immediate load
    STA $257A
_for_cond_380:
    LDA $2579
    STA $72
    LDA $257A
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$1F
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$1F
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$1F
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_387
    EOR #$80
_noov_387:
    BMI _rel_t_384
    JMP _rel_f_385
_rel_t_384:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_386
_rel_f_385:
    STZ $72
    STZ $73
_rel_end_386:
    LDA $72
    ORA $73
    BNE _skip_388
    JMP _for_end_383
_skip_388:
    JMP _for_body_382
_for_step_381:
    LDA $2579
    STA $72
    LDA $257A
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $2579
    LDA $73
    STA $257A
    JMP _for_cond_380
_for_body_382:
;#CLINE:515
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $2577
    STA $72
    LDA $2578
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
    LDA $2577
    STA $72
    LDA $2578
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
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
    LDA $2579
    STA $72
    LDA $257A
    STA $73
    PLA
    STA $75
    PLA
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
; optimized dead scratch store
    LDA $72
    STA $257F
    LDA #$00
    STA $2580
;#CLINE:516
    LDA $257F
    STA $72
    LDA $2580
    STA $73
    LDA $72
    ORA $73
    BNE _skip_391
    JMP _tern_f_389
_skip_391:
    LDA #$80
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$80
    PHA
    LDA #$00
    PHA
    LDA $257B
    STA $72
    LDA $257C
    STA $73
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
    JMP _tern_end_390
_tern_f_389:
    LDA #$84
    STA $72
    LDA #$00
    STA $73
_tern_end_390:
    LDA $72
    STA $257D
    LDA $73
    STA $257E
;#CLINE:517
    LDA $257D
    STA $72
    LDA $257E
; optimized dead scratch store
    LDA $72
    STA $0002
;#CLINE:517
    LDA $257F
    STA $72
    LDA $2580
    STA $73
    LDA $72
    ORA $73
    BNE _skip_394
    JMP _tern_f_392
_skip_394:
    LDA $2581
    STA $72
    LDA $2582
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    ORA #$01
    STA $72
    LDA $75
    ORA #$00
; optimized dead scratch store
    JMP _tern_end_393
_tern_f_392:
    LDA #$01
    STA $72
    LDA #$00
; optimized dead scratch store
_tern_end_393:
    LDA $72
    STA $0003
;#CLINE:518
    LDA $257D
    STA $72
    LDA $257E
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
; optimized dead scratch store
    LDA $72
    STA $0002
;#CLINE:518
    LDA $257F
    STA $72
    LDA $2580
    STA $73
    LDA $72
    ORA $73
    BNE _skip_397
    JMP _tern_f_395
_skip_397:
    LDA $2581
    STA $72
    LDA $2582
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    ORA #$01
    STA $72
    LDA $75
    ORA #$00
; optimized dead scratch store
    JMP _tern_end_396
_tern_f_395:
    LDA #$01
    STA $72
    LDA #$00
; optimized dead scratch store
_tern_end_396:
    LDA $72
    STA $0003
    JMP _for_step_381
_for_end_383:
;#CLINE:520
    LDA #$80
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$80
    STA $0002
;#CLINE:520
    LDA $2581
    STA $72
    LDA $2582
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    ORA #$01
    STA $72
    LDA $75
    ORA #$00
; optimized dead scratch store
    LDA $72
    STA $0003
;#CLINE:520
    LDA #$81
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$81
    STA $0002
;#CLINE:520
    LDA $2581
    STA $72
    LDA $2582
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    ORA #$01
    STA $72
    LDA $75
    ORA #$00
; optimized dead scratch store
    LDA $72
    STA $0003
    JMP _for_step_372
_for_end_374:
    JMP _for_step_363
_for_end_365:
    RTS

_open_direction:
;#CLINE:525
;#CLINE:526
    LDA $2583
    STA $72
    LDA $2584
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
    STA $2589
    LDA $73
    STA $258A
;#CLINE:526
    LDA $2585
    STA $72
    LDA $2586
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
    STA $258B
    LDA $73
    STA $258C
;#CLINE:527
    LDA $2587
    STA $72
    LDA $2588
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_398
    LDA $73
    CMP $75
    BNE _cmp_f_398
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_399
_cmp_f_398:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_399:
    LDA $72
    ORA $73
    BNE _skip_402
    JMP _else_400
_skip_402:
;#CLINE:527
    LDA $258B
    STA $72
    LDA $258C
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $258B
    LDA $73
    STA $258C
_else_400:
;#CLINE:527
    LDA $2587
    STA $72
    LDA $2588
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$01
    CMP $74
    BNE _cmp_f_403
    LDA $73
    CMP $75
    BNE _cmp_f_403
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_404
_cmp_f_403:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_404:
    LDA $72
    ORA $73
    BNE _skip_407
    JMP _else_405
_skip_407:
;#CLINE:527
    LDA $2589
    STA $72
    LDA $258A
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $2589
    LDA $73
    STA $258A
_else_405:
;#CLINE:527
    LDA $2587
    STA $72
    LDA $2588
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$02
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$02
    CMP $74
    BNE _cmp_f_408
    LDA $73
    CMP $75
    BNE _cmp_f_408
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_409
_cmp_f_408:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_409:
    LDA $72
    ORA $73
    BNE _skip_412
    JMP _else_410
_skip_412:
;#CLINE:527
    LDA $258B
    STA $72
    LDA $258C
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $258B
    LDA $73
    STA $258C
_else_410:
;#CLINE:527
    LDA $2587
    STA $72
    LDA $2588
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$03
    CMP $74
    BNE _cmp_f_413
    LDA $73
    CMP $75
    BNE _cmp_f_413
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_414
_cmp_f_413:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_414:
    LDA $72
    ORA $73
    BNE _skip_417
    JMP _else_415
_skip_417:
;#CLINE:527
    LDA $2589
    STA $72
    LDA $258A
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $2589
    LDA $73
    STA $258A
_else_415:
;#CLINE:528
    LDA $2589
    STA $72
    LDA $258A
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_421
    EOR #$80
_noov_421:
    BMI _rel_t_418
    JMP _rel_f_419
_rel_t_418:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_420
_rel_f_419:
    STZ $72
    STZ $73
_rel_end_420:
    LDA $72
    ORA $73
    BEQ _skip_424
    JMP _or_true_422
_skip_424:
    LDA $2589
    STA $72
    LDA $258A
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$1F
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$1F
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$1F
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_428
    EOR #$80
_noov_428:
    BPL _rel_t_425
    JMP _rel_f_426
_rel_t_425:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_427
_rel_f_426:
    STZ $72
    STZ $73
_rel_end_427:
    LDA $72
    ORA $73
    BEQ _skip_429
    JMP _or_true_422
_skip_429:
    STZ $72
    STZ $73
    JMP _or_end_423
_or_true_422:
    LDA #$01
    STA $72
    STZ $73
_or_end_423:
    LDA $72
    ORA $73
    BEQ _skip_432
    JMP _or_true_430
_skip_432:
    LDA $258B
    STA $72
    LDA $258C
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_436
    EOR #$80
_noov_436:
    BMI _rel_t_433
    JMP _rel_f_434
_rel_t_433:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_435
_rel_f_434:
    STZ $72
    STZ $73
_rel_end_435:
    LDA $72
    ORA $73
    BEQ _skip_437
    JMP _or_true_430
_skip_437:
    STZ $72
    STZ $73
    JMP _or_end_431
_or_true_430:
    LDA #$01
    STA $72
    STZ $73
_or_end_431:
    LDA $72
    ORA $73
    BEQ _skip_440
    JMP _or_true_438
_skip_440:
    LDA $258B
    STA $72
    LDA $258C
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$19
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$19
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$19
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_444
    EOR #$80
_noov_444:
    BPL _rel_t_441
    JMP _rel_f_442
_rel_t_441:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_443
_rel_f_442:
    STZ $72
    STZ $73
_rel_end_443:
    LDA $72
    ORA $73
    BEQ _skip_445
    JMP _or_true_438
_skip_445:
    STZ $72
    STZ $73
    JMP _or_end_439
_or_true_438:
    LDA #$01
    STA $72
    STZ $73
_or_end_439:
    LDA $72
    ORA $73
    BNE _skip_448
    JMP _else_446
_skip_448:
;#CLINE:528
    LDA #$00
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $76
; optimized redundant immediate load
    STA $77
    RTS
_else_446:
;#CLINE:529
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $258B
    STA $72
    LDA $258C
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
    LDA $258B
    STA $72
    LDA $258C
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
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
    LDA $2589
    STA $72
    LDA $258A
    STA $73
    PLA
    STA $75
    PLA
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
; optimized dead scratch store
    LDA $72
    STA $74
    LDA #$00
    STA $75
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_449
    LDA $73
    CMP $75
    BNE _cmp_f_449
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_450
_cmp_f_449:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_450:
    LDA $72
    STA $76
    LDA $73
    STA $77
    RTS
    RTS

_respawn:
;#CLINE:532
;#CLINE:533
    LDA #$18
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$18
    STA $90
    LDA #$00
    STA $91
;#CLINE:533
    LDA #$18
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$18
    STA $92
    LDA #$00
    STA $93
;#CLINE:533
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $94
    LDA #$00
    STA $95
;#CLINE:533
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $96
    LDA #$00
    STA $97
;#CLINE:533
    LDA #$B4
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$B4
    STA $A2
    LDA #$00
    STA $A3
;#CLINE:534
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $258D
; optimized redundant immediate load
    STA $258E
_for_cond_451:
    LDA $258D
    STA $72
    LDA $258E
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$04
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$04
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$04
; optimized dead scratch store
    LDA $73
    SBC #$00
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
    LDA $258D
    STA $72
    LDA $258E
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $258D
    LDA $73
    STA $258E
    JMP _for_cond_451
_for_body_453:
;#CLINE:535
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $258D
    STA $72
    LDA $258E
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
    LDA #$43
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA $258D
    STA $72
    LDA $258E
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$02
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$02
    CMP $74
    BNE _cmp_f_460
    LDA $73
    CMP $75
    BNE _cmp_f_460
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_461
_cmp_f_460:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_461:
    LDA $72
    ORA $73
    BNE _skip_464
    JMP _tern_f_462
_skip_464:
    LDA #$18
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_463
_tern_f_462:
    LDA $258D
    STA $72
    LDA $258E
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$03
    CMP $74
    BNE _cmp_f_465
    LDA $73
    CMP $75
    BNE _cmp_f_465
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_466
_cmp_f_465:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_466:
    LDA $72
    ORA $73
    BNE _skip_469
    JMP _tern_f_467
_skip_469:
    LDA #$F8
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_468
_tern_f_467:
    LDA #$D8
    STA $72
    LDA #$01
    STA $73
_tern_end_468:
_tern_end_463:
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
    INY
    LDA $73
    STA ($70),Y
;#CLINE:536
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $258D
    STA $72
    LDA $258E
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
    LDA #$4B
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA $258D
    STA $72
    LDA $258E
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$01
    CMP $74
    BNE _cmp_f_470
    LDA $73
    CMP $75
    BNE _cmp_f_470
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_471
_cmp_f_470:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_471:
    LDA $72
    ORA $73
    BNE _skip_474
    JMP _tern_f_472
_skip_474:
    LDA #$18
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_473
_tern_f_472:
    LDA $258D
    STA $72
    LDA $258E
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$03
    CMP $74
    BNE _cmp_f_475
    LDA $73
    CMP $75
    BNE _cmp_f_475
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_476
_cmp_f_475:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_476:
    LDA $72
    ORA $73
    BNE _skip_479
    JMP _tern_f_477
_skip_479:
    LDA #$D8
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_478
_tern_f_477:
    LDA #$78
    STA $72
    LDA #$01
    STA $73
_tern_end_478:
_tern_end_473:
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
    INY
    LDA $73
    STA ($70),Y
;#CLINE:537
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $258D
    STA $72
    LDA $258E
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
    LDA #$53
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA #$03
    STA ($70),Y
;#CLINE:537
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $258D
    STA $72
    LDA $258E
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
    LDA #$57
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$3C
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA #$3C
    STA ($70),Y
    INY
    LDA #$00
    STA ($70),Y
    JMP _for_step_452
_for_end_454:
;#CLINE:539
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $258D
; optimized redundant immediate load
    STA $258E
_for_cond_480:
    LDA $258D
    STA $72
    LDA $258E
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$03
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$03
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_487
    EOR #$80
_noov_487:
    BMI _rel_t_484
    JMP _rel_f_485
_rel_t_484:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_486
_rel_f_485:
    STZ $72
    STZ $73
_rel_end_486:
    LDA $72
    ORA $73
    BNE _skip_488
    JMP _for_end_483
_skip_488:
    JMP _for_body_482
_for_step_481:
    LDA $258D
    STA $72
    LDA $258E
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $258D
    LDA $73
    STA $258E
    JMP _for_cond_480
_for_body_482:
;#CLINE:539
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $258D
    STA $72
    LDA $258E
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
    LDA #$6B
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA #$00
    STA ($70),Y
    INY
    LDA #$00
    STA ($70),Y
    JMP _for_step_481
_for_end_483:
;#CLINE:540
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $A4
; optimized redundant immediate load
    STA $A5
;#CLINE:540
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $A6
; optimized redundant immediate load
    STA $A7
;#CLINE:540
; optimized redundant immediate load
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $AA
; optimized redundant immediate load
    STA $AB
    RTS

_number:
;#CLINE:543
;#CLINE:544
    LDA $2595
    STA $72
    LDA $2596
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$01
    STA $72
    LDA $73
    SBC #$00
    STA $73
    LDA $72
    STA $2597
    LDA $73
    STA $2598
_for_cond_489:
    LDA $2597
    STA $72
    LDA $2598
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_496
    EOR #$80
_noov_496:
    BPL _rel_t_493
    JMP _rel_f_494
_rel_t_493:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_495
_rel_f_494:
    STZ $72
    STZ $73
_rel_end_495:
    LDA $72
    ORA $73
    BNE _skip_497
    JMP _for_end_492
_skip_497:
    JMP _for_body_491
_for_step_490:
    LDA $2597
    STA $72
    LDA $2598
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $2597
    LDA $73
    STA $2598
    JMP _for_cond_489
_for_body_491:
;#CLINE:545
    LDA $2593
    STA $72
    LDA $2594
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$0A
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0A
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    JSR __rt_div16
    LDA $74
    STA $72
    LDA $75
    STA $73
    LDA $72
    STA $2599
    LDA $73
    STA $259A
;#CLINE:545
    LDA $2593
    STA $72
    LDA $2594
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$0A
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0A
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    JSR __rt_div16
    LDA $72
    STA $2593
    LDA $73
    STA $2594
;#CLINE:545
    LDA $258F
    STA $72
    LDA $2590
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $2597
    STA $72
    LDA $2598
    STA $73
    PLA
    STA $75
    PLA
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
    STA $C8
    LDA $73
    STA $C9
    LDA $2591
    STA $72
    LDA $2592
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $2597
    STA $72
    LDA $2598
    STA $73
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
    STA $CA
    LDA $73
    STA $CB
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $CC
    LDA #$00
    STA $CD
    LDA #$40
; optimized dead scratch store
    LDA #$02
; optimized dead scratch store
    LDA #$40
    PHA
    LDA #$02
    PHA
    LDA $2599
    STA $72
    LDA $259A
    STA $73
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
    STA $CE
    LDA $73
    STA $CF
    LDA #$0A
    STA $72
    LDA #$00
    STA $73
    LDA #$0A
    STA $D0
    LDA #$00
    STA $D1
    JSR _sprite
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
    JMP _for_step_490
_for_end_492:
    RTS

_hud:
;#CLINE:549
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $C8
; optimized redundant immediate load
    STA $C9
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $CA
; optimized redundant immediate load
    STA $CB
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $CC
    LDA #$00
    STA $CD
    LDA #$40
; optimized dead scratch store
    LDA #$02
; optimized dead scratch store
    LDA #$40
    PHA
    LDA #$02
    PHA
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$03
    CMP $74
    BNE _cmp_f_498
    LDA $73
    CMP $75
    BNE _cmp_f_498
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_499
_cmp_f_498:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_499:
    LDA $72
    ORA $73
    BNE _skip_502
    JMP _tern_f_500
_skip_502:
    LDA #$1C
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_501
_tern_f_500:
    LDA #$14
    STA $72
    LDA #$00
    STA $73
_tern_end_501:
    PLA
    STA $75
    PLA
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
    STA $CE
    LDA $73
    STA $CF
    LDA #$0A
    STA $72
    LDA #$00
    STA $73
    LDA #$0A
    STA $D0
    LDA #$00
    STA $D1
    JSR _sprite
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:549
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $258F
    LDA #$00
    STA $2590
    LDA #$08
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$08
    STA $2591
    LDA #$00
    STA $2592
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    STA $2593
    LDA $73
    STA $2594
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA #$04
    STA $2595
    LDA #$00
    STA $2596
    JSR _number
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:550
    LDA #$05
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$05
    STA $C8
    LDA #$00
    STA $C9
    LDA #$48
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$48
    STA $CA
    LDA #$00
    STA $CB
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $CC
    LDA #$00
    STA $CD
    LDA #$40
; optimized dead scratch store
    LDA #$02
; optimized dead scratch store
    LDA #$40
    STA $74
    LDA #$02
    STA $75
    LDA #$16
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$16
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC #$16
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $CE
    LDA $73
    STA $CF
    LDA #$0A
    STA $72
    LDA #$00
    STA $73
    LDA #$0A
    STA $D0
    LDA #$00
    STA $D1
    JSR _sprite
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:550
    LDA #$06
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$06
    STA $258F
    LDA #$00
    STA $2590
    LDA #$50
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$50
    STA $2591
    LDA #$00
    STA $2592
    LDA $8A
    STA $72
    LDA $8B
    STA $73
    LDA $72
    STA $2593
    LDA $73
    STA $2594
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA #$02
    STA $2595
    LDA #$00
    STA $2596
    JSR _number
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:551
    LDA #$08
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$08
    STA $C8
    LDA #$00
    STA $C9
    LDA #$88
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$88
    STA $CA
    LDA #$00
    STA $CB
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $CC
    LDA #$00
    STA $CD
    LDA #$40
; optimized dead scratch store
    LDA #$02
; optimized dead scratch store
    LDA #$40
    STA $74
    LDA #$02
    STA $75
    LDA #$18
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$18
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC #$18
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $CE
    LDA $73
    STA $CF
    LDA #$0A
    STA $72
    LDA #$00
    STA $73
    LDA #$0A
    STA $D0
    LDA #$00
    STA $D1
    JSR _sprite
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:551
    LDA #$09
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$09
    STA $258F
    LDA #$00
    STA $2590
    LDA #$90
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$90
    STA $2591
    LDA #$00
    STA $2592
    LDA $84
    STA $72
    LDA $85
    STA $73
    LDA $72
    STA $2593
    LDA $73
    STA $2594
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA #$01
    STA $2595
    LDA #$00
    STA $2596
    JSR _number
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:552
    LDA #$0A
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0A
    STA $C8
    LDA #$00
    STA $C9
    LDA #$C0
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$C0
    STA $CA
    LDA #$00
    STA $CB
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $CC
    LDA #$00
    STA $CD
    LDA #$40
; optimized dead scratch store
    LDA #$02
; optimized dead scratch store
    LDA #$40
    STA $74
    LDA #$02
    STA $75
    LDA #$1A
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$1A
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC #$1A
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $CE
    LDA $73
    STA $CF
    LDA #$0A
    STA $72
    LDA #$00
    STA $73
    LDA #$0A
    STA $D0
    LDA #$00
    STA $D1
    JSR _sprite
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:552
    LDA #$0B
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0B
    STA $258F
    LDA #$00
    STA $2590
    LDA #$C8
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$C8
    STA $2591
    LDA #$00
    STA $2592
    LDA $8C
    STA $72
    LDA $8D
    STA $73
    LDA $72
    STA $2593
    LDA $73
    STA $2594
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA #$02
    STA $2595
    LDA #$00
    STA $2596
    JSR _number
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:552
    LDA #$3F
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$3F
    STA $C8
    LDA #$00
    STA $C9
    LDA #$E0
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$E0
    STA $CA
    LDA #$00
    STA $CB
    LDA #$13
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$13
    STA $CC
    LDA #$00
    STA $CD
    LDA #$40
; optimized dead scratch store
    LDA #$02
; optimized dead scratch store
    LDA #$40
    STA $74
    LDA #$02
    STA $75
    LDA #$1E
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$1E
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC #$1E
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $CE
    LDA $73
    STA $CF
    LDA #$0A
    STA $72
    LDA #$00
    STA $73
    LDA #$0A
    STA $D0
    LDA #$00
    STA $D1
    JSR _sprite
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:552
    LDA #$34
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$34
    STA $C8
    LDA #$00
    STA $C9
    LDA #$E8
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$E8
    STA $CA
    LDA #$00
    STA $CB
    LDA #$13
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$13
    STA $CC
    LDA #$00
    STA $CD
    LDA #$40
; optimized dead scratch store
    LDA #$02
; optimized dead scratch store
    LDA #$40
    PHA
    LDA #$02
    PHA
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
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
    STA $CE
    LDA $73
    STA $CF
    LDA #$0A
    STA $72
    LDA #$00
    STA $73
    LDA #$0A
    STA $D0
    LDA #$00
    STA $D1
    JSR _sprite
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:552
    LDA #$00
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $AE
; optimized redundant immediate load
    STA $AF
    RTS

_radar_panel:
;#CLINE:555
;#CLINE:556
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $259B
; optimized redundant immediate load
    STA $259C
_for_cond_503:
    LDA $259B
    STA $72
    LDA $259C
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$04
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$04
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$04
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_510
    EOR #$80
_noov_510:
    BMI _rel_t_507
    JMP _rel_f_508
_rel_t_507:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_509
_rel_f_508:
    STZ $72
    STZ $73
_rel_end_509:
    LDA $72
    ORA $73
    BNE _skip_511
    JMP _for_end_506
_skip_511:
    JMP _for_body_505
_for_step_504:
    LDA $259B
    STA $72
    LDA $259C
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $259B
    LDA $73
    STA $259C
    JMP _for_cond_503
_for_body_505:
;#CLINE:556
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $259D
; optimized redundant immediate load
    STA $259E
_for_cond_512:
    LDA $259D
    STA $72
    LDA $259E
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$04
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$04
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$04
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_519
    EOR #$80
_noov_519:
    BMI _rel_t_516
    JMP _rel_f_517
_rel_t_516:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_518
_rel_f_517:
    STZ $72
    STZ $73
_rel_end_518:
    LDA $72
    ORA $73
    BNE _skip_520
    JMP _for_end_515
_skip_520:
    JMP _for_body_514
_for_step_513:
    LDA $259D
    STA $72
    LDA $259E
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $259D
    LDA $73
    STA $259E
    JMP _for_cond_512
_for_body_514:
;#CLINE:557
    LDA $259B
    STA $72
    LDA $259C
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_521
    LDA $73
    CMP $75
    BNE _cmp_f_521
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_522
_cmp_f_521:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_522:
    LDA $72
    ORA $73
    BNE _skip_525
    JMP _tern_f_523
_skip_525:
    LDA #$00
    STA $72
; optimized redundant immediate load
    STA $73
    JMP _tern_end_524
_tern_f_523:
    LDA $259B
    STA $72
    LDA $259C
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$03
    CMP $74
    BNE _cmp_f_526
    LDA $73
    CMP $75
    BNE _cmp_f_526
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_527
_cmp_f_526:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_527:
    LDA $72
    ORA $73
    BNE _skip_530
    JMP _tern_f_528
_skip_530:
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_529
_tern_f_528:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
_tern_end_529:
_tern_end_524:
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$03
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $259D
    STA $72
    LDA $259E
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_531
    LDA $73
    CMP $75
    BNE _cmp_f_531
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_532
_cmp_f_531:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_532:
    LDA $72
    ORA $73
    BNE _skip_535
    JMP _tern_f_533
_skip_535:
    LDA #$00
    STA $72
; optimized redundant immediate load
    STA $73
    JMP _tern_end_534
_tern_f_533:
    LDA $259D
    STA $72
    LDA $259E
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$03
    CMP $74
    BNE _cmp_f_536
    LDA $73
    CMP $75
    BNE _cmp_f_536
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_537
_cmp_f_536:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_537:
    LDA $72
    ORA $73
    BNE _skip_540
    JMP _tern_f_538
_skip_540:
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_539
_tern_f_538:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
_tern_end_539:
_tern_end_534:
    PLA
    STA $75
    PLA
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
    STA $259F
    LDA $73
    STA $25A0
;#CLINE:558
    LDA #$1C
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$1C
    PHA
    LDA #$00
    PHA
    LDA $259B
    STA $72
    LDA $259C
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
    PHA
    LDA $73
    PHA
    LDA $259D
    STA $72
    LDA $259E
    STA $73
    PLA
    STA $75
    PLA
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
    STA $C8
    LDA $73
    STA $C9
    LDA $C2
    STA $72
    LDA $C3
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $259D
    STA $72
    LDA $259E
    STA $73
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
    STA $CA
    LDA $73
    STA $CB
    LDA #$20
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$20
    PHA
    LDA #$00
    PHA
    LDA $259B
    STA $72
    LDA $259C
    STA $73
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
    STA $CC
    LDA $73
    STA $CD
    LDA #$20
; optimized dead scratch store
    LDA #$02
; optimized dead scratch store
    LDA #$20
    PHA
    LDA #$02
    PHA
    LDA $259F
    STA $72
    LDA $25A0
    STA $73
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
    STA $CE
    LDA $73
    STA $CF
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA #$05
    STA $D0
    LDA #$00
    STA $D1
    JSR _sprite
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
    JMP _for_step_513
_for_end_515:
    JMP _for_step_504
_for_end_506:
    RTS

_radar:
;#CLINE:562
;#CLINE:563
    LDA #$0D
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0D
    STA $C8
    LDA #$00
    STA $C9
    LDA $C2
    STA $72
    LDA $C3
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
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
    PLA
    STA $75
    PLA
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
    STA $CA
    LDA $73
    STA $CB
    LDA #$20
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$20
    PHA
    LDA #$00
    PHA
    LDA $92
    STA $72
    LDA $93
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
    STA $CC
    LDA $73
    STA $CD
    LDA #$0C
; optimized dead scratch store
    LDA #$02
; optimized dead scratch store
    LDA #$0C
    STA $CE
    LDA #$02
    STA $CF
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    LDA #$08
    STA $D0
    LDA #$00
    STA $D1
    JSR _sprite
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:564
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $25A1
; optimized redundant immediate load
    STA $25A2
_for_cond_541:
    LDA $25A1
    STA $72
    LDA $25A2
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$04
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$04
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$04
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_548
    EOR #$80
_noov_548:
    BMI _rel_t_545
    JMP _rel_f_546
_rel_t_545:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_547
_rel_f_546:
    STZ $72
    STZ $73
_rel_end_547:
    LDA $72
    ORA $73
    BNE _skip_549
    JMP _for_end_544
_skip_549:
    JMP _for_body_543
_for_step_542:
    LDA $25A1
    STA $72
    LDA $25A2
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $25A1
    LDA $73
    STA $25A2
    JMP _for_cond_541
_for_body_543:
;#CLINE:565
    LDA $25A1
    STA $72
    LDA $25A2
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $AC
    STA $72
    LDA $AD
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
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
    BVC _noov_553
    EOR #$80
_noov_553:
    BMI _rel_t_550
    JMP _rel_f_551
_rel_t_550:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_552
_rel_f_551:
    STZ $72
    STZ $73
_rel_end_552:
    LDA $72
    ORA $73
    BNE _skip_556
    JMP _else_554
_skip_556:
;#CLINE:565
    LDA #$0E
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0E
    PHA
    LDA #$00
    PHA
    LDA $25A1
    STA $72
    LDA $25A2
    STA $73
    PLA
    STA $75
    PLA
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
    STA $C8
    LDA $73
    STA $C9
    LDA $C2
    STA $72
    LDA $C3
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25A1
    STA $72
    LDA $25A2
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
    LDA #$43
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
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
    STA $CA
    LDA $73
    STA $CB
    LDA #$20
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$20
    PHA
    LDA #$00
    PHA
; optimized dead scratch store
; optimized dead scratch store
; optimized redundant immediate load
    PHA
; optimized redundant immediate load
    PHA
    LDA $25A1
    STA $72
    LDA $25A2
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
    LDA #$4B
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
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
    STA $CC
    LDA $73
    STA $CD
    LDA #$0C
; optimized dead scratch store
    LDA #$02
; optimized dead scratch store
    LDA #$0C
    STA $CE
    LDA #$02
    STA $CF
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25A1
    STA $72
    LDA $25A2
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
    LDA #$57
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_560
    EOR #$80
_noov_560:
    BMI _rel_f_558
    ORA $78
    BNE _rel_t_557
    JMP _rel_f_558
_rel_t_557:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_559
_rel_f_558:
    STZ $72
    STZ $73
_rel_end_559:
    LDA $72
    ORA $73
    BNE _skip_563
    JMP _tern_f_561
_skip_563:
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_562
_tern_f_561:
    LDA #$09
    STA $72
    LDA #$00
    STA $73
_tern_end_562:
    LDA $72
    STA $D0
    LDA $73
    STA $D1
    JSR _sprite
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
    JMP _endif_555
_else_554:
;#CLINE:566
    LDA #$0E
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0E
    PHA
    LDA #$00
    PHA
    LDA $25A1
    STA $72
    LDA $25A2
    STA $73
    PLA
    STA $75
    PLA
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
    STA $D2
    LDA $73
    STA $D3
    JSR _hide
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
_endif_555:
    JMP _for_step_542
_for_end_544:
;#CLINE:568
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $25A1
; optimized redundant immediate load
    STA $25A2
_for_cond_564:
    LDA $25A1
    STA $72
    LDA $25A2
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$0A
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0A
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$0A
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_571
    EOR #$80
_noov_571:
    BMI _rel_t_568
    JMP _rel_f_569
_rel_t_568:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_570
_rel_f_569:
    STZ $72
    STZ $73
_rel_end_570:
    LDA $72
    ORA $73
    BNE _skip_572
    JMP _for_end_567
_skip_572:
    JMP _for_body_566
_for_step_565:
    LDA $25A1
    STA $72
    LDA $25A2
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $25A1
    LDA $73
    STA $25A2
    JMP _for_cond_564
_for_body_566:
;#CLINE:569
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25A1
    STA $72
    LDA $25A2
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
    LDA #$2F
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
; optimized dead scratch store
    LDA $72
    ORA #$00
    BNE _skip_575
    JMP _not_z_573
_skip_575:
    STZ $72
    STZ $73
    JMP _not_end_574
_not_z_573:
    LDA #$01
    STA $72
    STZ $73
_not_end_574:
    LDA $72
    ORA $73
    BNE _skip_578
    JMP _else_576
_skip_578:
;#CLINE:569
    LDA #$12
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$12
    PHA
    LDA #$00
    PHA
    LDA $25A1
    STA $72
    LDA $25A2
    STA $73
    PLA
    STA $75
    PLA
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
    STA $C8
    LDA $73
    STA $C9
    LDA $C2
    STA $72
    LDA $C3
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25A1
    STA $72
    LDA $25A2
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
    LDA #$07
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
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
    STA $CA
    LDA $73
    STA $CB
    LDA #$20
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$20
    PHA
    LDA #$00
    PHA
; optimized dead scratch store
; optimized dead scratch store
; optimized redundant immediate load
    PHA
; optimized redundant immediate load
    PHA
    LDA $25A1
    STA $72
    LDA $25A2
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
    LDA #$1B
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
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
    STA $CC
    LDA $73
    STA $CD
    LDA #$0C
; optimized dead scratch store
    LDA #$02
; optimized dead scratch store
    LDA #$0C
    STA $CE
    LDA #$02
    STA $CF
    LDA $25A1
    STA $72
    LDA $25A2
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_579
    LDA $73
    CMP $75
    BNE _cmp_f_579
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_580
_cmp_f_579:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_580:
    LDA $72
    ORA $73
    BNE _skip_583
    JMP _and_false_581
_skip_583:
    LDA $A0
    STA $72
    LDA $A1
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$10
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$10
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    ORA $73
    BNE _skip_584
    JMP _and_false_581
_skip_584:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_582
_and_false_581:
    STZ $72
    STZ $73
_and_end_582:
    LDA $72
    ORA $73
    BNE _skip_587
    JMP _tern_f_585
_skip_587:
    LDA #$06
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_586
_tern_f_585:
    LDA #$07
    STA $72
    LDA #$00
    STA $73
_tern_end_586:
    LDA $72
    STA $D0
    LDA $73
    STA $D1
    JSR _sprite
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
    JMP _endif_577
_else_576:
;#CLINE:570
    LDA #$12
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$12
    PHA
    LDA #$00
    PHA
    LDA $25A1
    STA $72
    LDA $25A2
    STA $73
    PLA
    STA $75
    PLA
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
    STA $D2
    LDA $73
    STA $D3
    JSR _hide
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
_endif_577:
    JMP _for_step_565
_for_end_567:
    RTS

_stage_load:
;#CLINE:574
;#CLINE:575
    JSR _hide_all
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:575
    JSR _map_load
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:575
    JSR _map_draw
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:575
    LDA #$0A
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0A
    STA $8C
    LDA #$00
    STA $8D
;#CLINE:575
    LDA #$63
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$63
    STA $8A
    LDA #$00
    STA $8B
;#CLINE:575
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $A8
; optimized redundant immediate load
    STA $A9
;#CLINE:575
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $8E
; optimized redundant immediate load
    STA $8F
;#CLINE:576
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$02
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$02
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$02
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_591
    EOR #$80
_noov_591:
    BMI _rel_t_588
    JMP _rel_f_589
_rel_t_588:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_590
_rel_f_589:
    STZ $72
    STZ $73
_rel_end_590:
    LDA $72
    ORA $73
    BNE _skip_594
    JMP _tern_f_592
_skip_594:
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_593
_tern_f_592:
    LDA #$04
    STA $72
    LDA #$00
    STA $73
_tern_end_593:
    LDA $72
    STA $AC
    LDA $73
    STA $AD
;#CLINE:577
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $25A3
; optimized redundant immediate load
    STA $25A4
_for_cond_595:
    LDA $25A3
    STA $72
    LDA $25A4
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$0A
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0A
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$0A
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_602
    EOR #$80
_noov_602:
    BMI _rel_t_599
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
    BNE _skip_603
    JMP _for_end_598
_skip_603:
    JMP _for_body_597
_for_step_596:
    LDA $25A3
    STA $72
    LDA $25A4
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $25A3
    LDA $73
    STA $25A4
    JMP _for_cond_595
_for_body_597:
;#CLINE:578
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25A3
    STA $72
    LDA $25A4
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
    LDA #$07
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    STZ $7A
    STZ $7B
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$0A
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0A
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $25A3
    STA $72
    LDA $25A4
    STA $73
    PLA
    STA $75
    PLA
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
    LDA #<(_const_flag_start_x_2+0)
    ADC $7A
    STA $70
    LDA #>(_const_flag_start_x_2+0)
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
    INY
    LDA $73
    STA ($70),Y
;#CLINE:578
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25A3
    STA $72
    LDA $25A4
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
    LDA #$1B
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    STZ $7A
    STZ $7B
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$0A
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0A
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    JSR __rt_mul16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $25A3
    STA $72
    LDA $25A4
    STA $73
    PLA
    STA $75
    PLA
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
    LDA #<(_const_flag_start_y_3+0)
    ADC $7A
    STA $70
    LDA #>(_const_flag_start_y_3+0)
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
    INY
    LDA $73
    STA ($70),Y
;#CLINE:578
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25A3
    STA $72
    LDA $25A4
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
    LDA #$2F
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA #$00
    STA ($70),Y
;#CLINE:578
; optimized dead scratch store
; optimized dead scratch store
; optimized redundant immediate load
    PHA
; optimized redundant immediate load
    PHA
    LDA $25A3
    STA $72
    LDA $25A4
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
    LDA #$39
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA #$00
    STA ($70),Y
    JMP _for_step_596
_for_end_598:
;#CLINE:580
    JSR _respawn
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:580
    LDA #$B8
    STA $72
    LDA #$00
    STA $73
    LDA #$B8
    STA $C2
    LDA #$00
    STA $C3
;#CLINE:580
    JSR _radar_panel
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:580
    JSR _hud
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:580
    JSR _radar
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:580
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$03
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    JSR __rt_div16
    LDA $74
    STA $72
    LDA $75
    STA $73
    LDA $72
    STA $B8
    LDA $73
    STA $B9
;#CLINE:580
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $B4
; optimized redundant immediate load
    STA $B5
;#CLINE:580
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $B6
; optimized redundant immediate load
    STA $B7
;#CLINE:581
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $80
    LDA #$00
    STA $81
;#CLINE:581
    LDA #$5A
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$5A
    STA $B0
    LDA #$00
    STA $B1
;#CLINE:581
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA #$03
    STA $DC
    LDA #$00
    STA $DD
    JSR _sound
    LDA $76
    STA $72
    LDA $77
    STA $73
    RTS

_move_player:
;#CLINE:584
;#CLINE:585
    LDA $9C
    STA $72
    LDA $9D
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$02
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$02
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    ORA $73
    BEQ _skip_606
    JMP _or_true_604
_skip_606:
    LDA $8A
    STA $72
    LDA $8B
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_607
    LDA $73
    CMP $75
    BNE _cmp_f_607
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_608
_cmp_f_607:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_608:
    LDA $72
    ORA $73
    BEQ _skip_609
    JMP _or_true_604
_skip_609:
    STZ $72
    STZ $73
    JMP _or_end_605
_or_true_604:
    LDA #$01
    STA $72
    STZ $73
_or_end_605:
    LDA $72
    ORA $73
    BNE _skip_612
    JMP _tern_f_610
_skip_612:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_611
_tern_f_610:
    LDA #$02
    STA $72
    LDA #$00
    STA $73
_tern_end_611:
    LDA $72
    STA $25A7
    LDA $73
    STA $25A8
;#CLINE:586
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $25A5
; optimized redundant immediate load
    STA $25A6
_for_cond_613:
    LDA $25A5
    STA $72
    LDA $25A6
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $25A7
    STA $72
    LDA $25A8
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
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
    BVC _noov_620
    EOR #$80
_noov_620:
    BMI _rel_t_617
    JMP _rel_f_618
_rel_t_617:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_619
_rel_f_618:
    STZ $72
    STZ $73
_rel_end_619:
    LDA $72
    ORA $73
    BNE _skip_621
    JMP _for_end_616
_skip_621:
    JMP _for_body_615
_for_step_614:
    LDA $25A5
    STA $72
    LDA $25A6
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $25A5
    LDA $73
    STA $25A6
    JMP _for_cond_613
_for_body_615:
;#CLINE:587
    LDA $90
    STA $72
    LDA $91
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$0F
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$0F
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$08
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$08
    CMP $74
    BNE _cmp_f_622
    LDA $73
    CMP $75
    BNE _cmp_f_622
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_623
_cmp_f_622:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_623:
    LDA $72
    ORA $73
    BNE _skip_626
    JMP _and_false_624
_skip_626:
    LDA $92
    STA $72
    LDA $93
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$0F
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$0F
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$08
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$08
    CMP $74
    BNE _cmp_f_627
    LDA $73
    CMP $75
    BNE _cmp_f_627
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_628
_cmp_f_627:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_628:
    LDA $72
    ORA $73
    BNE _skip_629
    JMP _and_false_624
_skip_629:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_625
_and_false_624:
    STZ $72
    STZ $73
_and_end_625:
    LDA $72
    ORA $73
    BNE _skip_632
    JMP _else_630
_skip_632:
;#CLINE:588
    LDA $90
    STA $72
    LDA $91
    STA $73
    LDA $72
    STA $2583
    LDA $73
    STA $2584
    LDA $92
    STA $72
    LDA $93
    STA $73
    LDA $72
    STA $2585
    LDA $73
    STA $2586
    LDA $96
    STA $72
    LDA $97
    STA $73
    LDA $72
    STA $2587
    LDA $73
    STA $2588
    JSR _open_direction
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    ORA $73
    BNE _skip_635
    JMP _else_633
_skip_635:
;#CLINE:588
    LDA $96
    STA $72
    LDA $97
    STA $73
    LDA $72
    STA $94
    LDA $73
    STA $95
_else_633:
;#CLINE:589
    LDA $90
    STA $72
    LDA $91
    STA $73
    LDA $72
    STA $2583
    LDA $73
    STA $2584
    LDA $92
    STA $72
    LDA $93
    STA $73
    LDA $72
    STA $2585
    LDA $73
    STA $2586
    LDA $94
    STA $72
    LDA $95
    STA $73
    LDA $72
    STA $2587
    LDA $73
    STA $2588
    JSR _open_direction
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    ORA $73
    BNE _skip_638
    JMP _not_z_636
_skip_638:
    STZ $72
    STZ $73
    JMP _not_end_637
_not_z_636:
    LDA #$01
    STA $72
    STZ $73
_not_end_637:
    LDA $72
    ORA $73
    BNE _skip_641
    JMP _else_639
_skip_641:
;#CLINE:589
    RTS
_else_639:
_else_630:
;#CLINE:591
    LDA $94
    STA $72
    LDA $95
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_642
    LDA $73
    CMP $75
    BNE _cmp_f_642
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_643
_cmp_f_642:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_643:
    LDA $72
    ORA $73
    BNE _skip_646
    JMP _else_644
_skip_646:
;#CLINE:591
    LDA $92
    STA $72
    LDA $93
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $92
    LDA $73
    STA $93
_else_644:
;#CLINE:591
    LDA $94
    STA $72
    LDA $95
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$01
    CMP $74
    BNE _cmp_f_647
    LDA $73
    CMP $75
    BNE _cmp_f_647
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_648
_cmp_f_647:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_648:
    LDA $72
    ORA $73
    BNE _skip_651
    JMP _else_649
_skip_651:
;#CLINE:591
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
_else_649:
;#CLINE:592
    LDA $94
    STA $72
    LDA $95
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$02
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$02
    CMP $74
    BNE _cmp_f_652
    LDA $73
    CMP $75
    BNE _cmp_f_652
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_653
_cmp_f_652:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_653:
    LDA $72
    ORA $73
    BNE _skip_656
    JMP _else_654
_skip_656:
;#CLINE:592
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
_else_654:
;#CLINE:592
    LDA $94
    STA $72
    LDA $95
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$03
    CMP $74
    BNE _cmp_f_657
    LDA $73
    CMP $75
    BNE _cmp_f_657
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_658
_cmp_f_657:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_658:
    LDA $72
    ORA $73
    BNE _skip_661
    JMP _else_659
_skip_661:
;#CLINE:592
    LDA $90
    STA $72
    LDA $91
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $90
    LDA $73
    STA $91
_else_659:
    JMP _for_step_614
_for_end_616:
    RTS

_enemy_choose:
;#CLINE:596
;#CLINE:597
    LDA $90
    STA $72
    LDA $91
    STA $73
    LDA $72
    STA $25B1
    LDA $73
    STA $25B2
;#CLINE:597
    LDA $92
    STA $72
    LDA $93
    STA $73
    LDA $72
    STA $25B3
    LDA $73
    STA $25B4
;#CLINE:598
    LDA $25A9
    STA $72
    LDA $25AA
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$01
    CMP $74
    BNE _cmp_f_662
    LDA $73
    CMP $75
    BNE _cmp_f_662
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_663
_cmp_f_662:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_663:
    LDA $72
    ORA $73
    BNE _skip_666
    JMP _else_664
_skip_666:
;#CLINE:599
    LDA $94
    STA $72
    LDA $95
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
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
    BNE _skip_671
    JMP _else_669
_skip_671:
;#CLINE:599
    LDA #$20
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$20
    PHA
    LDA #$00
    PHA
    LDA $25B3
    STA $72
    LDA $25B4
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
    STA $25B3
    LDA $73
    STA $25B4
_else_669:
;#CLINE:599
    LDA $94
    STA $72
    LDA $95
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$01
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
    BNE _skip_676
    JMP _else_674
_skip_676:
;#CLINE:599
    LDA #$20
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$20
    PHA
    LDA #$00
    PHA
    LDA $25B1
    STA $72
    LDA $25B2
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
    STA $25B1
    LDA $73
    STA $25B2
_else_674:
;#CLINE:600
    LDA $94
    STA $72
    LDA $95
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$02
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$02
    CMP $74
    BNE _cmp_f_677
    LDA $73
    CMP $75
    BNE _cmp_f_677
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_678
_cmp_f_677:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_678:
    LDA $72
    ORA $73
    BNE _skip_681
    JMP _else_679
_skip_681:
;#CLINE:600
    LDA #$20
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$20
    PHA
    LDA #$00
    PHA
    LDA $25B3
    STA $72
    LDA $25B4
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
    STA $25B3
    LDA $73
    STA $25B4
_else_679:
;#CLINE:600
    LDA $94
    STA $72
    LDA $95
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$03
    CMP $74
    BNE _cmp_f_682
    LDA $73
    CMP $75
    BNE _cmp_f_682
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_683
_cmp_f_682:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_683:
    LDA $72
    ORA $73
    BNE _skip_686
    JMP _else_684
_skip_686:
;#CLINE:600
    LDA #$20
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$20
    PHA
    LDA #$00
    PHA
    LDA $25B1
    STA $72
    LDA $25B2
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
    STA $25B1
    LDA $73
    STA $25B2
_else_684:
_else_664:
;#CLINE:602
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25A9
    STA $72
    LDA $25AA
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
    LDA #$53
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
; optimized dead scratch store
    LDA $72
    STA $74
    LDA #$00
    STA $75
    LDA #$02
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$02
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    CLC
    LDA $72
    ADC #$02
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$03
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    STA $25BF
    LDA $73
    STA $25C0
;#CLINE:602
    LDA $25BF
    STA $72
    LDA $25C0
    STA $73
    LDA $72
    STA $25BD
    LDA $73
    STA $25BE
;#CLINE:602
    LDA #$30
; optimized dead scratch store
    LDA #$75
; optimized dead scratch store
    LDA #$30
    STA $25BB
    LDA #$75
    STA $25BC
;#CLINE:603
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $25AB
; optimized redundant immediate load
    STA $25AC
_for_cond_687:
    LDA $25AB
    STA $72
    LDA $25AC
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$04
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$04
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$04
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_694
    EOR #$80
_noov_694:
    BMI _rel_t_691
    JMP _rel_f_692
_rel_t_691:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_693
_rel_f_692:
    STZ $72
    STZ $73
_rel_end_693:
    LDA $72
    ORA $73
    BNE _skip_695
    JMP _for_end_690
_skip_695:
    JMP _for_body_689
_for_step_688:
    LDA $25AB
    STA $72
    LDA $25AC
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $25AB
    LDA $73
    STA $25AC
    JMP _for_cond_687
_for_body_689:
;#CLINE:604
    LDA $25AB
    STA $72
    LDA $25AC
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $25BF
    STA $72
    LDA $25C0
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_696
    LDA $73
    CMP $75
    BNE _cmp_f_696
    LDA #$00
    STA $72
    STZ $73
    JMP _cmp_end_697
_cmp_f_696:
    LDA #$01
    STA $72
    STZ $73
_cmp_end_697:
    LDA $72
    ORA $73
    BNE _skip_700
    JMP _and_false_698
_skip_700:
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25A9
    STA $72
    LDA $25AA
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
    LDA #$43
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $2583
    LDA $73
    STA $2584
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25A9
    STA $72
    LDA $25AA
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
    LDA #$4B
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $2585
    LDA $73
    STA $2586
    LDA $25AB
    STA $72
    LDA $25AC
    STA $73
    LDA $72
    STA $2587
    LDA $73
    STA $2588
    JSR _open_direction
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    ORA $73
    BNE _skip_701
    JMP _and_false_698
_skip_701:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_699
_and_false_698:
    STZ $72
    STZ $73
_and_end_699:
    LDA $72
    ORA $73
    BNE _skip_704
    JMP _else_702
_skip_704:
;#CLINE:605
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25A9
    STA $72
    LDA $25AA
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
    LDA #$43
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $25AD
    LDA $73
    STA $25AE
;#CLINE:605
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25A9
    STA $72
    LDA $25AA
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
    LDA #$4B
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $25AF
    LDA $73
    STA $25B0
;#CLINE:606
    LDA $25AB
    STA $72
    LDA $25AC
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_705
    LDA $73
    CMP $75
    BNE _cmp_f_705
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_706
_cmp_f_705:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_706:
    LDA $72
    ORA $73
    BNE _skip_709
    JMP _else_707
_skip_709:
;#CLINE:606
    LDA #$10
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$10
    PHA
    LDA #$00
    PHA
    LDA $25AF
    STA $72
    LDA $25B0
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
    STA $25AF
    LDA $73
    STA $25B0
_else_707:
;#CLINE:606
    LDA $25AB
    STA $72
    LDA $25AC
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$01
    CMP $74
    BNE _cmp_f_710
    LDA $73
    CMP $75
    BNE _cmp_f_710
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_711
_cmp_f_710:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_711:
    LDA $72
    ORA $73
    BNE _skip_714
    JMP _else_712
_skip_714:
;#CLINE:606
    LDA #$10
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$10
    PHA
    LDA #$00
    PHA
    LDA $25AD
    STA $72
    LDA $25AE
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
    STA $25AD
    LDA $73
    STA $25AE
_else_712:
;#CLINE:606
    LDA $25AB
    STA $72
    LDA $25AC
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$02
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$02
    CMP $74
    BNE _cmp_f_715
    LDA $73
    CMP $75
    BNE _cmp_f_715
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_716
_cmp_f_715:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_716:
    LDA $72
    ORA $73
    BNE _skip_719
    JMP _else_717
_skip_719:
;#CLINE:606
    LDA #$10
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$10
    PHA
    LDA #$00
    PHA
    LDA $25AF
    STA $72
    LDA $25B0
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
    STA $25AF
    LDA $73
    STA $25B0
_else_717:
;#CLINE:606
    LDA $25AB
    STA $72
    LDA $25AC
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$03
    CMP $74
    BNE _cmp_f_720
    LDA $73
    CMP $75
    BNE _cmp_f_720
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_721
_cmp_f_720:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_721:
    LDA $72
    ORA $73
    BNE _skip_724
    JMP _else_722
_skip_724:
;#CLINE:606
    LDA #$10
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$10
    PHA
    LDA #$00
    PHA
    LDA $25AD
    STA $72
    LDA $25AE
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
    STA $25AD
    LDA $73
    STA $25AE
_else_722:
;#CLINE:607
    LDA $25AD
    STA $72
    LDA $25AE
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $25B1
    STA $72
    LDA $25B2
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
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
    STA $25B5
    LDA $73
    STA $25B6
;#CLINE:607
    LDA $25B5
    STA $72
    LDA $25B6
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_728
    EOR #$80
_noov_728:
    BMI _rel_t_725
    JMP _rel_f_726
_rel_t_725:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_727
_rel_f_726:
    STZ $72
    STZ $73
_rel_end_727:
    LDA $72
    ORA $73
    BNE _skip_731
    JMP _else_729
_skip_731:
;#CLINE:607
    LDA $25B5
    STA $72
    LDA $25B6
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $25B5
    LDA $73
    STA $25B6
_else_729:
;#CLINE:607
    LDA $25AF
    STA $72
    LDA $25B0
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $25B3
    STA $72
    LDA $25B4
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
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
    STA $25B7
    LDA $73
    STA $25B8
;#CLINE:607
    LDA $25B7
    STA $72
    LDA $25B8
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_735
    EOR #$80
_noov_735:
    BMI _rel_t_732
    JMP _rel_f_733
_rel_t_732:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_734
_rel_f_733:
    STZ $72
    STZ $73
_rel_end_734:
    LDA $72
    ORA $73
    BNE _skip_738
    JMP _else_736
_skip_738:
;#CLINE:607
    LDA $25B7
    STA $72
    LDA $25B8
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $25B7
    LDA $73
    STA $25B8
_else_736:
;#CLINE:608
    LDA $25B5
    STA $72
    LDA $25B6
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $25B7
    STA $72
    LDA $25B8
    STA $73
    PLA
    STA $75
    PLA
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
    STA $25B9
    LDA $73
    STA $25BA
;#CLINE:609
    LDA $25A9
    STA $72
    LDA $25AA
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$02
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$02
    CMP $74
    BNE _cmp_f_739
    LDA $73
    CMP $75
    BNE _cmp_f_739
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_740
_cmp_f_739:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_740:
    LDA $72
    ORA $73
    BNE _skip_743
    JMP _and_false_741
_skip_743:
    LDA $A0
    STA $72
    LDA $A1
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
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$01
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    ORA $73
    BNE _skip_744
    JMP _and_false_741
_skip_744:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_742
_and_false_741:
    STZ $72
    STZ $73
_and_end_742:
    LDA $72
    ORA $73
    BNE _skip_747
    JMP _else_745
_skip_747:
;#CLINE:609
    LDA $25B7
    STA $72
    LDA $25B8
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $25B7
    STA $72
    LDA $25B8
    STA $73
    PLA
    STA $75
    PLA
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
    LDA $25B5
    STA $72
    LDA $25B6
    STA $73
    PLA
    STA $75
    PLA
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
    STA $25B9
    LDA $73
    STA $25BA
_else_745:
;#CLINE:610
    LDA $25A9
    STA $72
    LDA $25AA
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$03
    CMP $74
    BNE _cmp_f_748
    LDA $73
    CMP $75
    BNE _cmp_f_748
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_749
_cmp_f_748:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_749:
    LDA $72
    ORA $73
    BNE _skip_752
    JMP _and_false_750
_skip_752:
    LDA $A0
    STA $72
    LDA $A1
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
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$01
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    ORA $73
    BNE _skip_753
    JMP _and_false_750
_skip_753:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_751
_and_false_750:
    STZ $72
    STZ $73
_and_end_751:
    LDA $72
    ORA $73
    BNE _skip_756
    JMP _else_754
_skip_756:
;#CLINE:610
    LDA $25B5
    STA $72
    LDA $25B6
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $25B5
    STA $72
    LDA $25B6
    STA $73
    PLA
    STA $75
    PLA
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
    LDA $25B7
    STA $72
    LDA $25B8
    STA $73
    PLA
    STA $75
    PLA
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
    STA $25B9
    LDA $73
    STA $25BA
_else_754:
;#CLINE:611
    LDA $25B9
    STA $72
    LDA $25BA
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $25BB
    STA $72
    LDA $25BC
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
; optimized dead scratch store
    LDA $73
    SBC $75
    BVC _noov_760
    EOR #$80
_noov_760:
    BMI _rel_t_757
    JMP _rel_f_758
_rel_t_757:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_759
_rel_f_758:
    STZ $72
    STZ $73
_rel_end_759:
    LDA $72
    ORA $73
    BNE _skip_763
    JMP _else_761
_skip_763:
;#CLINE:611
    LDA $25B9
    STA $72
    LDA $25BA
    STA $73
    LDA $72
    STA $25BB
    LDA $73
    STA $25BC
;#CLINE:611
    LDA $25AB
    STA $72
    LDA $25AC
    STA $73
    LDA $72
    STA $25BD
    LDA $73
    STA $25BE
_else_761:
_else_702:
    JMP _for_step_688
_for_end_690:
;#CLINE:614
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25A9
    STA $72
    LDA $25AA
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
    LDA #$53
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA $25BD
    STA $72
    LDA $25BE
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
    RTS

_enemy_update:
;#CLINE:617
;#CLINE:618
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $25C1
; optimized redundant immediate load
    STA $25C2
_for_cond_764:
    LDA $25C1
    STA $72
    LDA $25C2
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $AC
    STA $72
    LDA $AD
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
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
    BVC _noov_771
    EOR #$80
_noov_771:
    BMI _rel_t_768
    JMP _rel_f_769
_rel_t_768:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_770
_rel_f_769:
    STZ $72
    STZ $73
_rel_end_770:
    LDA $72
    ORA $73
    BNE _skip_772
    JMP _for_end_767
_skip_772:
    JMP _for_body_766
_for_step_765:
    LDA $25C1
    STA $72
    LDA $25C2
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $25C1
    LDA $73
    STA $25C2
    JMP _for_cond_764
_for_body_766:
;#CLINE:619
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C1
    STA $72
    LDA $25C2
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
    LDA #$57
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_776
    EOR #$80
_noov_776:
    BMI _rel_f_774
    ORA $78
    BNE _rel_t_773
    JMP _rel_f_774
_rel_t_773:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_775
_rel_f_774:
    STZ $72
    STZ $73
_rel_end_775:
    LDA $72
    ORA $73
    BNE _skip_779
    JMP _else_777
_skip_779:
;#CLINE:619
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C1
    STA $72
    LDA $25C2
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
    LDA #$57
    ADC $7A
    STA $70
    LDA #$25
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
    INY
    LDA ($70),Y
    STA $73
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
    INY
    LDA $73
    STA ($70),Y
    JMP _endif_778
_else_777:
;#CLINE:621
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$03
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$03
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_783
    EOR #$80
_noov_783:
    BPL _rel_t_780
    JMP _rel_f_781
_rel_t_780:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_782
_rel_f_781:
    STZ $72
    STZ $73
_rel_end_782:
    LDA $72
    ORA $73
    BNE _skip_786
    JMP _and_false_784
_skip_786:
    LDA $A0
    STA $72
    LDA $A1
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$01
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_787
    LDA $73
    CMP $75
    BNE _cmp_f_787
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_788
_cmp_f_787:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_788:
    LDA $72
    ORA $73
    BNE _skip_789
    JMP _and_false_784
_skip_789:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_785
_and_false_784:
    STZ $72
    STZ $73
_and_end_785:
    LDA $72
    ORA $73
    BNE _skip_792
    JMP _tern_f_790
_skip_792:
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_791
_tern_f_790:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
_tern_end_791:
    LDA $72
    STA $25C5
    LDA $73
    STA $25C6
;#CLINE:622
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $25C3
; optimized redundant immediate load
    STA $25C4
_for_cond_793:
    LDA $25C3
    STA $72
    LDA $25C4
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $25C5
    STA $72
    LDA $25C6
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
; optimized dead scratch store
    LDA $73
    SBC $75
    BVC _noov_800
    EOR #$80
_noov_800:
    BMI _rel_t_797
    JMP _rel_f_798
_rel_t_797:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_799
_rel_f_798:
    STZ $72
    STZ $73
_rel_end_799:
    LDA $72
    ORA $73
    BNE _skip_801
    JMP _for_end_796
_skip_801:
    JMP _for_body_795
_for_step_794:
    LDA $25C3
    STA $72
    LDA $25C4
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $25C3
    LDA $73
    STA $25C4
    JMP _for_cond_793
_for_body_795:
;#CLINE:623
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C1
    STA $72
    LDA $25C2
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
    LDA #$43
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$0F
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$0F
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$08
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$08
    CMP $74
    BNE _cmp_f_802
    LDA $73
    CMP $75
    BNE _cmp_f_802
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_803
_cmp_f_802:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_803:
    LDA $72
    ORA $73
    BNE _skip_806
    JMP _and_false_804
_skip_806:
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C1
    STA $72
    LDA $25C2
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
    LDA #$4B
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$0F
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$0F
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$08
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$08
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
    BNE _skip_809
    JMP _and_false_804
_skip_809:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_805
_and_false_804:
    STZ $72
    STZ $73
_and_end_805:
    LDA $72
    ORA $73
    BNE _skip_812
    JMP _else_810
_skip_812:
;#CLINE:623
    LDA $25C1
    STA $72
    LDA $25C2
    STA $73
    LDA $72
    STA $25A9
    LDA $73
    STA $25AA
    JSR _enemy_choose
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
_else_810:
;#CLINE:624
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C1
    STA $72
    LDA $25C2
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
    LDA #$53
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
; optimized dead scratch store
    LDA $72
    STA $74
    LDA #$00
    STA $75
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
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
    JMP _else_815
_skip_817:
;#CLINE:624
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C1
    STA $72
    LDA $25C2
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
    LDA #$4B
    ADC $7A
    STA $70
    LDA #$25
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
    INY
    LDA ($70),Y
    STA $73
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
    INY
    LDA $73
    STA ($70),Y
_else_815:
;#CLINE:624
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C1
    STA $72
    LDA $25C2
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
    LDA #$53
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
; optimized dead scratch store
    LDA $72
    STA $74
    LDA #$00
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$01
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
    JMP _else_820
_skip_822:
;#CLINE:624
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C1
    STA $72
    LDA $25C2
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
    LDA #$43
    ADC $7A
    STA $70
    LDA #$25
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
    INY
    LDA ($70),Y
    STA $73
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
    INY
    LDA $73
    STA ($70),Y
_else_820:
;#CLINE:625
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C1
    STA $72
    LDA $25C2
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
    LDA #$53
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
; optimized dead scratch store
    LDA $72
    STA $74
    LDA #$00
    STA $75
    LDA #$02
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$02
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
    JMP _else_825
_skip_827:
;#CLINE:625
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C1
    STA $72
    LDA $25C2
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
    LDA #$4B
    ADC $7A
    STA $70
    LDA #$25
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
    INY
    LDA ($70),Y
    STA $73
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
    INY
    LDA $73
    STA ($70),Y
_else_825:
;#CLINE:625
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C1
    STA $72
    LDA $25C2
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
    LDA #$53
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
; optimized dead scratch store
    LDA $72
    STA $74
    LDA #$00
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$03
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
    JMP _else_830
_skip_832:
;#CLINE:625
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C1
    STA $72
    LDA $25C2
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
    LDA #$43
    ADC $7A
    STA $70
    LDA #$25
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
    INY
    LDA ($70),Y
    STA $73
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
    INY
    LDA $73
    STA ($70),Y
_else_830:
    JMP _for_step_794
_for_end_796:
_endif_778:
    JMP _for_step_765
_for_end_767:
    RTS

_emit_smoke:
;#CLINE:631
    LDA $A4
    STA $72
    LDA $A5
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_836
    EOR #$80
_noov_836:
    BMI _rel_f_834
    ORA $78
    BNE _rel_t_833
    JMP _rel_f_834
_rel_t_833:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_835
_rel_f_834:
    STZ $72
    STZ $73
_rel_end_835:
    LDA $72
    ORA $73
    BEQ _skip_839
    JMP _or_true_837
_skip_839:
    LDA $8A
    STA $72
    LDA $8B
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$05
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$05
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$05
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_843
    EOR #$80
_noov_843:
    BMI _rel_t_840
    JMP _rel_f_841
_rel_t_840:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_842
_rel_f_841:
    STZ $72
    STZ $73
_rel_end_842:
    LDA $72
    ORA $73
    BEQ _skip_844
    JMP _or_true_837
_skip_844:
    STZ $72
    STZ $73
    JMP _or_end_838
_or_true_837:
    LDA #$01
    STA $72
    STZ $73
_or_end_838:
    LDA $72
    ORA $73
    BNE _skip_847
    JMP _else_845
_skip_847:
;#CLINE:631
    RTS
_else_845:
;#CLINE:632
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $A6
    STA $72
    LDA $A7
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
    LDA #$5F
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA $90
    STA $72
    LDA $91
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
    INY
    LDA $73
    STA ($70),Y
;#CLINE:632
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $A6
    STA $72
    LDA $A7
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
    LDA #$65
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA $92
    STA $72
    LDA $93
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
    INY
    LDA $73
    STA ($70),Y
;#CLINE:633
    LDA $94
    STA $72
    LDA $95
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_848
    LDA $73
    CMP $75
    BNE _cmp_f_848
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_849
_cmp_f_848:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_849:
    LDA $72
    ORA $73
    BNE _skip_852
    JMP _else_850
_skip_852:
;#CLINE:633
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $A6
    STA $72
    LDA $A7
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
    LDA #$65
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$0C
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    PLA
    STA $71
    PLA
    STA $70
    LDA #$0C
    PHA
    LDA #$00
    PHA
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
    INY
    LDA $73
    STA ($70),Y
_else_850:
;#CLINE:633
    LDA $94
    STA $72
    LDA $95
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$01
    CMP $74
    BNE _cmp_f_853
    LDA $73
    CMP $75
    BNE _cmp_f_853
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_854
_cmp_f_853:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_854:
    LDA $72
    ORA $73
    BNE _skip_857
    JMP _else_855
_skip_857:
;#CLINE:633
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $A6
    STA $72
    LDA $A7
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
    LDA #$5F
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$0C
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    PLA
    STA $71
    PLA
    STA $70
    LDA #$0C
    PHA
    LDA #$00
    PHA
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
    INY
    LDA $73
    STA ($70),Y
_else_855:
;#CLINE:634
    LDA $94
    STA $72
    LDA $95
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$02
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$02
    CMP $74
    BNE _cmp_f_858
    LDA $73
    CMP $75
    BNE _cmp_f_858
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_859
_cmp_f_858:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_859:
    LDA $72
    ORA $73
    BNE _skip_862
    JMP _else_860
_skip_862:
;#CLINE:634
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $A6
    STA $72
    LDA $A7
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
    LDA #$65
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$0C
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    PLA
    STA $71
    PLA
    STA $70
    LDA #$0C
    PHA
    LDA #$00
    PHA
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
    INY
    LDA $73
    STA ($70),Y
_else_860:
;#CLINE:634
    LDA $94
    STA $72
    LDA $95
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$03
    CMP $74
    BNE _cmp_f_863
    LDA $73
    CMP $75
    BNE _cmp_f_863
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_864
_cmp_f_863:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_864:
    LDA $72
    ORA $73
    BNE _skip_867
    JMP _else_865
_skip_867:
;#CLINE:634
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $A6
    STA $72
    LDA $A7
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
    LDA #$5F
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$0C
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    PLA
    STA $71
    PLA
    STA $70
    LDA #$0C
    PHA
    LDA #$00
    PHA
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
    INY
    LDA $73
    STA ($70),Y
_else_865:
;#CLINE:635
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $A6
    STA $72
    LDA $A7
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
    LDA #$6B
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$6E
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA #$6E
    STA ($70),Y
    INY
    LDA #$00
    STA ($70),Y
;#CLINE:635
    LDA $A6
    STA $72
    LDA $A7
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $A6
    LDA $73
    STA $A7
;#CLINE:635
    LDA $A6
    STA $72
    LDA $A7
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$03
    CMP $74
    BNE _cmp_f_868
    LDA $73
    CMP $75
    BNE _cmp_f_868
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_869
_cmp_f_868:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_869:
    LDA $72
    ORA $73
    BNE _skip_872
    JMP _else_870
_skip_872:
;#CLINE:635
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $A6
; optimized redundant immediate load
    STA $A7
_else_870:
;#CLINE:636
    LDA #$23
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$23
    STA $A4
    LDA #$00
    STA $A5
;#CLINE:636
    LDA #$04
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$04
    PHA
    LDA #$00
    PHA
    LDA $8A
    STA $72
    LDA $8B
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
    STA $8A
    LDA $73
    STA $8B
;#CLINE:636
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $AE
    LDA #$00
    STA $AF
;#CLINE:636
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA #$04
    STA $DC
    LDA #$00
    STA $DD
    JSR _sound
    LDA $76
    STA $72
    LDA $77
    STA $73
    RTS

_crash:
;#CLINE:639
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
;#CLINE:639
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $AE
    LDA #$00
    STA $AF
;#CLINE:639
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA #$02
    STA $DC
    LDA #$00
    STA $DD
    JSR _sound
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:640
    LDA $84
    STA $72
    LDA $85
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_873
    LDA $73
    CMP $75
    BNE _cmp_f_873
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_874
_cmp_f_873:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_874:
    LDA $72
    ORA $73
    BNE _skip_877
    JMP _else_875
_skip_877:
;#CLINE:641
    LDA #$05
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$05
    STA $80
    LDA #$00
    STA $81
;#CLINE:641
    LDA #$5A
    STA $72
    LDA #$00
    STA $73
    LDA #$5A
    STA $B0
    LDA #$00
    STA $B1
;#CLINE:641
    JSR _title_clear
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:641
    LDA #<_str_878
    STA $72
    LDA #>_str_878
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$08
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$08
    STA $62
    LDA #$00
    STA $63
    LDA #$09
    STA $72
    LDA #$00
    STA $73
    LDA #$09
    STA $64
    LDA #$00
    STA $65
    JSR _put_string
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:642
    LDA #<_str_879
    STA $72
    LDA #>_str_879
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$0A
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0A
    STA $62
    LDA #$00
    STA $63
    LDA #$0D
    STA $72
    LDA #$00
    STA $73
    LDA #$0D
    STA $64
    LDA #$00
    STA $65
    JSR _put_string
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:642
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$04
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$04
    STA $62
    LDA #$00
    STA $63
    LDA #$0E
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0E
    STA $64
    LDA #$00
    STA $65
    LDA #$0F
    STA $72
    LDA #$00
    STA $73
    LDA #$0F
    STA $66
    LDA #$00
    STA $67
    JSR _put_number
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:642
    LDA #<_str_880
    STA $72
    LDA #>_str_880
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$0A
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0A
    STA $62
    LDA #$00
    STA $63
    LDA #$15
    STA $72
    LDA #$00
    STA $73
    LDA #$15
    STA $64
    LDA #$00
    STA $65
    JSR _put_string
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _endif_876
_else_875:
;#CLINE:643
    LDA #$50
    STA $72
    LDA #$00
    STA $73
    LDA #$50
    STA $8A
    LDA #$00
    STA $8B
;#CLINE:643
    JSR _respawn
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:643
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $80
    LDA #$00
    STA $81
;#CLINE:643
    LDA #$5A
    STA $72
    LDA #$00
    STA $73
    LDA #$5A
    STA $B0
    LDA #$00
    STA $B1
_endif_876:
    RTS

_collisions:
;#CLINE:646
;#CLINE:647
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $25C7
; optimized redundant immediate load
    STA $25C8
_for_cond_881:
    LDA $25C7
    STA $72
    LDA $25C8
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$0A
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0A
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$0A
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_888
    EOR #$80
_noov_888:
    BMI _rel_t_885
    JMP _rel_f_886
_rel_t_885:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_887
_rel_f_886:
    STZ $72
    STZ $73
_rel_end_887:
    LDA $72
    ORA $73
    BNE _skip_889
    JMP _for_end_884
_skip_889:
    JMP _for_body_883
_for_step_882:
    LDA $25C7
    STA $72
    LDA $25C8
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $25C7
    LDA $73
    STA $25C8
    JMP _for_cond_881
_for_body_883:
;#CLINE:648
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C7
    STA $72
    LDA $25C8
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
    LDA #$2F
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
; optimized dead scratch store
    LDA $72
    ORA #$00
    BNE _skip_892
    JMP _not_z_890
_skip_892:
    STZ $72
    STZ $73
    JMP _not_end_891
_not_z_890:
    LDA #$01
    STA $72
    STZ $73
_not_end_891:
    LDA $72
    ORA $73
    BNE _skip_895
    JMP _else_893
_skip_895:
;#CLINE:649
    LDA $90
    STA $72
    LDA $91
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C7
    STA $72
    LDA $25C8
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
    LDA #$07
    ADC $7A
    STA $70
    LDA #$25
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
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    LDA $72
    STA $25CB
    LDA $73
    STA $25CC
;#CLINE:649
    LDA $25CB
    STA $72
    LDA $25CC
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_899
    EOR #$80
_noov_899:
    BMI _rel_t_896
    JMP _rel_f_897
_rel_t_896:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_898
_rel_f_897:
    STZ $72
    STZ $73
_rel_end_898:
    LDA $72
    ORA $73
    BNE _skip_902
    JMP _else_900
_skip_902:
;#CLINE:649
    LDA $25CB
    STA $72
    LDA $25CC
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $25CB
    LDA $73
    STA $25CC
_else_900:
;#CLINE:650
    LDA $92
    STA $72
    LDA $93
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C7
    STA $72
    LDA $25C8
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
    LDA #$1B
    ADC $7A
    STA $70
    LDA #$25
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
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    LDA $72
    STA $25CD
    LDA $73
    STA $25CE
;#CLINE:650
    LDA $25CD
    STA $72
    LDA $25CE
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_906
    EOR #$80
_noov_906:
    BMI _rel_t_903
    JMP _rel_f_904
_rel_t_903:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_905
_rel_f_904:
    STZ $72
    STZ $73
_rel_end_905:
    LDA $72
    ORA $73
    BNE _skip_909
    JMP _else_907
_skip_909:
;#CLINE:650
    LDA $25CD
    STA $72
    LDA $25CE
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $25CD
    LDA $73
    STA $25CE
_else_907:
;#CLINE:651
    LDA $25CB
    STA $72
    LDA $25CC
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$09
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$09
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$09
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_913
    EOR #$80
_noov_913:
    BMI _rel_t_910
    JMP _rel_f_911
_rel_t_910:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_912
_rel_f_911:
    STZ $72
    STZ $73
_rel_end_912:
    LDA $72
    ORA $73
    BNE _skip_916
    JMP _and_false_914
_skip_916:
    LDA $25CD
    STA $72
    LDA $25CE
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$09
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$09
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$09
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_920
    EOR #$80
_noov_920:
    BMI _rel_t_917
    JMP _rel_f_918
_rel_t_917:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_919
_rel_f_918:
    STZ $72
    STZ $73
_rel_end_919:
    LDA $72
    ORA $73
    BNE _skip_921
    JMP _and_false_914
_skip_921:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_915
_and_false_914:
    STZ $72
    STZ $73
_and_end_915:
    LDA $72
    ORA $73
    BNE _skip_924
    JMP _else_922
_skip_924:
;#CLINE:652
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C7
    STA $72
    LDA $25C8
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
    LDA #$2F
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA #$01
    STA ($70),Y
;#CLINE:652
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
;#CLINE:652
    LDA $8E
    STA $72
    LDA $8F
    STA $73
    LDA $72
    ORA $73
    BNE _skip_927
    JMP _tern_f_925
_skip_927:
    LDA #$C8
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_926
_tern_f_925:
    LDA #$64
    STA $72
    LDA #$00
    STA $73
_tern_end_926:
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
;#CLINE:653
    LDA $25C7
    STA $72
    LDA $25C8
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_928
    LDA $73
    CMP $75
    BNE _cmp_f_928
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_929
_cmp_f_928:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_929:
    LDA $72
    ORA $73
    BNE _skip_932
    JMP _else_930
_skip_932:
;#CLINE:653
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $8E
    LDA #$00
    STA $8F
;#CLINE:653
    LDA #$C8
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$C8
    PHA
    LDA #$00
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
;#CLINE:653
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA #$03
    STA $DC
    LDA #$00
    STA $DD
    JSR _sound
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
    JMP _endif_931
_else_930:
;#CLINE:654
    LDA $25C7
    STA $72
    LDA $25C8
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$09
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$09
    CMP $74
    BNE _cmp_f_933
    LDA $73
    CMP $75
    BNE _cmp_f_933
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_934
_cmp_f_933:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_934:
    LDA $72
    ORA $73
    BNE _skip_937
    JMP _else_935
_skip_937:
;#CLINE:654
    LDA #$19
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$19
    PHA
    LDA #$00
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
;#CLINE:654
    LDA $8A
    STA $72
    LDA $8B
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$63
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$63
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$63
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_941
    EOR #$80
_noov_941:
    BMI _rel_f_939
    ORA $78
    BNE _rel_t_938
    JMP _rel_f_939
_rel_t_938:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_940
_rel_f_939:
    STZ $72
    STZ $73
_rel_end_940:
    LDA $72
    ORA $73
    BNE _skip_944
    JMP _else_942
_skip_944:
;#CLINE:654
    LDA #$63
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$63
    STA $8A
    LDA #$00
    STA $8B
_else_942:
;#CLINE:654
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    LDA #$03
    STA $DC
    LDA #$00
    STA $DD
    JSR _sound
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
    JMP _endif_936
_else_935:
;#CLINE:655
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA #$01
    STA $DC
    LDA #$00
    STA $DD
    JSR _sound
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
_endif_936:
_endif_931:
;#CLINE:656
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$0F
; optimized dead scratch store
    LDA #$27
; optimized dead scratch store
    LDA #$0F
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$27
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$0F
    STA $78
    LDA $73
    SBC #$27
    BVC _noov_948
    EOR #$80
_noov_948:
    BMI _rel_f_946
    ORA $78
    BNE _rel_t_945
    JMP _rel_f_946
_rel_t_945:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_947
_rel_f_946:
    STZ $72
    STZ $73
_rel_end_947:
    LDA $72
    ORA $73
    BNE _skip_951
    JMP _else_949
_skip_951:
;#CLINE:656
    LDA #$0F
; optimized dead scratch store
    LDA #$27
; optimized dead scratch store
    LDA #$0F
    STA $86
    LDA #$27
    STA $87
_else_949:
;#CLINE:656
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
    BVC _noov_955
    EOR #$80
_noov_955:
    BMI _rel_f_953
    ORA $78
    BNE _rel_t_952
    JMP _rel_f_953
_rel_t_952:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_954
_rel_f_953:
    STZ $72
    STZ $73
_rel_end_954:
    LDA $72
    ORA $73
    BNE _skip_958
    JMP _else_956
_skip_958:
;#CLINE:656
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    STA $88
    LDA $73
    STA $89
_else_956:
;#CLINE:657
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $AE
    LDA #$00
    STA $AF
;#CLINE:657
    LDA #$35
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$35
    PHA
    LDA #$00
    PHA
    LDA $25C7
    STA $72
    LDA $25C8
    STA $73
    PLA
    STA $75
    PLA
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
    STA $D2
    LDA $73
    STA $D3
    JSR _hide
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:657
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C7
    STA $72
    LDA $25C8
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
    LDA #$39
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA #$00
    STA ($70),Y
_else_922:
_else_893:
    JMP _for_step_882
_for_end_884:
;#CLINE:661
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $25C7
; optimized redundant immediate load
    STA $25C8
_for_cond_959:
    LDA $25C7
    STA $72
    LDA $25C8
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $AC
    STA $72
    LDA $AD
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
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
    BVC _noov_966
    EOR #$80
_noov_966:
    BMI _rel_t_963
    JMP _rel_f_964
_rel_t_963:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_965
_rel_f_964:
    STZ $72
    STZ $73
_rel_end_965:
    LDA $72
    ORA $73
    BNE _skip_967
    JMP _for_end_962
_skip_967:
    JMP _for_body_961
_for_step_960:
    LDA $25C7
    STA $72
    LDA $25C8
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $25C7
    LDA $73
    STA $25C8
    JMP _for_cond_959
_for_body_961:
;#CLINE:662
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C7
    STA $72
    LDA $25C8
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
    LDA #$57
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_968
    LDA $73
    CMP $75
    BNE _cmp_f_968
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_969
_cmp_f_968:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_969:
    LDA $72
    ORA $73
    BNE _skip_972
    JMP _else_970
_skip_972:
;#CLINE:663
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $25C9
; optimized redundant immediate load
    STA $25CA
_for_cond_973:
    LDA $25C9
    STA $72
    LDA $25CA
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$03
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$03
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_980
    EOR #$80
_noov_980:
    BMI _rel_t_977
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
    BNE _skip_981
    JMP _for_end_976
_skip_981:
    JMP _for_body_975
_for_step_974:
    LDA $25C9
    STA $72
    LDA $25CA
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $25C9
    LDA $73
    STA $25CA
    JMP _for_cond_973
_for_body_975:
;#CLINE:664
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C9
    STA $72
    LDA $25CA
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
    LDA #$6B
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_985
    EOR #$80
_noov_985:
    BMI _rel_f_983
    ORA $78
    BNE _rel_t_982
    JMP _rel_f_983
_rel_t_982:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_984
_rel_f_983:
    STZ $72
    STZ $73
_rel_end_984:
    LDA $72
    ORA $73
    BNE _skip_988
    JMP _else_986
_skip_988:
;#CLINE:665
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C7
    STA $72
    LDA $25C8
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
    LDA #$43
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C9
    STA $72
    LDA $25CA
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
    LDA #$5F
    ADC $7A
    STA $70
    LDA #$25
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
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    LDA $72
    STA $25CB
    LDA $73
    STA $25CC
;#CLINE:665
    LDA $25CB
    STA $72
    LDA $25CC
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_992
    EOR #$80
_noov_992:
    BMI _rel_t_989
    JMP _rel_f_990
_rel_t_989:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_991
_rel_f_990:
    STZ $72
    STZ $73
_rel_end_991:
    LDA $72
    ORA $73
    BNE _skip_995
    JMP _else_993
_skip_995:
;#CLINE:665
    LDA $25CB
    STA $72
    LDA $25CC
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $25CB
    LDA $73
    STA $25CC
_else_993:
;#CLINE:666
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C7
    STA $72
    LDA $25C8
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
    LDA #$4B
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C9
    STA $72
    LDA $25CA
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
    LDA #$65
    ADC $7A
    STA $70
    LDA #$25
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
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    LDA $72
    STA $25CD
    LDA $73
    STA $25CE
;#CLINE:666
    LDA $25CD
    STA $72
    LDA $25CE
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_999
    EOR #$80
_noov_999:
    BMI _rel_t_996
    JMP _rel_f_997
_rel_t_996:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_998
_rel_f_997:
    STZ $72
    STZ $73
_rel_end_998:
    LDA $72
    ORA $73
    BNE _skip_1002
    JMP _else_1000
_skip_1002:
;#CLINE:666
    LDA $25CD
    STA $72
    LDA $25CE
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $25CD
    LDA $73
    STA $25CE
_else_1000:
;#CLINE:667
    LDA $25CB
    STA $72
    LDA $25CC
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$0F
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0F
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$0F
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_1006
    EOR #$80
_noov_1006:
    BMI _rel_t_1003
    JMP _rel_f_1004
_rel_t_1003:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1005
_rel_f_1004:
    STZ $72
    STZ $73
_rel_end_1005:
    LDA $72
    ORA $73
    BNE _skip_1009
    JMP _and_false_1007
_skip_1009:
    LDA $25CD
    STA $72
    LDA $25CE
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$0F
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0F
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$0F
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_1013
    EOR #$80
_noov_1013:
    BMI _rel_t_1010
    JMP _rel_f_1011
_rel_t_1010:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1012
_rel_f_1011:
    STZ $72
    STZ $73
_rel_end_1012:
    LDA $72
    ORA $73
    BNE _skip_1014
    JMP _and_false_1007
_skip_1014:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_1008
_and_false_1007:
    STZ $72
    STZ $73
_and_end_1008:
    LDA $72
    ORA $73
    BNE _skip_1017
    JMP _else_1015
_skip_1017:
;#CLINE:667
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C7
    STA $72
    LDA $25C8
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
    LDA #$57
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$64
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA #$64
    STA ($70),Y
    INY
    LDA #$00
    STA ($70),Y
;#CLINE:667
; optimized redundant immediate load
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $DC
; optimized redundant immediate load
    STA $DD
    JSR _sound
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
_else_1015:
_else_986:
    JMP _for_step_974
_for_end_976:
;#CLINE:670
    LDA $A2
    STA $72
    LDA $A3
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_1018
    LDA $73
    CMP $75
    BNE _cmp_f_1018
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_1019
_cmp_f_1018:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_1019:
    LDA $72
    ORA $73
    BNE _skip_1022
    JMP _and_false_1020
_skip_1022:
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C7
    STA $72
    LDA $25C8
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
    LDA #$57
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_1023
    LDA $73
    CMP $75
    BNE _cmp_f_1023
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_1024
_cmp_f_1023:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_1024:
    LDA $72
    ORA $73
    BNE _skip_1025
    JMP _and_false_1020
_skip_1025:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_1021
_and_false_1020:
    STZ $72
    STZ $73
_and_end_1021:
    LDA $72
    ORA $73
    BNE _skip_1028
    JMP _else_1026
_skip_1028:
;#CLINE:671
    LDA $90
    STA $72
    LDA $91
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C7
    STA $72
    LDA $25C8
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
    LDA #$43
    ADC $7A
    STA $70
    LDA #$25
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
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    LDA $72
    STA $25CB
    LDA $73
    STA $25CC
;#CLINE:671
    LDA $25CB
    STA $72
    LDA $25CC
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_1032
    EOR #$80
_noov_1032:
    BMI _rel_t_1029
    JMP _rel_f_1030
_rel_t_1029:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1031
_rel_f_1030:
    STZ $72
    STZ $73
_rel_end_1031:
    LDA $72
    ORA $73
    BNE _skip_1035
    JMP _else_1033
_skip_1035:
;#CLINE:671
    LDA $25CB
    STA $72
    LDA $25CC
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $25CB
    LDA $73
    STA $25CC
_else_1033:
;#CLINE:672
    LDA $92
    STA $72
    LDA $93
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25C7
    STA $72
    LDA $25C8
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
    LDA #$4B
    ADC $7A
    STA $70
    LDA #$25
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
    SEC
    LDA $72
    SBC $74
    STA $72
    LDA $73
    SBC $75
    STA $73
    LDA $72
    STA $25CD
    LDA $73
    STA $25CE
;#CLINE:672
    LDA $25CD
    STA $72
    LDA $25CE
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_1039
    EOR #$80
_noov_1039:
    BMI _rel_t_1036
    JMP _rel_f_1037
_rel_t_1036:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1038
_rel_f_1037:
    STZ $72
    STZ $73
_rel_end_1038:
    LDA $72
    ORA $73
    BNE _skip_1042
    JMP _else_1040
_skip_1042:
;#CLINE:672
    LDA $25CD
    STA $72
    LDA $25CE
    STA $73
    SEC
    LDA #$00
    SBC $72
    STA $72
    LDA #$00
    SBC $73
    STA $73
    LDA $72
    STA $25CD
    LDA $73
    STA $25CE
_else_1040:
;#CLINE:673
    LDA $25CB
    STA $72
    LDA $25CC
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$0B
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0B
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$0B
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_1046
    EOR #$80
_noov_1046:
    BMI _rel_t_1043
    JMP _rel_f_1044
_rel_t_1043:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1045
_rel_f_1044:
    STZ $72
    STZ $73
_rel_end_1045:
    LDA $72
    ORA $73
    BNE _skip_1049
    JMP _and_false_1047
_skip_1049:
    LDA $25CD
    STA $72
    LDA $25CE
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$0B
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0B
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$0B
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_1053
    EOR #$80
_noov_1053:
    BMI _rel_t_1050
    JMP _rel_f_1051
_rel_t_1050:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1052
_rel_f_1051:
    STZ $72
    STZ $73
_rel_end_1052:
    LDA $72
    ORA $73
    BNE _skip_1054
    JMP _and_false_1047
_skip_1054:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_1048
_and_false_1047:
    STZ $72
    STZ $73
_and_end_1048:
    LDA $72
    ORA $73
    BNE _skip_1057
    JMP _else_1055
_skip_1057:
;#CLINE:673
    JSR _crash
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:673
    RTS
_else_1055:
_else_1026:
_else_970:
    JMP _for_step_960
_for_end_962:
    RTS

_update_game:
;#CLINE:679
;#CLINE:680
    LDA $9C
    STA $72
    LDA $9D
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$10
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$10
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    ORA $73
    BNE _skip_1060
    JMP _else_1058
_skip_1060:
;#CLINE:680
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $96
; optimized redundant immediate load
    STA $97
_else_1058:
;#CLINE:680
    LDA $9C
    STA $72
    LDA $9D
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$20
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$20
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    ORA $73
    BNE _skip_1063
    JMP _else_1061
_skip_1063:
;#CLINE:680
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $96
    LDA #$00
    STA $97
_else_1061:
;#CLINE:681
    LDA $9C
    STA $72
    LDA $9D
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$40
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$40
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    ORA $73
    BNE _skip_1066
    JMP _else_1064
_skip_1066:
;#CLINE:681
    LDA #$02
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$02
    STA $96
    LDA #$00
    STA $97
_else_1064:
;#CLINE:681
    LDA $9C
    STA $72
    LDA $9D
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$80
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$80
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    ORA $73
    BNE _skip_1069
    JMP _else_1067
_skip_1069:
;#CLINE:681
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$03
    STA $96
    LDA #$00
    STA $97
_else_1067:
;#CLINE:682
    LDA $A2
    STA $72
    LDA $A3
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_1073
    EOR #$80
_noov_1073:
    BMI _rel_f_1071
    ORA $78
    BNE _rel_t_1070
    JMP _rel_f_1071
_rel_t_1070:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1072
_rel_f_1071:
    STZ $72
    STZ $73
_rel_end_1072:
    LDA $72
    ORA $73
    BNE _skip_1076
    JMP _else_1074
_skip_1076:
;#CLINE:682
    LDA $A2
    STA $72
    LDA $A3
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $A2
    LDA $73
    STA $A3
_else_1074:
;#CLINE:682
    LDA $A4
    STA $72
    LDA $A5
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_1080
    EOR #$80
_noov_1080:
    BMI _rel_f_1078
    ORA $78
    BNE _rel_t_1077
    JMP _rel_f_1078
_rel_t_1077:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1079
_rel_f_1078:
    STZ $72
    STZ $73
_rel_end_1079:
    LDA $72
    ORA $73
    BNE _skip_1083
    JMP _else_1081
_skip_1083:
;#CLINE:682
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
_else_1081:
;#CLINE:683
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $25CF
; optimized redundant immediate load
    STA $25D0
_for_cond_1084:
    LDA $25CF
    STA $72
    LDA $25D0
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$03
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$03
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_1091
    EOR #$80
_noov_1091:
    BMI _rel_t_1088
    JMP _rel_f_1089
_rel_t_1088:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1090
_rel_f_1089:
    STZ $72
    STZ $73
_rel_end_1090:
    LDA $72
    ORA $73
    BNE _skip_1092
    JMP _for_end_1087
_skip_1092:
    JMP _for_body_1086
_for_step_1085:
    LDA $25CF
    STA $72
    LDA $25D0
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $25CF
    LDA $73
    STA $25D0
    JMP _for_cond_1084
_for_body_1086:
;#CLINE:683
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25CF
    STA $72
    LDA $25D0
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
    LDA #$6B
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_1096
    EOR #$80
_noov_1096:
    BMI _rel_f_1094
    ORA $78
    BNE _rel_t_1093
    JMP _rel_f_1094
_rel_t_1093:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1095
_rel_f_1094:
    STZ $72
    STZ $73
_rel_end_1095:
    LDA $72
    ORA $73
    BNE _skip_1099
    JMP _else_1097
_skip_1099:
;#CLINE:683
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25CF
    STA $72
    LDA $25D0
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
    LDA #$6B
    ADC $7A
    STA $70
    LDA #$25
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
    INY
    LDA ($70),Y
    STA $73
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
    INY
    LDA $73
    STA ($70),Y
_else_1097:
    JMP _for_step_1085
_for_end_1087:
;#CLINE:684
    LDA $9E
    STA $72
    LDA $9F
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$01
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    ORA $73
    BNE _skip_1102
    JMP _else_1100
_skip_1102:
;#CLINE:684
    JSR _emit_smoke
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_1100:
;#CLINE:685
    JSR _move_player
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:685
    JSR _enemy_update
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:685
    JSR _collisions
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:685
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$02
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$02
    CMP $74
    BNE _cmp_f_1103
    LDA $73
    CMP $75
    BNE _cmp_f_1103
    LDA #$00
    STA $72
    STZ $73
    JMP _cmp_end_1104
_cmp_f_1103:
    LDA #$01
    STA $72
    STZ $73
_cmp_end_1104:
    LDA $72
    ORA $73
    BNE _skip_1107
    JMP _else_1105
_skip_1107:
;#CLINE:685
    RTS
_else_1105:
;#CLINE:686
    LDA $A8
    STA $72
    LDA $A9
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $A8
    LDA $73
    STA $A9
;#CLINE:686
    LDA $A8
    STA $72
    LDA $A9
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$3C
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$3C
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$3C
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_1111
    EOR #$80
_noov_1111:
    BPL _rel_t_1108
    JMP _rel_f_1109
_rel_t_1108:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1110
_rel_f_1109:
    STZ $72
    STZ $73
_rel_end_1110:
    LDA $72
    ORA $73
    BNE _skip_1114
    JMP _else_1112
_skip_1114:
;#CLINE:686
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $A8
; optimized redundant immediate load
    STA $A9
;#CLINE:686
    LDA $8A
    STA $72
    LDA $8B
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_1118
    EOR #$80
_noov_1118:
    BMI _rel_f_1116
    ORA $78
    BNE _rel_t_1115
    JMP _rel_f_1116
_rel_t_1115:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1117
_rel_f_1116:
    STZ $72
    STZ $73
_rel_end_1117:
    LDA $72
    ORA $73
    BNE _skip_1121
    JMP _else_1119
_skip_1121:
;#CLINE:686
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
_else_1119:
;#CLINE:686
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $AE
    LDA #$00
    STA $AF
_else_1112:
;#CLINE:687
    LDA $8A
    STA $72
    LDA $8B
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_1122
    LDA $73
    CMP $75
    BNE _cmp_f_1122
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_1123
_cmp_f_1122:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_1123:
    LDA $72
    ORA $73
    BNE _skip_1126
    JMP _else_1124
_skip_1126:
;#CLINE:687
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
;#CLINE:687
    LDA $AA
    STA $72
    LDA $AB
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$B4
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$B4
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$B4
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_1130
    EOR #$80
_noov_1130:
    BPL _rel_t_1127
    JMP _rel_f_1128
_rel_t_1127:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1129
_rel_f_1128:
    STZ $72
    STZ $73
_rel_end_1129:
    LDA $72
    ORA $73
    BNE _skip_1133
    JMP _else_1131
_skip_1133:
;#CLINE:687
    JSR _crash
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:687
    RTS
_else_1131:
    JMP _endif_1125
_else_1124:
;#CLINE:688
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $AA
; optimized redundant immediate load
    STA $AB
_endif_1125:
;#CLINE:689
    LDA $8C
    STA $72
    LDA $8D
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_1134
    LDA $73
    CMP $75
    BNE _cmp_f_1134
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_1135
_cmp_f_1134:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_1135:
    LDA $72
    ORA $73
    BNE _skip_1138
    JMP _else_1136
_skip_1138:
;#CLINE:690
    LDA #$04
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$04
    STA $80
    LDA #$00
    STA $81
;#CLINE:690
    LDA #$5A
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$5A
    STA $B0
    LDA #$00
    STA $B1
;#CLINE:690
    LDA $8A
    STA $72
    LDA $8B
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$05
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$05
    LDX $74
    STX $72
    STA $74
    LDA #$00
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
;#CLINE:690
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$0F
; optimized dead scratch store
    LDA #$27
; optimized dead scratch store
    LDA #$0F
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$27
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$0F
    STA $78
    LDA $73
    SBC #$27
    BVC _noov_1142
    EOR #$80
_noov_1142:
    BMI _rel_f_1140
    ORA $78
    BNE _rel_t_1139
    JMP _rel_f_1140
_rel_t_1139:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1141
_rel_f_1140:
    STZ $72
    STZ $73
_rel_end_1141:
    LDA $72
    ORA $73
    BNE _skip_1145
    JMP _else_1143
_skip_1145:
;#CLINE:690
    LDA #$0F
; optimized dead scratch store
    LDA #$27
; optimized dead scratch store
    LDA #$0F
    STA $86
    LDA #$27
    STA $87
_else_1143:
;#CLINE:691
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
    BVC _noov_1149
    EOR #$80
_noov_1149:
    BMI _rel_f_1147
    ORA $78
    BNE _rel_t_1146
    JMP _rel_f_1147
_rel_t_1146:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1148
_rel_f_1147:
    STZ $72
    STZ $73
_rel_end_1148:
    LDA $72
    ORA $73
    BNE _skip_1152
    JMP _else_1150
_skip_1152:
;#CLINE:691
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    STA $88
    LDA $73
    STA $89
_else_1150:
;#CLINE:691
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $AE
    LDA #$00
    STA $AF
;#CLINE:691
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA #$05
    STA $DC
    LDA #$00
    STA $DD
    JSR _sound
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_1136:
    RTS

_world_sprite:
;#CLINE:695
    LDA $98
    STA $72
    LDA $99
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $25D3
    STA $72
    LDA $25D4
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
    STA $25D3
    LDA $73
    STA $25D4
;#CLINE:695
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $25D5
    STA $72
    LDA $25D6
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
    STA $25D5
    LDA $73
    STA $25D6
;#CLINE:696
    LDA $25D3
    STA $72
    LDA $25D4
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$08
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    SEC
; optimized redundant immediate load
    SBC #$08
    STA $72
    LDA #$00
    SBC #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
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
    BVC _noov_1156
    EOR #$80
_noov_1156:
    BPL _rel_t_1153
    JMP _rel_f_1154
_rel_t_1153:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1155
_rel_f_1154:
    STZ $72
    STZ $73
_rel_end_1155:
    LDA $72
    ORA $73
    BNE _skip_1159
    JMP _and_false_1157
_skip_1159:
    LDA $25D3
    STA $72
    LDA $25D4
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$08
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$08
    LDX $74
    STX $72
    STA $74
    LDA #$01
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$08
    STA $78
    LDA $73
    SBC #$01
    BVC _noov_1163
    EOR #$80
_noov_1163:
    BMI _rel_t_1160
    JMP _rel_f_1161
_rel_t_1160:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1162
_rel_f_1161:
    STZ $72
    STZ $73
_rel_end_1162:
    LDA $72
    ORA $73
    BNE _skip_1164
    JMP _and_false_1157
_skip_1164:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_1158
_and_false_1157:
    STZ $72
    STZ $73
_and_end_1158:
    LDA $72
    ORA $73
    BNE _skip_1167
    JMP _and_false_1165
_skip_1167:
    LDA $25D5
    STA $72
    LDA $25D6
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$08
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$08
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$08
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_1171
    EOR #$80
_noov_1171:
    BPL _rel_t_1168
    JMP _rel_f_1169
_rel_t_1168:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1170
_rel_f_1169:
    STZ $72
    STZ $73
_rel_end_1170:
    LDA $72
    ORA $73
    BNE _skip_1172
    JMP _and_false_1165
_skip_1172:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_1166
_and_false_1165:
    STZ $72
    STZ $73
_and_end_1166:
    LDA $72
    ORA $73
    BNE _skip_1175
    JMP _and_false_1173
_skip_1175:
    LDA $25D5
    STA $72
    LDA $25D6
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$F8
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$F8
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$F8
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_1179
    EOR #$80
_noov_1179:
    BMI _rel_t_1176
    JMP _rel_f_1177
_rel_t_1176:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1178
_rel_f_1177:
    STZ $72
    STZ $73
_rel_end_1178:
    LDA $72
    ORA $73
    BNE _skip_1180
    JMP _and_false_1173
_skip_1180:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_1174
_and_false_1173:
    STZ $72
    STZ $73
_and_end_1174:
    LDA $72
    ORA $73
    BNE _skip_1183
    JMP _else_1181
_skip_1183:
;#CLINE:696
    LDA $25D1
    STA $72
    LDA $25D2
    STA $73
    LDA $72
    STA $C8
    LDA $73
    STA $C9
    LDA $25D3
    STA $72
    LDA $25D4
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$08
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$08
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$08
    STA $72
    LDA $73
    SBC #$00
    STA $73
    LDA $72
    STA $CA
    LDA $73
    STA $CB
    LDA $25D5
    STA $72
    LDA $25D6
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$08
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$08
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$08
    STA $72
    LDA $73
    SBC #$00
    STA $73
    LDA $72
    STA $CC
    LDA $73
    STA $CD
    LDA $25D7
    STA $72
    LDA $25D8
    STA $73
    LDA $72
    STA $CE
    LDA $73
    STA $CF
    LDA $25D9
    STA $72
    LDA $25DA
    STA $73
    LDA $72
    STA $D0
    LDA $73
    STA $D1
    JSR _sprite
    LDA $76
    STA $72
    LDA $77
    STA $73
    JMP _endif_1182
_else_1181:
;#CLINE:697
    LDA $25D1
    STA $72
    LDA $25D2
    STA $73
    LDA $72
    STA $D2
    LDA $73
    STA $D3
    JSR _hide
    LDA $76
    STA $72
    LDA $77
    STA $73
_endif_1182:
    RTS

_render:
;#CLINE:700
;#CLINE:701
    LDA $90
    STA $72
    LDA $91
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$80
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$80
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$80
    STA $72
    LDA $73
    SBC #$00
    STA $73
    LDA $72
    STA $98
    LDA $73
    STA $99
;#CLINE:701
    LDA $98
    STA $72
    LDA $99
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_1187
    EOR #$80
_noov_1187:
    BMI _rel_t_1184
    JMP _rel_f_1185
_rel_t_1184:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1186
_rel_f_1185:
    STZ $72
    STZ $73
_rel_end_1186:
    LDA $72
    ORA $73
    BNE _skip_1190
    JMP _else_1188
_skip_1190:
;#CLINE:701
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $98
; optimized redundant immediate load
    STA $99
_else_1188:
;#CLINE:701
    LDA $98
    STA $72
    LDA $99
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$F0
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$F0
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$F0
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_1194
    EOR #$80
_noov_1194:
    BMI _rel_f_1192
    ORA $78
    BNE _rel_t_1191
    JMP _rel_f_1192
_rel_t_1191:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1193
_rel_f_1192:
    STZ $72
    STZ $73
_rel_end_1193:
    LDA $72
    ORA $73
    BNE _skip_1197
    JMP _else_1195
_skip_1197:
;#CLINE:701
    LDA #$F0
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$F0
    STA $98
    LDA #$00
    STA $99
_else_1195:
;#CLINE:702
    LDA $92
    STA $72
    LDA $93
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$78
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$78
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$78
    STA $72
    LDA $73
    SBC #$00
    STA $73
    LDA $72
    STA $9A
    LDA $73
    STA $9B
;#CLINE:702
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_1201
    EOR #$80
_noov_1201:
    BMI _rel_t_1198
    JMP _rel_f_1199
_rel_t_1198:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1200
_rel_f_1199:
    STZ $72
    STZ $73
_rel_end_1200:
    LDA $72
    ORA $73
    BNE _skip_1204
    JMP _else_1202
_skip_1204:
;#CLINE:702
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $9A
; optimized redundant immediate load
    STA $9B
_else_1202:
;#CLINE:702
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$A0
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$A0
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$A0
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_1208
    EOR #$80
_noov_1208:
    BMI _rel_f_1206
    ORA $78
    BNE _rel_t_1205
    JMP _rel_f_1206
_rel_t_1205:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1207
_rel_f_1206:
    STZ $72
    STZ $73
_rel_end_1207:
    LDA $72
    ORA $73
    BNE _skip_1211
    JMP _else_1209
_skip_1211:
;#CLINE:702
    LDA #$A0
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$A0
    STA $9A
    LDA #$00
    STA $9B
_else_1209:
;#CLINE:703
    LDA #$B8
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$B8
    STA $25DD
    LDA #$00
    STA $25DE
;#CLINE:704
    LDA $90
    STA $72
    LDA $91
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
    STA $72
    LDA $73
    SBC $75
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$B0
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$B0
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$B0
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_1215
    EOR #$80
_noov_1215:
    BMI _rel_f_1213
    ORA $78
    BNE _rel_t_1212
    JMP _rel_f_1213
_rel_t_1212:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1214
_rel_f_1213:
    STZ $72
    STZ $73
_rel_end_1214:
    LDA $72
    ORA $73
    BNE _skip_1218
    JMP _and_false_1216
_skip_1218:
    LDA $92
    STA $72
    LDA $93
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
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
    STA $74
    LDA $73
    STA $75
    LDA #$68
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$68
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$68
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_1222
    EOR #$80
_noov_1222:
    BMI _rel_t_1219
    JMP _rel_f_1220
_rel_t_1219:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1221
_rel_f_1220:
    STZ $72
    STZ $73
_rel_end_1221:
    LDA $72
    ORA $73
    BNE _skip_1223
    JMP _and_false_1216
_skip_1223:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_1217
_and_false_1216:
    STZ $72
    STZ $73
_and_end_1217:
    LDA $72
    ORA $73
    BNE _skip_1226
    JMP _else_1224
_skip_1226:
;#CLINE:704
    LDA #$08
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$08
    STA $25DD
    LDA #$00
    STA $25DE
_else_1224:
;#CLINE:705
    LDA $C2
    STA $72
    LDA $C3
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $25DD
    STA $72
    LDA $25DE
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_1227
    LDA $73
    CMP $75
    BNE _cmp_f_1227
    LDA #$00
    STA $72
    STZ $73
    JMP _cmp_end_1228
_cmp_f_1227:
    LDA #$01
    STA $72
    STZ $73
_cmp_end_1228:
    LDA $72
    ORA $73
    BNE _skip_1231
    JMP _else_1229
_skip_1231:
;#CLINE:705
    LDA $25DD
    STA $72
    LDA $25DE
    STA $73
    LDA $72
    STA $C2
    LDA $73
    STA $C3
;#CLINE:705
    JSR _radar_panel
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:705
    JSR _radar
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
_else_1229:
;#CLINE:706
    LDA $A2
    STA $72
    LDA $A3
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_1232
    LDA $73
    CMP $75
    BNE _cmp_f_1232
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_1233
_cmp_f_1232:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_1233:
    LDA $72
    ORA $73
    BEQ _skip_1236
    JMP _or_true_1234
_skip_1236:
    LDA $A0
    STA $72
    LDA $A1
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$04
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$04
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    ORA $73
    BEQ _skip_1237
    JMP _or_true_1234
_skip_1237:
    STZ $72
    STZ $73
    JMP _or_end_1235
_or_true_1234:
    LDA #$01
    STA $72
    STZ $73
_or_end_1235:
    LDA $72
    ORA $73
    BNE _skip_1240
    JMP _else_1238
_skip_1240:
;#CLINE:706
    LDA #$2C
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$2C
    STA $25D1
    LDA #$00
    STA $25D2
    LDA $90
    STA $72
    LDA $91
    STA $73
    LDA $72
    STA $25D3
    LDA $73
    STA $25D4
    LDA $92
    STA $72
    LDA $93
    STA $73
    LDA $72
    STA $25D5
    LDA $73
    STA $25D6
    LDA #$00
; optimized dead scratch store
    LDA #$02
; optimized dead scratch store
    LDA #$00
    PHA
    LDA #$02
    PHA
    LDA $94
    STA $72
    LDA $95
    STA $73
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
    STA $25D7
    LDA $73
    STA $25D8
    LDA #$00
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $25D9
; optimized redundant immediate load
    STA $25DA
    JSR _world_sprite
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
    JMP _endif_1239
_else_1238:
;#CLINE:707
    LDA #$2C
    STA $72
    LDA #$00
    STA $73
    LDA #$2C
    STA $D2
    LDA #$00
    STA $D3
    JSR _hide
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
_endif_1239:
;#CLINE:708
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $25DB
; optimized redundant immediate load
    STA $25DC
_for_cond_1241:
    LDA $25DB
    STA $72
    LDA $25DC
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $AC
    STA $72
    LDA $AD
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC $74
; optimized dead scratch store
    LDA $73
    SBC $75
    BVC _noov_1248
    EOR #$80
_noov_1248:
    BMI _rel_t_1245
    JMP _rel_f_1246
_rel_t_1245:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1247
_rel_f_1246:
    STZ $72
    STZ $73
_rel_end_1247:
    LDA $72
    ORA $73
    BNE _skip_1249
    JMP _for_end_1244
_skip_1249:
    JMP _for_body_1243
_for_step_1242:
    LDA $25DB
    STA $72
    LDA $25DC
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $25DB
    LDA $73
    STA $25DC
    JMP _for_cond_1241
_for_body_1243:
;#CLINE:708
    LDA #$2D
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$2D
    PHA
    LDA #$00
    PHA
    LDA $25DB
    STA $72
    LDA $25DC
    STA $73
    PLA
    STA $75
    PLA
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
    STA $25D1
    LDA $73
    STA $25D2
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25DB
    STA $72
    LDA $25DC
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
    LDA #$43
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $25D3
    LDA $73
    STA $25D4
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25DB
    STA $72
    LDA $25DC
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
    LDA #$4B
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $25D5
    LDA $73
    STA $25D6
    LDA #$00
; optimized dead scratch store
    LDA #$02
; optimized dead scratch store
    LDA #$00
    PHA
    LDA #$02
    PHA
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25DB
    STA $72
    LDA $25DC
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
    LDA #$53
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    STZ $73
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
    STA $25D7
    LDA $73
    STA $25D8
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25DB
    STA $72
    LDA $25DC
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
    LDA #$57
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_1253
    EOR #$80
_noov_1253:
    BMI _rel_f_1251
    ORA $78
    BNE _rel_t_1250
    JMP _rel_f_1251
_rel_t_1250:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1252
_rel_f_1251:
    STZ $72
    STZ $73
_rel_end_1252:
    LDA $72
    ORA $73
    BNE _skip_1256
    JMP _tern_f_1254
_skip_1256:
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_1255
_tern_f_1254:
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    PHA
    LDA #$00
    PHA
    LDA $25DB
    STA $72
    LDA $25DC
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$03
    LDX $74
    STX $72
    STA $74
    LDA #$00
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
_tern_end_1255:
    LDA $72
    STA $25D9
    LDA $73
    STA $25DA
    JSR _world_sprite
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
    JMP _for_step_1242
_for_end_1244:
;#CLINE:709
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $25DB
; optimized redundant immediate load
    STA $25DC
_for_cond_1257:
    LDA $25DB
    STA $72
    LDA $25DC
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$03
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$03
; optimized dead scratch store
    LDA $73
    SBC #$00
    BVC _noov_1264
    EOR #$80
_noov_1264:
    BMI _rel_t_1261
    JMP _rel_f_1262
_rel_t_1261:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1263
_rel_f_1262:
    STZ $72
    STZ $73
_rel_end_1263:
    LDA $72
    ORA $73
    BNE _skip_1265
    JMP _for_end_1260
_skip_1265:
    JMP _for_body_1259
_for_step_1258:
    LDA $25DB
    STA $72
    LDA $25DC
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $25DB
    LDA $73
    STA $25DC
    JMP _for_cond_1257
_for_body_1259:
;#CLINE:710
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25DB
    STA $72
    LDA $25DC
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
    LDA #$6B
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_1269
    EOR #$80
_noov_1269:
    BMI _rel_f_1267
    ORA $78
    BNE _rel_t_1266
    JMP _rel_f_1267
_rel_t_1266:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1268
_rel_f_1267:
    STZ $72
    STZ $73
_rel_end_1268:
    LDA $72
    ORA $73
    BNE _skip_1272
    JMP _else_1270
_skip_1272:
;#CLINE:710
    LDA #$31
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$31
    PHA
    LDA #$00
    PHA
    LDA $25DB
    STA $72
    LDA $25DC
    STA $73
    PLA
    STA $75
    PLA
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
    STA $25D1
    LDA $73
    STA $25D2
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25DB
    STA $72
    LDA $25DC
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
    LDA #$5F
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $25D3
    LDA $73
    STA $25D4
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25DB
    STA $72
    LDA $25DC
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
    LDA #$65
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    STA $25D5
    LDA $73
    STA $25D6
    LDA #$0A
; optimized dead scratch store
    LDA #$02
; optimized dead scratch store
    LDA #$0A
    STA $25D7
    LDA #$02
    STA $25D8
    LDA #$04
    STA $72
    LDA #$00
    STA $73
    LDA #$04
    STA $25D9
    LDA #$00
    STA $25DA
    JSR _world_sprite
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
    JMP _endif_1271
_else_1270:
;#CLINE:711
    LDA #$31
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$31
    PHA
    LDA #$00
    PHA
    LDA $25DB
    STA $72
    LDA $25DC
    STA $73
    PLA
    STA $75
    PLA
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
    STA $D2
    LDA $73
    STA $D3
    JSR _hide
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
_endif_1271:
    JMP _for_step_1258
_for_end_1260:
;#CLINE:713
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $25DB
; optimized redundant immediate load
    STA $25DC
_for_cond_1273:
    LDA $25DB
    STA $72
    LDA $25DC
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$0A
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0A
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$0A
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_1280
    EOR #$80
_noov_1280:
    BMI _rel_t_1277
    JMP _rel_f_1278
_rel_t_1277:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1279
_rel_f_1278:
    STZ $72
    STZ $73
_rel_end_1279:
    LDA $72
    ORA $73
    BNE _skip_1281
    JMP _for_end_1276
_skip_1281:
    JMP _for_body_1275
_for_step_1274:
    LDA $25DB
    STA $72
    LDA $25DC
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $25DB
    LDA $73
    STA $25DC
    JMP _for_cond_1273
_for_body_1275:
;#CLINE:714
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25DB
    STA $72
    LDA $25DC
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
    LDA #$07
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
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
    STA $72
    LDA $73
    SBC $75
    STA $73
    LDA $72
    STA $25DD
    LDA $73
    STA $25DE
;#CLINE:714
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25DB
    STA $72
    LDA $25DC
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
    LDA #$1B
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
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
    STA $25DF
    LDA $73
    STA $25E0
;#CLINE:715
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25DB
    STA $72
    LDA $25DC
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
    LDA #$2F
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
; optimized dead scratch store
    LDA $72
    ORA #$00
    BNE _skip_1284
    JMP _not_z_1282
_skip_1284:
    STZ $72
    STZ $73
    JMP _not_end_1283
_not_z_1282:
    LDA #$01
    STA $72
    STZ $73
_not_end_1283:
    LDA $72
    ORA $73
    BNE _skip_1287
    JMP _and_false_1285
_skip_1287:
    LDA $25DD
    STA $72
    LDA $25DE
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$08
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    SEC
; optimized redundant immediate load
    SBC #$08
    STA $72
    LDA #$00
    SBC #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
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
    BVC _noov_1291
    EOR #$80
_noov_1291:
    BPL _rel_t_1288
    JMP _rel_f_1289
_rel_t_1288:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1290
_rel_f_1289:
    STZ $72
    STZ $73
_rel_end_1290:
    LDA $72
    ORA $73
    BNE _skip_1292
    JMP _and_false_1285
_skip_1292:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_1286
_and_false_1285:
    STZ $72
    STZ $73
_and_end_1286:
    LDA $72
    ORA $73
    BNE _skip_1295
    JMP _and_false_1293
_skip_1295:
    LDA $25DD
    STA $72
    LDA $25DE
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$08
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$08
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$01
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$08
    STA $78
    LDA $73
    SBC #$01
    BVC _noov_1299
    EOR #$80
_noov_1299:
    BMI _rel_t_1296
    JMP _rel_f_1297
_rel_t_1296:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1298
_rel_f_1297:
    STZ $72
    STZ $73
_rel_end_1298:
    LDA $72
    ORA $73
    BNE _skip_1300
    JMP _and_false_1293
_skip_1300:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_1294
_and_false_1293:
    STZ $72
    STZ $73
_and_end_1294:
    LDA $72
    ORA $73
    BNE _skip_1303
    JMP _and_false_1301
_skip_1303:
    LDA $25DF
    STA $72
    LDA $25E0
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$08
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$08
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$08
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_1307
    EOR #$80
_noov_1307:
    BPL _rel_t_1304
    JMP _rel_f_1305
_rel_t_1304:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1306
_rel_f_1305:
    STZ $72
    STZ $73
_rel_end_1306:
    LDA $72
    ORA $73
    BNE _skip_1308
    JMP _and_false_1301
_skip_1308:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_1302
_and_false_1301:
    STZ $72
    STZ $73
_and_end_1302:
    LDA $72
    ORA $73
    BNE _skip_1311
    JMP _and_false_1309
_skip_1311:
    LDA $25DF
    STA $72
    LDA $25E0
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$F8
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$F8
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$F8
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_1315
    EOR #$80
_noov_1315:
    BMI _rel_t_1312
    JMP _rel_f_1313
_rel_t_1312:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1314
_rel_f_1313:
    STZ $72
    STZ $73
_rel_end_1314:
    LDA $72
    ORA $73
    BNE _skip_1316
    JMP _and_false_1309
_skip_1316:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_1310
_and_false_1309:
    STZ $72
    STZ $73
_and_end_1310:
    LDA $72
    ORA $73
    BNE _skip_1319
    JMP _else_1317
_skip_1319:
;#CLINE:716
    LDA #$35
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$35
    PHA
    LDA #$00
    PHA
    LDA $25DB
    STA $72
    LDA $25DC
    STA $73
    PLA
    STA $75
    PLA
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
    STA $C8
    LDA $73
    STA $C9
    LDA $25DD
    STA $72
    LDA $25DE
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$08
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$08
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$08
    STA $72
    LDA $73
    SBC #$00
    STA $73
    LDA $72
    STA $CA
    LDA $73
    STA $CB
    LDA $25DF
    STA $72
    LDA $25E0
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$08
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$08
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    SEC
    LDA $72
    SBC #$08
    STA $72
    LDA $73
    SBC #$00
    STA $73
    LDA $72
    STA $CC
    LDA $73
    STA $CD
    LDA #$08
; optimized dead scratch store
    LDA #$02
; optimized dead scratch store
    LDA #$08
    STA $CE
    LDA #$02
    STA $CF
    LDA $25DB
    STA $72
    LDA $25DC
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_1320
    LDA $73
    CMP $75
    BNE _cmp_f_1320
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_1321
_cmp_f_1320:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_1321:
    LDA $72
    ORA $73
    BNE _skip_1324
    JMP _and_false_1322
_skip_1324:
    LDA $A0
    STA $72
    LDA $A1
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$10
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$10
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    ORA $73
    BNE _skip_1325
    JMP _and_false_1322
_skip_1325:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_1323
_and_false_1322:
    STZ $72
    STZ $73
_and_end_1323:
    LDA $72
    ORA $73
    BNE _skip_1328
    JMP _tern_f_1326
_skip_1328:
    LDA #$03
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_1327
_tern_f_1326:
    LDA $25DB
    STA $72
    LDA $25DC
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$09
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$09
    CMP $74
    BNE _cmp_f_1329
    LDA $73
    CMP $75
    BNE _cmp_f_1329
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_1330
_cmp_f_1329:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_1330:
    LDA $72
    ORA $73
    BNE _skip_1333
    JMP _tern_f_1331
_skip_1333:
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    JMP _tern_end_1332
_tern_f_1331:
    LDA #$00
    STA $72
; optimized redundant immediate load
    STA $73
_tern_end_1332:
_tern_end_1327:
    LDA $72
    STA $D0
    LDA $73
    STA $D1
    JSR _sprite
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:716
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25DB
    STA $72
    LDA $25DC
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
    LDA #$39
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA #$01
    STA ($70),Y
    JMP _endif_1318
_else_1317:
;#CLINE:717
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25DB
    STA $72
    LDA $25DC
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
    LDA #$39
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
; optimized dead scratch store
    LDA $72
    ORA #$00
    BNE _skip_1336
    JMP _else_1334
_skip_1336:
;#CLINE:717
    LDA #$35
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$35
    PHA
    LDA #$00
    PHA
    LDA $25DB
    STA $72
    LDA $25DC
    STA $73
    PLA
    STA $75
    PLA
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
    STA $D2
    LDA $73
    STA $D3
    JSR _hide
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:717
; optimized dead scratch store
; optimized dead scratch store
    LDA #$00
    PHA
; optimized redundant immediate load
    PHA
    LDA $25DB
    STA $72
    LDA $25DC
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
    LDA #$39
    ADC $7A
    STA $70
    LDA #$25
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA #$00
    STA ($70),Y
_else_1334:
_endif_1318:
    JMP _for_step_1274
_for_end_1276:
;#CLINE:719
    LDA $A0
    STA $72
    LDA $A1
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$03
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_1337
    LDA $73
    CMP $75
    BNE _cmp_f_1337
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_1338
_cmp_f_1337:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_1338:
    LDA $72
    ORA $73
    BNE _skip_1341
    JMP _else_1339
_skip_1341:
;#CLINE:719
    JSR _radar
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
_else_1339:
;#CLINE:719
    LDA $AE
    STA $72
    LDA $AF
    STA $73
    LDA $72
    ORA $73
    BNE _skip_1344
    JMP _else_1342
_skip_1344:
;#CLINE:719
    JSR _hud
    LDA $76
    STA $72
    LDA $77
    STA $73
_else_1342:
    RTS

_main:
;#CLINE:722
    JSR _init_video
    LDA $76
    STA $72
    LDA $77
    STA $73
;#CLINE:722
    JSR _init_audio
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:722
    LDA #$00
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $88
; optimized redundant immediate load
    STA $89
;#CLINE:722
    JSR _title
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:722
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $A0
; optimized redundant immediate load
    STA $A1
;#CLINE:723
_while_start_1345:
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA #$01
    ORA #$00
    BNE _skip_1347
    JMP _while_end_1346
_skip_1347:
;#CLINE:724
    JSR _vsync
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:727
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $0000
;#CLINE:727
    LDA $98
    STA $72
    LDA $99
    STA $73
    LDA $72
    STA $C6
    LDA $73
    STA $C7
    JSR _word
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:727
    LDA #$08
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$08
    STA $0000
;#CLINE:727
    LDA $9A
    STA $72
    LDA $9B
    STA $73
    LDA $72
    STA $C6
    LDA $73
    STA $C7
    JSR _word
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:728
    LDA $A0
    STA $72
    LDA $A1
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    LDX $74
    STX $72
; optimized dead scratch store
    LDA #$00
    LDX $75
    STX $73
; optimized dead scratch store
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$FF
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$FF
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    STA $A0
    LDA $73
    STA $A1
;#CLINE:728
    JSR _audio_update
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:728
    LDA #$00
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $60
; optimized redundant immediate load
    STA $61
    JSR _joy
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    STA $9C
    LDA $73
    STA $9D
;#CLINE:728
    LDA #$00
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $60
; optimized redundant immediate load
    STA $61
    JSR _joytrg
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    STA $9E
    LDA $73
    STA $9F
;#CLINE:729
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_1348
    LDA $73
    CMP $75
    BNE _cmp_f_1348
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_1349
_cmp_f_1348:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_1349:
    LDA $72
    ORA $73
    BNE _skip_1352
    JMP _else_1350
_skip_1352:
;#CLINE:730
    LDA $9E
    STA $72
    LDA $9F
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$04
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$04
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    ORA $73
    BNE _skip_1355
    JMP _else_1353
_skip_1355:
;#CLINE:730
    JSR _toggle_music
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
_else_1353:
;#CLINE:731
    LDA $9E
    STA $72
    LDA $9F
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$08
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    ORA #$08
    STA $72
    LDA #$00
    ORA #$00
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
    BNE _skip_1358
    JMP _else_1356
_skip_1358:
;#CLINE:731
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    STA $82
; optimized redundant immediate load
    STA $83
;#CLINE:731
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$03
    STA $84
    LDA #$00
    STA $85
;#CLINE:731
; optimized redundant immediate load
    STA $72
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    STA $86
; optimized redundant immediate load
    STA $87
;#CLINE:731
    JSR _stage_load
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
_else_1356:
    JMP _endif_1351
_else_1350:
;#CLINE:732
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$05
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$05
    CMP $74
    BNE _cmp_f_1359
    LDA $73
    CMP $75
    BNE _cmp_f_1359
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_1360
_cmp_f_1359:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_1360:
    LDA $72
    ORA $73
    BEQ _skip_1363
    JMP _or_true_1361
_skip_1363:
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$06
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$06
    CMP $74
    BNE _cmp_f_1364
    LDA $73
    CMP $75
    BNE _cmp_f_1364
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_1365
_cmp_f_1364:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_1365:
    LDA $72
    ORA $73
    BEQ _skip_1366
    JMP _or_true_1361
_skip_1366:
    STZ $72
    STZ $73
    JMP _or_end_1362
_or_true_1361:
    LDA #$01
    STA $72
    STZ $73
_or_end_1362:
    LDA $72
    ORA $73
    BNE _skip_1369
    JMP _else_1367
_skip_1369:
;#CLINE:733
    LDA $B0
    STA $72
    LDA $B1
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
; optimized dead scratch store
; optimized redundant immediate load
    LDX $74
    STX $72
    STA $74
    LDA #$00
    LDX $75
    STX $73
    STA $75
    SEC
    LDA $72
    SBC #$00
    STA $78
    LDA $73
    SBC #$00
    BVC _noov_1373
    EOR #$80
_noov_1373:
    BMI _rel_f_1371
    ORA $78
    BNE _rel_t_1370
    JMP _rel_f_1371
_rel_t_1370:
    LDA #$01
    STA $72
    STZ $73
    JMP _rel_end_1372
_rel_f_1371:
    STZ $72
    STZ $73
_rel_end_1372:
    LDA $72
    ORA $73
    BNE _skip_1376
    JMP _else_1374
_skip_1376:
;#CLINE:733
    LDA $B0
    STA $72
    LDA $B1
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $B0
    LDA $73
    STA $B1
    JMP _endif_1375
_else_1374:
;#CLINE:734
    LDA $9E
    STA $72
    LDA $9F
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$08
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    ORA #$08
    STA $72
    LDA #$00
    ORA #$00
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
    BNE _skip_1379
    JMP _else_1377
_skip_1379:
;#CLINE:734
    JSR _title
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
_else_1377:
_endif_1375:
    JMP _endif_1368
_else_1367:
;#CLINE:736
    LDA $9E
    STA $72
    LDA $9F
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$04
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$04
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    ORA $73
    BNE _skip_1382
    JMP _else_1380
_skip_1382:
;#CLINE:736
    JSR _toggle_music
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
_else_1380:
;#CLINE:737
    LDA $9E
    STA $72
    LDA $9F
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$08
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA $74
    AND #$08
    STA $72
    LDA $75
    AND #$00
    STA $73
    LDA $72
    ORA $73
    BNE _skip_1385
    JMP _else_1383
_skip_1385:
;#CLINE:737
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$02
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$02
    CMP $74
    BNE _cmp_f_1386
    LDA $73
    CMP $75
    BNE _cmp_f_1386
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_1387
_cmp_f_1386:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_1387:
    LDA $72
    ORA $73
    BNE _skip_1390
    JMP _else_1388
_skip_1390:
;#CLINE:737
    LDA #$03
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$03
    STA $80
    LDA #$00
    STA $81
    JMP _endif_1389
_else_1388:
;#CLINE:737
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$03
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$03
    CMP $74
    BNE _cmp_f_1391
    LDA $73
    CMP $75
    BNE _cmp_f_1391
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_1392
_cmp_f_1391:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_1392:
    LDA $72
    ORA $73
    BNE _skip_1395
    JMP _else_1393
_skip_1395:
;#CLINE:737
    LDA #$02
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$02
    STA $80
    LDA #$00
    STA $81
_else_1393:
_endif_1389:
;#CLINE:737
    LDA #$01
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$01
    STA $AE
    LDA #$00
    STA $AF
_else_1383:
;#CLINE:738
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$01
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$01
    CMP $74
    BNE _cmp_f_1396
    LDA $73
    CMP $75
    BNE _cmp_f_1396
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_1397
_cmp_f_1396:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_1397:
    LDA $72
    ORA $73
    BNE _skip_1400
    JMP _else_1398
_skip_1400:
;#CLINE:738
    LDA $B0
    STA $72
    LDA $B1
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $B0
    LDA $73
    STA $B1
;#CLINE:738
    LDA $B0
    STA $72
    LDA $B1
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_1401
    LDA $73
    CMP $75
    BNE _cmp_f_1401
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_1402
_cmp_f_1401:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_1402:
    LDA $72
    ORA $73
    BNE _skip_1405
    JMP _else_1403
_skip_1405:
;#CLINE:738
    LDA #$02
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$02
    STA $80
    LDA #$00
    STA $81
_else_1403:
    JMP _endif_1399
_else_1398:
;#CLINE:739
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$02
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$02
    CMP $74
    BNE _cmp_f_1406
    LDA $73
    CMP $75
    BNE _cmp_f_1406
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_1407
_cmp_f_1406:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_1407:
    LDA $72
    ORA $73
    BNE _skip_1410
    JMP _else_1408
_skip_1410:
;#CLINE:739
    JSR _update_game
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
    JMP _endif_1409
_else_1408:
;#CLINE:740
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$04
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$04
    CMP $74
    BNE _cmp_f_1411
    LDA $73
    CMP $75
    BNE _cmp_f_1411
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_1412
_cmp_f_1411:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_1412:
    LDA $72
    ORA $73
    BNE _skip_1415
    JMP _else_1413
_skip_1415:
;#CLINE:741
    LDA $B0
    STA $72
    LDA $B1
    STA $73
    CLC
    LDA $72
    ADC #$FF
    STA $72
    LDA $73
    ADC #$FF
    STA $73
    LDA $72
    STA $B0
    LDA $73
    STA $B1
;#CLINE:742
    LDA $B0
    STA $72
    LDA $B1
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$00
; optimized dead scratch store
; optimized redundant immediate load
    STA $73
; optimized redundant immediate load
    CMP $74
    BNE _cmp_f_1416
    LDA $73
    CMP $75
    BNE _cmp_f_1416
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_1417
_cmp_f_1416:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_1417:
    LDA $72
    ORA $73
    BNE _skip_1420
    JMP _else_1418
_skip_1420:
;#CLINE:743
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
;#CLINE:744
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$06
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$06
    CMP $74
    BNE _cmp_f_1421
    LDA $73
    CMP $75
    BNE _cmp_f_1421
    LDA #$01
    STA $72
    STZ $73
    JMP _cmp_end_1422
_cmp_f_1421:
    LDA #$00
    STA $72
    STZ $73
_cmp_end_1422:
    LDA $72
    ORA $73
    BNE _skip_1425
    JMP _else_1423
_skip_1425:
;#CLINE:745
    LDA #$06
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$06
    STA $80
    LDA #$00
    STA $81
;#CLINE:745
    LDA #$5A
    STA $72
    LDA #$00
    STA $73
    LDA #$5A
    STA $B0
    LDA #$00
    STA $B1
;#CLINE:745
    JSR _title_clear
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:745
    LDA #<_str_1426
    STA $72
    LDA #>_str_1426
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $62
    LDA #$00
    STA $63
    LDA #$08
    STA $72
    LDA #$00
    STA $73
    LDA #$08
    STA $64
    LDA #$00
    STA $65
    JSR _put_string
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:746
    LDA #<_str_1427
    STA $72
    LDA #>_str_1427
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$07
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$07
    STA $62
    LDA #$00
    STA $63
    LDA #$0B
    STA $72
    LDA #$00
    STA $73
    LDA #$0B
    STA $64
    LDA #$00
    STA $65
    JSR _put_string
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:746
    LDA #<_str_1428
    STA $72
    LDA #>_str_1428
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$0A
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0A
    STA $62
    LDA #$00
    STA $63
    LDA #$0F
    STA $72
    LDA #$00
    STA $73
    LDA #$0F
    STA $64
    LDA #$00
    STA $65
    JSR _put_string
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:747
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$04
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$04
    STA $62
    LDA #$00
    STA $63
    LDA #$0E
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0E
    STA $64
    LDA #$00
    STA $65
    LDA #$11
    STA $72
    LDA #$00
    STA $73
    LDA #$11
    STA $66
    LDA #$00
    STA $67
    JSR _put_number
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:747
    LDA #<_str_1429
    STA $72
    LDA #>_str_1429
    STA $73
    LDA $72
    STA $60
    LDA $73
    STA $61
    LDA #$0A
; optimized dead scratch store
    LDA #$00
; optimized dead scratch store
    LDA #$0A
    STA $62
    LDA #$00
    STA $63
    LDA #$17
    STA $72
    LDA #$00
    STA $73
    LDA #$17
    STA $64
    LDA #$00
    STA $65
    JSR _put_string
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
;#CLINE:747
    LDA #$05
    STA $72
    LDA #$00
    STA $73
    LDA #$05
    STA $DC
    LDA #$00
    STA $DD
    JSR _sound
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
    JMP _endif_1424
_else_1423:
;#CLINE:748
    JSR _stage_load
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
_endif_1424:
_else_1418:
_else_1413:
_endif_1409:
_endif_1399:
;#CLINE:751
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$05
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$05
    CMP $74
    BNE _cmp_f_1430
    LDA $73
    CMP $75
    BNE _cmp_f_1430
    LDA #$00
    STA $72
    STZ $73
    JMP _cmp_end_1431
_cmp_f_1430:
    LDA #$01
    STA $72
    STZ $73
_cmp_end_1431:
    LDA $72
    ORA $73
    BNE _skip_1434
    JMP _and_false_1432
_skip_1434:
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    STA $74
    LDA $73
    STA $75
    LDA #$06
; optimized dead scratch store
    LDA #$00
    STA $73
    LDA #$06
    CMP $74
    BNE _cmp_f_1435
    LDA $73
    CMP $75
    BNE _cmp_f_1435
    LDA #$00
    STA $72
    STZ $73
    JMP _cmp_end_1436
_cmp_f_1435:
    LDA #$01
    STA $72
    STZ $73
_cmp_end_1436:
    LDA $72
    ORA $73
    BNE _skip_1437
    JMP _and_false_1432
_skip_1437:
    LDA #$01
    STA $72
    STZ $73
    JMP _and_end_1433
_and_false_1432:
    STZ $72
    STZ $73
_and_end_1433:
    LDA $72
    ORA $73
    BNE _skip_1440
    JMP _else_1438
_skip_1440:
;#CLINE:751
    JSR _render
    LDA $76
; optimized dead scratch store
    LDA $77
; optimized dead scratch store
_else_1438:
_endif_1368:
_endif_1351:
    JMP _while_start_1345
_while_end_1346:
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

    ORG $E100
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
_const_maze_rows_1:
    DW $FFFF, $7FFF, $41, $5000, $7D55, $55FD, $4051, $4110
    DW $575D, $55D5, $45, $4400, $DD5D, $5757, $11, $4010
    DW $7D57, $5FD5, $4101, $4011, $5D5D, $5557, $45, $4440
    DW $D555, $5555, $4001, $4410, $57DD, $57D5, $1011, $5101
    DW $5775, $5D55, $1, $5440, $DD75, $555F, $101, $5000
    DW $DD5D, $555F, $41, $5400, $7D55, $5575, $401, $4100
    DW $FFFF, $7FFF, $FFFF, $7FFF, $1, $4001, $5FF5, $5557
    DW $4405, $5110, $F5DD, $57D5, $4001, $4014, $5755, $5555
    DW $11, $4040, $DD57, $5D5F, $1001, $4040, $755D, $57F5
    DW $1401, $5004, $5755, $5D5D, $1, $4100, $D5DF, $5757
    DW $1001, $4110, $7575, $5D5D, $11, $4010, $55F5, $5557
    DW $5041, $4444, $5555, $5D55, $4041, $4005, $F555, $55D5
    DW $11, $4400, $FFFF, $7FFF, $FFFF, $7FFF, $5, $5000
    DW $5575, $5555, $1001, $4111, $7557, $5D57, $1405, $4000
    DW $5555, $5555, $1001, $5441, $5755, $555D, $4041, $4011
    DW $7775, $57D7, $411, $4440, $775D, $5D55, $5, $5010
    DW $5F5D, $7757, $5, $4040, $5575, $55D5, $4411, $5040
    DW $5F55, $5DDD, $4001, $4010, $FDD5, $5755, $1, $4041
    DW $57F5, $5555, $1, $4104, $FFFF, $7FFF, $FFFF, $7FFF
    DW $4001, $4000, $D7D5, $5775, $1445, $4000, $5575, $55D5
    DW $541, $4000, $D55D, $55D5, $4001, $4000, $5DF7, $5D55
    DW $5001, $5000, $5755, $5575, $4401, $4000, $755D, $555D
    DW $405, $4410, $75D5, $577D, $1, $4100, $557D, $5575
    DW $105, $4500, $D555, $555D, $151, $4104, $7557, $7DF5
    DW $155, $4404, $5755, $5755, $1, $4004, $FFFF, $7FFF
    DW $FFFF, $7FFF, $5, $4000, $DD55, $5D55, $1005, $4100
    DW $5DD5, $575F, $1001, $4040, $D7FF, $5755, $5, $4000
    DW $5DD5, $5D55, $11, $4014, $D55D, $555F, $1, $4040
    DW $DFD5, $5DDD, $1, $5010, $55D5, $5D57, $445, $4100
    DW $D55D, $5D57, $1141, $5000, $7555, $55D5, $101, $4044
    DW $5D55, $555D, $4001, $4110, $55DD, $5555, $1, $4004
    DW $FFFF, $7FFF, $FFFF, $7FFF, $105, $4404, $7555, $5555
    DW $1045, $4000, $57F5, $5557, $1015, $4100, $5775, $5D75
    DW $11, $4511, $5755, $5555, $1, $5101, $55F5, $5D55
    DW $1001, $4001, $D7D5, $5555, $1, $4040, $5555, $5557
    DW $11, $4100, $5555, $5555, $4011, $5100, $5D5D, $55DD
    DW $1101, $4401, $D7DD, $775D, $5, $5040, $5555, $5D5D
    DW $11, $4100, $FFFF, $7FFF
_const_flag_start_x_2:
    DW $1D8, $78, $18, $138, $1D8, $F8, $98, $18
    DW $198, $118, $1D8, $18, $158, $98, $118, $B8
    DW $1D8, $78, $138, $198, $1D8, $18, $178, $78
    DW $D8, $138, $1B8, $98, $18, $138, $1D8, $18
    DW $158, $98, $F8, $1D8, $98, $158, $38, $78
    DW $1D8, $58, $18, $138, $1B8, $F8, $98, $18
    DW $F8, $1B8, $1D8, $38, $78, $198, $D8, $18
    DW $F8, $158, $1B8, $78
_const_flag_start_y_3:
    DW $158, $18, $158, $98, $38, $178, $D8, $98
    DW $D8, $18, $158, $98, $18, $178, $D8, $58
    DW $78, $F8, $158, $F8, $158, $58, $18, $178
    DW $B8, $138, $98, $18, $118, $78, $158, $98
    DW $18, $178, $B8, $78, $38, $118, $138, $D8
    DW $158, $18, $158, $98, $18, $178, $D8, $98
    DW $18, $B8, $158, $18, $178, $38, $B8, $D8
    DW $18, $118, $B8, $78
_const_tile_0_4:
    DW $FF7F, $80FF, $81FE, $82FD, $84FB, $88F7, $90EF, $A0DF
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_tile_1_5:
    DW $FF7E, $1FE, $1FE, $3FC, $5FA, $9F6, $11EE, $21DE
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_tile_2_6:
    DW $807F, $80FF, $81FE, $82FD, $84FB, $88F7, $90EF, $FF00
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_tile_3_7:
    DW $817E, $1FE, $1FE, $3FC, $5FA, $9F6, $11EE, $FF00
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_tile_4_8:
    DW $0, $0, $0, $0, $8, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_tile_5_9:
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_tile_6_10:
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_tile_7_11:
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_car_0_12:
    DW $0, $FF0, $FF0, $FF0, $810, $810, $810, $FF0
    DW $FF0, $FF0, $810, $810, $FF0, $FF0, $FF0, $0
    DW $0, $FF0, $FF0, $1008, $17E8, $7E0, $7E0, $0
    DW $0, $0, $17E8, $17E8, $0, $810, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_car_1_13:
    DW $0, $0, $0, $0, $7FFE, $738E, $738E, $738E
    DW $738E, $738E, $738E, $7FFE, $0, $0, $0, $0
    DW $0, $0, $0, $C18, $2006, $C76, $C76, $C76
    DW $C76, $C76, $C76, $2006, $C18, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_car_2_14:
    DW $0, $FF0, $FF0, $FF0, $810, $810, $FF0, $FF0
    DW $FF0, $810, $810, $810, $FF0, $FF0, $FF0, $0
    DW $0, $0, $810, $0, $17E8, $17E8, $0, $0
    DW $0, $7E0, $7E0, $17E8, $1008, $FF0, $FF0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_car_3_15:
    DW $0, $0, $0, $0, $7FFE, $71CE, $71CE, $71CE
    DW $71CE, $71CE, $71CE, $7FFE, $0, $0, $0, $0
    DW $0, $0, $0, $1830, $6004, $6E30, $6E30, $6E30
    DW $6E30, $6E30, $6E30, $6004, $1830, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_flag_art_16:
    DW $0, $0, $B30, $E60, $CC8, $998, $B30, $E60
    DW $CC8, $800, $800, $800, $800, $800, $800, $0
    DW $0, $0, $CC8, $998, $B30, $E60, $CC8, $998
    DW $B30, $800, $800, $800, $800, $800, $800, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_smoke_art_17:
    DW $0, $1FE0, $7FF0, $7FF8, $FFFC, $FFFC, $FFFC, $7FFC
    DW $7FFC, $7FFC, $7FFC, $3FF8, $1FF0, $FE0, $0, $0
    DW $0, $1100, $2220, $4440, $8888, $1110, $2220, $4444
    DW $888, $1110, $2220, $440, $880, $100, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_dot_art_18:
    DW $E000, $E000, $E000, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $E000, $E000, $E000, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_radar_0_19:
    DW $0, $7FFF, $7FFF, $7FFF, $7FFF, $7FFF, $7FFF, $7FFF
    DW $7FFF, $7FFF, $7FFF, $7FFF, $7FFF, $7FFF, $7FFF, $7FFF
    DW $FFFF, $8000, $8000, $8000, $8000, $8000, $8000, $8000
    DW $8000, $8000, $8000, $8000, $8000, $8000, $8000, $8000
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_radar_1_20:
    DW $0, $FFFF, $FFFF, $FFFF, $FFFF, $FFFF, $FFFF, $FFFF
    DW $FFFF, $FFFF, $FFFF, $FFFF, $FFFF, $FFFF, $FFFF, $FFFF
    DW $FFFF, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_radar_2_21:
    DW $0, $FFFE, $FFFE, $FFFE, $FFFE, $FFFE, $FFFE, $FFFE
    DW $FFFE, $FFFE, $FFFE, $FFFE, $FFFE, $FFFE, $FFFE, $FFFE
    DW $FFFF, $1, $1, $1, $1, $1, $1, $1
    DW $1, $1, $1, $1, $1, $1, $1, $1
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_radar_3_22:
    DW $7FFF, $7FFF, $7FFF, $7FFF, $7FFF, $7FFF, $7FFF, $7FFF
    DW $7FFF, $7FFF, $7FFF, $7FFF, $7FFF, $7FFF, $7FFF, $7FFF
    DW $8000, $8000, $8000, $8000, $8000, $8000, $8000, $8000
    DW $8000, $8000, $8000, $8000, $8000, $8000, $8000, $8000
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_radar_4_23:
    DW $FFFF, $FFFF, $FFFF, $FFFF, $FFFF, $FFFF, $FFFF, $FFFF
    DW $FFFF, $FFFF, $FFFF, $FFFF, $FFFF, $FFFF, $FFFF, $FFFF
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_radar_5_24:
    DW $FFFE, $FFFE, $FFFE, $FFFE, $FFFE, $FFFE, $FFFE, $FFFE
    DW $FFFE, $FFFE, $FFFE, $FFFE, $FFFE, $FFFE, $FFFE, $FFFE
    DW $1, $1, $1, $1, $1, $1, $1, $1
    DW $1, $1, $1, $1, $1, $1, $1, $1
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_radar_6_25:
    DW $7FFF, $7FFF, $7FFF, $7FFF, $7FFF, $7FFF, $7FFF, $7FFF
    DW $7FFF, $7FFF, $7FFF, $7FFF, $7FFF, $7FFF, $7FFF, $0
    DW $8000, $8000, $8000, $8000, $8000, $8000, $8000, $8000
    DW $8000, $8000, $8000, $8000, $8000, $8000, $8000, $FFFF
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_radar_7_26:
    DW $FFFF, $FFFF, $FFFF, $FFFF, $FFFF, $FFFF, $FFFF, $FFFF
    DW $FFFF, $FFFF, $FFFF, $FFFF, $FFFF, $FFFF, $FFFF, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $FFFF
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_radar_8_27:
    DW $FFFE, $FFFE, $FFFE, $FFFE, $FFFE, $FFFE, $FFFE, $FFFE
    DW $FFFE, $FFFE, $FFFE, $FFFE, $FFFE, $FFFE, $FFFE, $0
    DW $1, $1, $1, $1, $1, $1, $1, $1
    DW $1, $1, $1, $1, $1, $1, $1, $FFFF
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_digit_0_28:
    DW $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00
    DW $FF00, $FF00, $0, $0, $0, $0, $0, $0
    DW $0, $3800, $4400, $4C00, $5400, $6400, $4400, $3800
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_digit_1_29:
    DW $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00
    DW $FF00, $FF00, $0, $0, $0, $0, $0, $0
    DW $0, $1000, $3000, $1000, $1000, $1000, $1000, $3800
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_digit_2_30:
    DW $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00
    DW $FF00, $FF00, $0, $0, $0, $0, $0, $0
    DW $0, $3800, $4400, $400, $800, $1000, $2000, $7C00
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_digit_3_31:
    DW $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00
    DW $FF00, $FF00, $0, $0, $0, $0, $0, $0
    DW $0, $7800, $400, $400, $3800, $400, $400, $7800
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_digit_4_32:
    DW $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00
    DW $FF00, $FF00, $0, $0, $0, $0, $0, $0
    DW $0, $800, $1800, $2800, $4800, $7C00, $800, $800
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_digit_5_33:
    DW $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00
    DW $FF00, $FF00, $0, $0, $0, $0, $0, $0
    DW $0, $7C00, $4000, $4000, $7800, $400, $400, $7800
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_digit_6_34:
    DW $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00
    DW $FF00, $FF00, $0, $0, $0, $0, $0, $0
    DW $0, $3800, $4000, $4000, $7800, $4400, $4400, $3800
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_digit_7_35:
    DW $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00
    DW $FF00, $FF00, $0, $0, $0, $0, $0, $0
    DW $0, $7C00, $400, $800, $1000, $2000, $2000, $2000
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_digit_8_36:
    DW $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00
    DW $FF00, $FF00, $0, $0, $0, $0, $0, $0
    DW $0, $3800, $4400, $4400, $3800, $4400, $4400, $3800
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_digit_9_37:
    DW $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00
    DW $FF00, $FF00, $0, $0, $0, $0, $0, $0
    DW $0, $3800, $4400, $4400, $3C00, $400, $400, $3800
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_digit_S_38:
    DW $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00
    DW $FF00, $FF00, $0, $0, $0, $0, $0, $0
    DW $0, $3C00, $4000, $4000, $3800, $400, $400, $7800
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_digit_F_39:
    DW $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00
    DW $FF00, $FF00, $0, $0, $0, $0, $0, $0
    DW $0, $7C00, $4000, $4000, $7800, $4000, $4000, $4000
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_digit_L_40:
    DW $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00
    DW $FF00, $FF00, $0, $0, $0, $0, $0, $0
    DW $0, $4000, $4000, $4000, $4000, $4000, $4000, $7C00
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_digit_C_41:
    DW $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00
    DW $FF00, $FF00, $0, $0, $0, $0, $0, $0
    DW $0, $3800, $4400, $4000, $4000, $4000, $4400, $3800
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_music_lead_42:
    DW $FE, $D6, $AA, $0, $AA, $D6, $E2, $FE
    DW $140, $10D, $D6, $0, $D6, $10D, $11D, $140
    DW $D6, $B4, $8F, $0, $8F, $B4, $BE, $D6
    DW $11D, $F0, $BE, $0, $BE, $F0, $FE, $11D
    DW $AA, $8F, $7F, $8F, $AA, $BE, $D6, $0
    DW $D6, $B4, $A0, $B4, $D6, $F0, $10D, $0
    DW $7F, $6B, $5F, $6B, $7F, $8F, $A0, $0
    DW $71, $5F, $55, $5F, $71, $7F, $8F, $0
    DW $140, $0, $1AC, $168, $140, $10D, $11D, $168
    DW $11D, $0, $17D, $140, $11D, $F0, $FE, $140
    DW $153, $0, $1C5, $17D, $153, $11D, $12E, $17D
    DW $FE, $0, $153, $11D, $FE, $D6, $E2, $11D
    DW $5F, $7F, $6B, $7F, $8F, $A0, $AA, $BE
    DW $8F, $BE, $A0, $BE, $D6, $F0, $FE, $11D
    DW $55, $71, $5F, $71, $7F, $8F, $97, $AA
    DW $7F, $AA, $8F, $AA, $BE, $D6, $FE, $0
    DW $FE, $D6, $BE, $D6, $FE, $11D, $140, $0
    DW $A0, $87, $78, $87, $A0, $B4, $CA, $0
    DW $D6, $B4, $A0, $B4, $D6, $F0, $10D, $0
    DW $8F, $78, $6B, $78, $8F, $A0, $B4, $0
    DW $17D, $0, $1FC, $1AC, $17D, $140, $153, $1AC
    DW $F0, $0, $140, $10D, $F0, $CA, $D6, $10D
    DW $11D, $0, $17D, $140, $11D, $F0, $FE, $140
    DW $FE, $0, $153, $11D, $FE, $D6, $E2, $11D
    DW $78, $A0, $87, $A0, $B4, $CA, $D6, $F0
    DW $6B, $8F, $78, $8F, $A0, $B4, $BE, $D6
    DW $A0, $D6, $B4, $D6, $F0, $10D, $11D, $140
    DW $BE, $FE, $D6, $FE, $11D, $140, $153, $17D
    DW $11D, $F0, $BE, $0, $BE, $F0, $FE, $11D
    DW $FE, $D6, $AA, $0, $AA, $D6, $E2, $FE
    DW $FE, $D6, $AA, $0, $AA, $D6, $E2, $FE
    DW $17D, $140, $FE, $0, $FE, $140, $17D, $0
    DW $11D, $0, $17D, $140, $11D, $F0, $FE, $140
    DW $168, $0, $1E0, $194, $168, $12E, $140, $194
    DW $F0, $0, $140, $10D, $F0, $CA, $D6, $10D
    DW $140, $0, $1AC, $168, $140, $10D, $11D, $168
    DW $8F, $BE, $A0, $BE, $D6, $F0, $FE, $11D
    DW $B4, $F0, $CA, $F0, $10D, $12E, $140, $168
    DW $6B, $8F, $78, $8F, $A0, $B4, $BE, $D6
    DW $5F, $7F, $6B, $7F, $8F, $A0, $AA, $BE
    DW $168, $12E, $F0, $0, $F0, $12E, $140, $168
    DW $140, $10D, $D6, $0, $D6, $10D, $11D, $140
    DW $17D, $140, $FE, $0, $FE, $140, $153, $17D
    DW $11D, $F0, $BE, $0, $BE, $F0, $FE, $11D
    DW $8F, $78, $6B, $78, $8F, $A0, $B4, $0
    DW $D6, $B4, $A0, $B4, $D6, $F0, $10D, $0
    DW $7F, $6B, $5F, $6B, $7F, $8F, $A0, $0
    DW $BE, $A0, $8F, $A0, $BE, $D6, $11D, $0
_const_music_bass_43:
    DW $3F9, $501, $357, $475, $3F9, $501, $2FA, $2A7
    DW $501, $475, $54D, $3F9, $2FA, $475, $2A7, $3F9
    DW $5F4, $3C0, $501, $357, $5F4, $3C0, $475, $3F9
    DW $3C0, $357, $501, $5F4, $475, $3F9, $3F9, $5F4
    DW $475, $59E, $3C0, $501, $475, $59E, $357, $2FA
    DW $59E, $501, $5F4, $475, $357, $501, $2FA, $475
_const_music_chords_44:
    DW $1FC, $1AC, $153, $281, $21B, $1AC, $1AC, $153
    DW $11D, $23B, $1C5, $17D, $1FC, $1AC, $153, $281
    DW $21B, $1AC, $17D, $12E, $FE, $153, $10D, $E2
    DW $281, $21B, $1AC, $23B, $1E0, $17D, $2A7, $21B
    DW $1C5, $1FC, $194, $153, $17D, $140, $FE, $23B
    DW $1E0, $17D, $153, $10D, $E2, $1FC, $194, $153
    DW $2FA, $281, $1FC, $1E0, $194, $140, $281, $1FC
    DW $1AC, $1AC, $153, $11D, $2FA, $281, $1FC, $1E0
    DW $194, $140, $23B, $1C5, $17D, $1FC, $194, $153
    DW $1E0, $194, $140, $1AC, $168, $11D, $281, $1FC
    DW $1AC, $2FA, $25D, $1FC, $23B, $1E0, $17D, $1FC
    DW $1AC, $153, $1FC, $194, $153, $2FA, $25D, $1FC
    DW $23B, $1E0, $17D, $2CF, $25D, $1E0, $1E0, $17D
    DW $140, $281, $1FC, $1AC, $23B, $1E0, $17D, $2CF
    DW $25D, $1E0, $1AC, $153, $11D, $17D, $12E, $FE
    DW $2CF, $25D, $1E0, $281, $21B, $1AC, $2FA, $25D
    DW $1FC, $23B, $1C5, $17D, $1AC, $168, $11D, $281
    DW $21B, $1AC, $17D, $12E, $FE, $23B, $1C5, $17D
_const_digit_P_45:
    DW $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00
    DW $FF00, $FF00, $0, $0, $0, $0, $0, $0
    DW $0, $7800, $4400, $4400, $7800, $4000, $4000, $4000
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_const_digit_R_46:
    DW $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00, $FF00
    DW $FF00, $FF00, $0, $0, $0, $0, $0, $0
    DW $0, $7800, $4400, $4400, $7800, $5000, $4800, $4400
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
    DW $0, $0, $0, $0, $0, $0, $0, $0
_str_319:
    DB $4E, $45, $4F, $4E, $20, $46, $4C, $41, $47, $20, $52, $41, $4C, $4C, $59, $00
_str_320:
    DB $4D, $41, $5A, $45, $20, $43, $48, $41, $53, $45, $20, $45, $44, $49, $54, $49, $4F, $4E, $00
_str_321:
    DB $43, $4F, $4C, $4C, $45, $43, $54, $20, $41, $4C, $4C, $20, $54, $45, $4E, $20, $46, $4C, $41, $47, $53, $00
_str_322:
    DB $53, $4D, $4F, $4B, $45, $20, $53, $54, $4F, $50, $53, $20, $50, $55, $52, $53, $55, $45, $52, $53, $00
_str_323:
    DB $4B, $45, $45, $50, $20, $41, $4E, $20, $45, $59, $45, $20, $4F, $4E, $20, $46, $55, $45, $4C, $00
_str_324:
    DB $52, $41, $44, $41, $52, $3A, $20, $52, $45, $44, $20, $49, $53, $20, $44, $41, $4E, $47, $45, $52, $00
_str_325:
    DB $41, $52, $52, $4F, $57, $53, $20, $44, $52, $49, $56, $45, $20, $20, $49, $20, $53, $4D, $4F, $4B, $45, $00
_str_326:
    DB $49, $49, $20, $42, $52, $41, $4B, $45, $20, $20, $52, $55, $4E, $20, $50, $41, $55, $53, $45, $00
_str_327:
    DB $53, $45, $4C, $45, $43, $54, $20, $4D, $55, $53, $49, $43, $20, $4F, $4E, $20, $4F, $46, $46, $00
_str_328:
    DB $50, $52, $45, $53, $53, $20, $49, $20, $4F, $52, $20, $53, $54, $41, $52, $54, $00
_str_329:
    DB $36, $20, $4F, $52, $49, $47, $49, $4E, $41, $4C, $20, $4D, $41, $5A, $45, $53, $00
_str_878:
    DB $4F, $55, $54, $20, $4F, $46, $20, $54, $48, $45, $20, $52, $41, $4C, $4C, $59, $00
_str_879:
    DB $46, $49, $4E, $41, $4C, $20, $53, $43, $4F, $52, $45, $00
_str_880:
    DB $50, $52, $45, $53, $53, $20, $53, $54, $41, $52, $54, $00
_str_1426:
    DB $41, $4C, $4C, $20, $53, $49, $58, $20, $52, $41, $4C, $4C, $49, $45, $53, $20, $57, $4F, $4E, $00
_str_1427:
    DB $4D, $41, $5A, $45, $20, $44, $52, $49, $56, $49, $4E, $47, $20, $4D, $41, $53, $54, $45, $52, $00
_str_1428:
    DB $46, $49, $4E, $41, $4C, $20, $53, $43, $4F, $52, $45, $00
_str_1429:
    DB $50, $52, $45, $53, $53, $20, $53, $54, $41, $52, $54, $00

