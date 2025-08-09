@At the end of battle, called once for every PC after XP gain message displays.
@Called again if a PC gains a level.

@r0 = BattleMem base offset
@r1 = Character ID

08072358 B5F0     push    {r4-r7,r14}
0807235A 4657     mov     r7,r10
0807235C 464E     mov     r6,r9
0807235E 4645     mov     r5,r8
08072360 B4E0     push    {r5-r7}
08072362 B08A     add     sp,-#0x28
08072364 9001     str     r0,[sp,#0x4]
08072366 0609     lsl     r1,r1,#0x18
08072368 0E0A     lsr     r2,r1,#0x18
0807236A 4B0D     ldr     r3,=#0x4AEC			@Bmem +$4AEC is a pointer to PC data structs
0807236C 18C1     add     r1,r0,r3
0807236E 00D0     lsl     r0,r2,#0x3
08072370 1880     add     r0,r0,r2
08072372 00C0     lsl     r0,r0,#0x3
08072374 6809     ldr     r1,[r1]
08072376 1809     add     r1,r1,r0				@So we load the given PC's data struct
08072378 4688     mov     r8,r1					@Copy to r8 for much later
0807237A 7BC8     ldrb    r0,[r1,#0xF]			@And load the level
0807237C 2300     mov     r3,#0x0
0807237E 2862     cmp     r0,#0x62				@If you're Level 99, skip to the end
08072380 D809     bhi     #0x8072396
08072382 4908     ldr     r1,=#0x81BE3B4		@Load EXP table
08072384 4644     mov     r4,r8					@Moving our character data pointer...
08072386 7BE0     ldrb    r0,[r4,#0xF]			@Load level again, to index to the XP requirement for this level
08072388 0080     lsl     r0,r0,#0x2
0807238A 1840     add     r0,r0,r1
0807238C 6801     ldr     r1,[r0]
0807238E 6920     ldr     r0,[r4,#0x10]			@Compare required XP to our current XP
08072390 4281     cmp     r1,r0
08072392 D800     bhi     #0x8072396			@If we don't have enough, exit now
08072394 2301     mov     r3,#0x1				@Otherwise, let's continue
08072396 2B00     cmp     r3,#0x0
08072398 D106     bne     #0x80723A8
0807239A 2000     mov     r0,#0x0
0807239C E0CB     b       #0x8072536
0807239E 0000
080723A0 4AEC
080723A2 0000
080723A4 E3B4
080723A6 081B
080723A8 9801     ldr     r0,[sp,#0x4]
080723AA 4967     ldr     r1,=#0x4AEC			@Get the PC data structs, again, even though we already have r4...
080723AC 1846     add     r6,r0,r1
080723AE 00D0     lsl     r0,r2,#0x3
080723B0 1880     add     r0,r0,r2
080723B2 00C7     lsl     r7,r0,#0x3
080723B4 6830     ldr     r0,[r6]
080723B6 19C0     add     r0,r0,r7
080723B8 7BC2     ldrb    r2,[r0,#0xF]
080723BA 3201     add     r2,#0x1				@Load Level + 1
080723BC 4692     mov     r10,r2				@We'll want to keep that around
080723BE 7B43     ldrb    r3,[r0,#0xD]			@Load Class ID
080723C0 9308     str     r3,[sp,#0x20]			@store that to stack too
080723C2 0614     lsl     r4,r2,#0x18
080723C4 0E24     lsr     r4,r4,#0x18			@Store level+1 in r4 too
080723C6 1C21     mov     r1,r4
080723C8 2200     mov     r2,#0x0				@Now, roll for stat gains in every stat!
080723CA 4D60     ldr     r5,=#0x806A191		@And for HP/MP, randomize the gain amount
080723CC F119FF48 bl      #0x818C260
080723D0 9002     str     r0,[sp,#0x8]			@Each stat's increase amount will be stored to stack
080723D2 6830     ldr     r0,[r6]
080723D4 19C0     add     r0,r0,r7				@Load PC data pointer, offset by this unit's offset
080723D6 1C21     mov     r1,r4
080723D8 2201     mov     r2,#0x1
080723DA F119FF41 bl      #0x818C260
080723DE 9003     str     r0,[sp,#0xC]
080723E0 6830     ldr     r0,[r6]
080723E2 19C0     add     r0,r0,r7
080723E4 1C21     mov     r1,r4
080723E6 2202     mov     r2,#0x2
080723E8 F119FF3A bl      #0x818C260
080723EC 9004     str     r0,[sp,#0x10]
080723EE 6830     ldr     r0,[r6]
080723F0 19C0     add     r0,r0,r7
080723F2 1C21     mov     r1,r4
080723F4 2203     mov     r2,#0x3
080723F6 F119FF33 bl      #0x818C260
080723FA 4681     mov     r9,r0					@Save agility to r9 instead of the stack
080723FC 6830     ldr     r0,[r6]
080723FE 19C0     add     r0,r0,r7
08072400 1C21     mov     r1,r4
08072402 2204     mov     r2,#0x4
08072404 F119FF2C bl      #0x818C260
08072408 9005     str     r0,[sp,#0x14]
0807240A 6830     ldr     r0,[r6]
0807240C 19C0     add     r0,r0,r7
0807240E 1C21     mov     r1,r4
08072410 2205     mov     r2,#0x5
08072412 F119FF25 bl      #0x818C260
08072416 9006     str     r0,[sp,#0x18]
08072418 6830     ldr     r0,[r6]
0807241A 19C0     add     r0,r0,r7
0807241C 1C21     mov     r1,r4
0807241E 2206     mov     r2,#0x6
08072420 F119FF1E bl      #0x818C260
08072424 9007     str     r0,[sp,#0x1C]
08072426 6830     ldr     r0,[r6]
08072428 19C0     add     r0,r0,r7
0807242A 1C21     mov     r1,r4
0807242C 2207     mov     r2,#0x7
0807242E F119FF17 bl      #0x818C260			@Last stat now - Magic Level
08072432 0600     lsl     r0,r0,#0x18
08072434 0E05     lsr     r5,r0,#0x18			@Save Magic Level gain to r5
08072436 6830     ldr     r0,[r6]
08072438 19C0     add     r0,r0,r7				
0807243A 4654     mov     r4,r10
0807243C 73C4     strb    r4,[r0,#0xF]			@Increment PC's level
0807243E 6831     ldr     r1,[r6]
08072440 19C9     add     r1,r1,r7				@Re-calculating the PC data offset, again...
08072442 8AC8     ldrh    r0,[r1,#0x16]			@Increasing max HP
08072444 9A02     ldr     r2,[sp,#0x8]
08072446 1880     add     r0,r0,r2
08072448 82C8     strh    r0,[r1,#0x16]
0807244A 6831     ldr     r1,[r6]
0807244C 19C9     add     r1,r1,r7
0807244E 8B48     ldrh    r0,[r1,#0x1A]			@Increasing max MP
08072450 9B03     ldr     r3,[sp,#0xC]
08072452 18C0     add     r0,r0,r3
08072454 8348     strh    r0,[r1,#0x1A]
08072456 6831     ldr     r1,[r6]
08072458 19C9     add     r1,r1,r7
0807245A 7F48     ldrb    r0,[r1,#0x1D]			@Increasing Strength
0807245C 9C04     ldr     r4,[sp,#0x10]
0807245E 1900     add     r0,r0,r4
08072460 7748     strb    r0,[r1,#0x1D]
08072462 6831     ldr     r1,[r6]
08072464 19C9     add     r1,r1,r7
08072466 7F88     ldrb    r0,[r1,#0x1E]			@Agility
08072468 4448     add     r0,r9
0807246A 7788     strb    r0,[r1,#0x1E]
0807246C 6831     ldr     r1,[r6]
0807246E 19C9     add     r1,r1,r7
08072470 7FC8     ldrb    r0,[r1,#0x1F]			@Intellect
08072472 9A05     ldr     r2,[sp,#0x14]
08072474 1880     add     r0,r0,r2
08072476 77C8     strb    r0,[r1,#0x1F]
08072478 6831     ldr     r1,[r6]
0807247A 19C9     add     r1,r1,r7
0807247C 3120     add     r1,#0x20				@Stamina
0807247E 7808     ldrb    r0,[r1]
08072480 9B06     ldr     r3,[sp,#0x18]
08072482 18C0     add     r0,r0,r3
08072484 7008     strb    r0,[r1]
08072486 6831     ldr     r1,[r6]
08072488 19C9     add     r1,r1,r7
0807248A 3121     add     r1,#0x21				@Luck
0807248C 7808     ldrb    r0,[r1]
0807248E 9C07     ldr     r4,[sp,#0x1C]
08072490 1900     add     r0,r0,r4
08072492 7008     strb    r0,[r1]
08072494 6831     ldr     r1,[r6]
08072496 19C9     add     r1,r1,r7
08072498 7F08     ldrb    r0,[r1,#0x1C]			@Increasing Magic Level
0807249A 1828     add     r0,r5,r0
0807249C 7708     strb    r0,[r1,#0x1C]
0807249E 482C     ldr     r0,=#0x8226FD6		@Now let's increase Accuracy
080724A0 9908     ldr     r1,[sp,#0x20]			@Load Class ID...
080724A2 1808     add     r0,r1,r0				@Move to this class's Acc/Level...
080724A4 7801     ldrb    r1,[r0]				@...And load the gain
080724A6 4642     mov     r2,r8					@Finally, we use r8's copy of the PC's data struct
080724A8 8C50     ldrh    r0,[r2,#0x22]			@and add to the PC's Acc
080724AA 1840     add     r0,r0,r1
080724AC 0400     lsl     r0,r0,#0x10
080724AE 0C00     lsr     r0,r0,#0x10
080724B0 1C01     mov     r1,r0
080724B2 28FF     cmp     r0,#0xFF
080724B4 D900     bls     #0x80724B8			@Cap accuracy to 255 base
080724B6 21FF     mov     r1,#0xFF
080724B8 4643     mov     r3,r8
080724BA 8459     strh    r1,[r3,#0x22]
080724BC 4825     ldr     r0,=#0x8226FE2		@Do the same for Magic Defense
080724BE 9C08     ldr     r4,[sp,#0x20]
080724C0 1820     add     r0,r4,r0
080724C2 7801     ldrb    r1,[r0]
080724C4 8CD8     ldrh    r0,[r3,#0x26]
080724C6 1840     add     r0,r0,r1
080724C8 0400     lsl     r0,r0,#0x10
080724CA 0C00     lsr     r0,r0,#0x10
080724CC 1C01     mov     r1,r0
080724CE 28FF     cmp     r0,#0xFF
080724D0 D900     bls     #0x80724D4			@Also capped to 255
080724D2 21FF     mov     r1,#0xFF
080724D4 4640     mov     r0,r8
080724D6 84C1     strh    r1,[r0,#0x26]
080724D8 8C80     ldrh    r0,[r0,#0x24]			@Now, if Agility went up also increase base Evade by 1
080724DA 4448     add     r0,r9
080724DC 0400     lsl     r0,r0,#0x10
080724DE 0C00     lsr     r0,r0,#0x10
080724E0 1C01     mov     r1,r0
080724E2 28FF     cmp     r0,#0xFF
080724E4 D900     bls     #0x80724E8			@It too will cap at 255
080724E6 21FF     mov     r1,#0xFF
080724E8 4642     mov     r2,r8
080724EA 8491     strh    r1,[r2,#0x24]
080724EC 4669     mov     r1,r13
080724EE 2000     mov     r0,#0x0
080724F0 8008     strh    r0,[r1]				@Set [sp] to zero
080724F2 9B01     ldr     r3,[sp,#0x4]			@Load BattleMem base offset
080724F4 4818     ldr     r0,=#0x535C
080724F6 181C     add     r4,r3,r0				@battleMem+$535C will hold text data related to levelup
080724F8 4A18     ldr     r2,=#0x100000E
080724FA 4668     mov     r0,r13
080724FC 1C21     mov     r1,r4
080724FE 4B18     ldr     r3,=#0x818C075		@This runs CPUSet; copy byte at [sp], which is 0x0, to r1
08072500 F119FEAA bl      #0x818C258			@So for now, we zero out the region at BattleMem+$535C
08072504 6830     ldr     r0,[r6]
08072506 19C0     add     r0,r0,r7				@First, store the PC's permanent data pointer
08072508 6020     str     r0,[r4]
0807250A 4669     mov     r1,r13				@Now let's store all of the stat increase values to the +$535C region!
0807250C 8909     ldrh    r1,[r1,#0x8]
0807250E 80A1     strh    r1,[r4,#0x4]
08072510 466A     mov     r2,r13
08072512 8992     ldrh    r2,[r2,#0xC]
08072514 80E2     strh    r2,[r4,#0x6]
08072516 466B     mov     r3,r13
08072518 8A1B     ldrh    r3,[r3,#0x10]
0807251A 81E3     strh    r3,[r4,#0xE]
0807251C 4648     mov     r0,r9
0807251E 8220     strh    r0,[r4,#0x10]
08072520 4669     mov     r1,r13
08072522 8A89     ldrh    r1,[r1,#0x14]
08072524 8261     strh    r1,[r4,#0x12]
08072526 466A     mov     r2,r13
08072528 8B12     ldrh    r2,[r2,#0x18]
0807252A 82A2     strh    r2,[r4,#0x14]
0807252C 466B     mov     r3,r13
0807252E 8B9B     ldrh    r3,[r3,#0x1C]
08072530 82E3     strh    r3,[r4,#0x16]
08072532 8325     strh    r5,[r4,#0x18]
08072534 2001     mov     r0,#0x1				@Since a levelup did occur, return 0x1
08072536 B00A     add     sp,#0x28
08072538 BC38     pop     {r3-r5}
0807253A 4698     mov     r8,r3
0807253C 46A1     mov     r9,r4
0807253E 46AA     mov     r10,r5
08072540 BCF0     pop     {r4-r7}
08072542 BC02     pop     {r1}
08072544 4708     bx      r1
08072546 0000
08072548 4AEC
0807254A 0000
0807254C A191
0807254E 0806
08072550 6FD6
08072552 0822
08072554 6FE2
08072556 0822
08072558 535C
0807255A 0000
0807255C 000E
0807255E 0100
08072560 C075
08072562 0818

