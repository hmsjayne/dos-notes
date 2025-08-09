@Routine run at the start of a round to determine action order for all units
@Dead or nonexistent units are included in these calculations.
@r0 = SomeMem pointer
@A unit's priority is AGL + rand(0..49); higher numbers act sooner

08079D34 B5F0     push    {r4-r7,r14}
08079D36 4657     mov     r7,r10
08079D38 464E     mov     r6,r9
08079D3A 4645     mov     r5,r8
08079D3C B4E0     push    {r5-r7}
08079D3E B084     add     sp,-#0x10
08079D40 4680     mov     r8,r0
08079D42 4668     mov     r0,r13
08079D44 2100     mov     r1,#0x0
08079D46 220D     mov     r2,#0xD
08079D48 4B09     ldr     r3,=#0x8191C51		@Write 0x0 to [sp] - [sp+0xC]
08079D4A F112FA85 bl      #0x818C258
08079D4E 2700     mov     r7,#0x0
08079D50 2000     mov     r0,#0x0
08079D52 4681     mov     r9,r0
08079D54 2600     mov     r6,#0x0
08079D56 2500     mov     r5,#0x0
08079D58 2128     mov     r1,#0x28				@Randomization number will be 50
08079D5A 468A     mov     r10,r1
08079D5C 4642     mov     r2,r8
08079D5E 6811     ldr     r1,[r2]				@Load BattleMem pointer
08079D60 2D03     cmp     r5,#0x3				@Depending on PC or monster, load battle data differently
08079D62 D809     bhi     #0x8079D78
08079D64 0068     lsl     r0,r5,#0x1
08079D66 1940     add     r0,r0,r5
08079D68 0140     lsl     r0,r0,#0x5
08079D6A 4A02     ldr     r2,=#0x4C90
08079D6C E009     b       #0x8079D82
08079D6E 0000
08079D70 1C51
08079D72 0819
08079D74 4C90
08079D76 0000
08079D78 2D0C     cmp     r5,#0xC
08079D7A D807     bhi     #0x8079D8C
08079D7C 2058     mov     r0,#0x58
08079D7E 4368     mul     r0,r5
08079D80 4A01     ldr     r2,=#0x4CB0
08079D82 1880     add     r0,r0,r2
08079D84 1808     add     r0,r1,r0
08079D86 E002     b       #0x8079D8E
08079D88 4CB0
08079D8A 0000
08079D8C 2000     mov     r0,#0x0
08079D8E 3037     add     r0,#0x37
08079D90 7804     ldrb    r4,[r0]				@Load unit's agility
08079D92 4823     ldr     r0,=#0x80696AD		@Generate a random word
08079D94 F112FA5A bl      #0x818C24C
08079D98 0400     lsl     r0,r0,#0x10
08079D9A 0C00     lsr     r0,r0,#0x10
08079D9C 4A21     ldr     r2,=#0x8000F2D		@Returns remainder of r0 / r1
08079D9E 4651     mov     r1,r10
08079DA0 F112FA58 bl      #0x818C254			@In this case, gen rand(0..49)
08079DA4 1820     add     r0,r4,r0				@Add to agility
08079DA6 0400     lsl     r0,r0,#0x10
08079DA8 0C04     lsr     r4,r0,#0x10
08079DAA 4669     mov     r1,r13
08079DAC 1948     add     r0,r1,r5				@Get the offset to store this unit's adjusted priority to
08079DAE 21FF     mov     r1,#0xFF
08079DB0 2CFF     cmp     r4,#0xFF
08079DB2 D800     bhi     #0x8079DB6			@Cap priority to 255
08079DB4 1C21     mov     r1,r4
08079DB6 7001     strb    r1,[r0]
08079DB8 1C68     add     r0,r5,1
08079DBA 0600     lsl     r0,r0,#0x18
08079DBC 0E05     lsr     r5,r0,#0x18
08079DBE 2D0C     cmp     r5,#0xC
08079DC0 D9CC     bls     #0x8079D5C			@Repeat for every possible unit in battle!
08079DC2 2100     mov     r1,#0x0
08079DC4 4644     mov     r4,r8
08079DC6 3408     add     r4,#0x8				@Go to turn order list
08079DC8 468A     mov     r10,r1
08079DCA 2000     mov     r0,#0x0
08079DCC 464A     mov     r2,r9
08079DCE 3201     add     r2,#0x1
08079DD0 1C4B     add     r3,r1,1
08079DD2 466D     mov     r5,r13
08079DD4 1829     add     r1,r5,r0
08079DD6 780D     ldrb    r5,[r1]
08079DD8 42AF     cmp     r7,r5
08079DDA D201     bcs     #0x8079DE0
08079DDC 780F     ldrb    r7,[r1]
08079DDE 1C06     mov     r6,r0
08079DE0 3001     add     r0,#0x1
08079DE2 0600     lsl     r0,r0,#0x18
08079DE4 0E00     lsr     r0,r0,#0x18
08079DE6 280C     cmp     r0,#0xC
08079DE8 D9F3     bls     #0x8079DD2			@Reorder list according to every units' priority
08079DEA 4649     mov     r1,r9
08079DEC 1860     add     r0,r4,r1
08079DEE 7006     strb    r6,[r0]
08079DF0 466D     mov     r5,r13
08079DF2 19A8     add     r0,r5,r6
08079DF4 4651     mov     r1,r10
08079DF6 7001     strb    r1,[r0]
08079DF8 2700     mov     r7,#0x0
08079DFA 2600     mov     r6,#0x0
08079DFC 0610     lsl     r0,r2,#0x18
08079DFE 0E00     lsr     r0,r0,#0x18
08079E00 4681     mov     r9,r0
08079E02 0618     lsl     r0,r3,#0x18
08079E04 0E01     lsr     r1,r0,#0x18
08079E06 290C     cmp     r1,#0xC
08079E08 D9DF     bls     #0x8079DCA			@Outer reordering loop
08079E0A 4642     mov     r2,r8
08079E0C 7596     strb    r6,[r2,#0x16]
08079E0E 7556     strb    r6,[r2,#0x15]
08079E10 B004     add     sp,#0x10
08079E12 BC38     pop     {r3-r5}
08079E14 4698     mov     r8,r3
08079E16 46A1     mov     r9,r4
08079E18 46AA     mov     r10,r5
08079E1A BCF0     pop     {r4-r7}
08079E1C BC01     pop     {r0}
08079E1E 4700     bx      r0
08079E20 96AD
08079E22 0806
08079E24 0F2D
08079E26 0800