@   This is also used for weapon impact effects!
@	r0 - pointer to variable memory?
@	r1 - Animation ID
@	r2 - Which unit is casting the spell (from 0x0 to 0xC)
@	r3 - Which unit to play the animation against (for ST spells only?)
@	[sp+$70] - Whether animation is for a spell or weapon impact (note offset here is from after sp adjustment @ $1E306)


0801E2FC B5F0     push    {r4-r7,r14}
0801E2FE 4657     mov     r7,r10
0801E300 464E     mov     r6,r9
0801E302 4645     mov     r5,r8
0801E304 B4E0     push    {r5-r7}
0801E306 B094     add     sp,-#0x50
0801E308 1C07     mov     r7,r0
0801E30A 0412     lsl     r2,r2,#0x10
0801E30C 1412     asr     r2,r2,#0x10
0801E30E 041B     lsl     r3,r3,#0x10
0801E310 141B     asr     r3,r3,#0x10
0801E312 20B4     mov     r0,#0xB4
0801E314 19C0     add     r0,r0,r7
0801E316 4680     mov     r8,r0				@Will store the animID; r8 = varMem + 0xB4
0801E318 6806     ldr     r6,[r0]			@If this is already nonzero, skip the rest of this routine
0801E31A 2E00     cmp     r6,#0x0
0801E31C D001     beq     #0x801E322
0801E31E 2000     mov     r0,#0x0
0801E320 E2B5     b       #0x801E88E		@Skip to end and do nothing
0801E322 4640     mov     r0,r8
0801E324 6001     str     r1,[r0]			@Store animID to varMem + 0xB4
0801E326 49F4     ldr     r1,=#0xB57C
0801E328 1878     add     r0,r7,r1
0801E32A 7002     strb    r2,[r0]			@Store caster's actor ID to varMem + 0xB57C
0801E32C 4AF3     ldr     r2,=#0xB57D
0801E32E 18B8     add     r0,r7,r2
0801E330 7003     strb    r3,[r0]			@Store target's actor ID to varMem + 0xB57D
0801E332 23B8     mov     r3,#0xB8
0801E334 19DB     add     r3,r3,r7
0801E336 4699     mov     r9,r3				@r9 = varMem + 0xB8
0801E338 981C     ldr     r0,[sp,#0x70]		@Load Spell/Weapon identifier
0801E33A 6018     str     r0,[r3]			@Store to varMem + 0xB8
0801E33C 48F0     ldr     r0,=#0xB590
0801E33E 1839     add     r1,r7,r0
0801E340 2080     mov     r0,#0x80
0801E342 0240     lsl     r0,r0,#0x9
0801E344 6008     str     r0,[r1]			@Store 0x10000 to varMem + 0xB590
0801E346 49EF     ldr     r1,=#0xB580
0801E348 1878     add     r0,r7,r1
0801E34A 6006     str     r6,[r0]			@Store 0x0 to varMem + 0xB580
0801E34C 3207     add     r2,#0x7
0801E34E 18B8     add     r0,r7,r2
0801E350 6006     str     r6,[r0]			@Store 0x0 to varMem + 0xB584
0801E352 4BED     ldr     r3,=#0xB3A1
0801E354 18F8     add     r0,r7,r3
0801E356 7006     strb    r6,[r0]			@...and to verMem + 0xB3A1 (byte)
0801E358 1C39     mov     r1,r7
0801E35A 31BC     add     r1,#0xBC			@varMem + 0xBC
0801E35C 2001     mov     r0,#0x1
0801E35E 4240     neg     r0,r0
0801E360 6008     str     r0,[r1]			@Store -1 to that
0801E362 49EA     ldr     r1,=#0xB588
0801E364 1878     add     r0,r7,r1
0801E366 7006     strb    r6,[r0]			@Store 0 to varMem + 0xB588 (byt)
0801E368 3206     add     r2,#0x6
0801E36A 18B8     add     r0,r7,r2			@And to 0xB58A (hw)
0801E36C 8006     strh    r6,[r0]
0801E36E 4BE8     ldr     r3,=#0xB58C
0801E370 18F8     add     r0,r7,r3
0801E372 8006     strh    r6,[r0]			@And to 0xB58C (hw)
0801E374 4669     mov     r1,r13
0801E376 2020     mov     r0,#0x20
0801E378 8008     strh    r0,[r1]			@Store 0x20 to [sp+0x20} (hw)
0801E37A 49E6     ldr     r1,=#0xB4B4
0801E37C 1878     add     r0,r7,r1
0801E37E 6801     ldr     r1,[r0]			@Some sort of 0201---- address; destination address
0801E380 4AE5     ldr     r2,=#0x1000400	@Mode; 0x400 halfwords, fill with the single halfword[r0]
0801E382 4668     mov     r0,r13			@Copy from stack (hw there is 0020)
0801E384 4CE5     ldr     r4,=#0x818C075	@swi CPUSet; bx lr
0801E386 F16DFF69 bl      #0x818C25C		@Store 0x400 copies of 0x0020 to mem starting at [varMem + 0xB4B4]
0801E38A 4668     mov     r0,r13
0801E38C 8006     strh    r6,[r0]			@Store 0x0 to [sp]
0801E38E 4AE4     ldr     r2,=#0xB4B0
0801E390 18B8     add     r0,r7,r2
0801E392 6801     ldr     r1,[r0]			@Dest = [varMem + 0xB4B0]
0801E394 4AE3     ldr     r2,=#0x1002000	@
0801E396 4668     mov     r0,r13			@Store 0x2000 copies of 0x0000 to mem starting at [varMem + 0xB4B0]
0801E398 F16DFF60 bl      #0x818C25C
0801E39C 4668     mov     r0,r13
0801E39E 8006     strh    r6,[r0]
0801E3A0 4BE1     ldr     r3,=#0xB56C
0801E3A2 18F8     add     r0,r7,r3
0801E3A4 6801     ldr     r1,[r0]
0801E3A6 4DE1     ldr     r5,=#0x1000200
0801E3A8 4668     mov     r0,r13
0801E3AA 1C2A     mov     r2,r5				@Store 0x200 copies of 0x0000 to mem starting at [varMem + 0xB56C]
0801E3AC F16DFF56 bl      #0x818C25C
0801E3B0 4668     mov     r0,r13
0801E3B2 8006     strh    r6,[r0]
0801E3B4 49DE     ldr     r1,=#0xB570
0801E3B6 1878     add     r0,r7,r1
0801E3B8 6801     ldr     r1,[r0]
0801E3BA 4668     mov     r0,r13
0801E3BC 1C2A     mov     r2,r5				@As above, but storing to [varMem + 0xB570]
0801E3BE F16DFF4D bl      #0x818C25C
0801E3C2 4668     mov     r0,r13
0801E3C4 8006     strh    r6,[r0]
0801E3C6 4ADB     ldr     r2,=#0xB574
0801E3C8 18B8     add     r0,r7,r2
0801E3CA 6801     ldr     r1,[r0]
0801E3CC 4ADA     ldr     r2,=#0x1000100
0801E3CE 4668     mov     r0,r13			@Store 0x100 copies of 0x0000 to [varMem + 0xB574]
0801E3D0 F16DFF44 bl      #0x818C25C
0801E3D4 4643     mov     r3,r8				@AnimID pointer....
0801E3D6 9311     str     r3,[sp,#0x44]		@Store animID pointer
0801E3D8 4648     mov     r0,r9				@Spell/Weapon identifier pointer....
0801E3DA 9012     str     r0,[sp,#0x48]		@Store Spell/Weapon identifier pointer
0801E3DC 1C3E     mov     r6,r7
0801E3DE 3678     add     r6,#0x78			@varMem + 0x78
0801E3E0 2180     mov     r1,#0x80
0801E3E2 19C9     add     r1,r1,r7			@varMem + 0x80....
0801E3E4 4688     mov     r8,r1				@...moves to r8
0801E3E6 2288     mov     r2,#0x88
0801E3E8 19D2     add     r2,r2,r7
0801E3EA 4691     mov     r9,r2				@varMem + 0x88 moves to r9
0801E3EC 2390     mov     r3,#0x90
0801E3EE 19DB     add     r3,r3,r7			@varMem + 0x90 moves to r12
0801E3F0 469C     mov     r12,r3
0801E3F2 1C38     mov     r0,r7
0801E3F4 30A0     add     r0,#0xA0			@varMem + 0xA0 moves to sp+0x38
0801E3F6 900E     str     r0,[sp,#0x38]
0801E3F8 1C39     mov     r1,r7
0801E3FA 3198     add     r1,#0x98			@varMem + 0x98 moves to sp+0x34
0801E3FC 910D     str     r1,[sp,#0x34]
0801E3FE 1C3A     mov     r2,r7
0801E400 32A8     add     r2,#0xA8			@varMem + 0xA8 moves to sp+0x3C
0801E402 920F     str     r2,[sp,#0x3C]
0801E404 1C3B     mov     r3,r7
0801E406 33B0     add     r3,#0xB0			@varMem + 0xB0 moves to sp+0x40
0801E408 9310     str     r3,[sp,#0x40]
0801E40A 3020     add     r0,#0x20			@varMem + 0xC0 moves to sp+0x4C
0801E40C 9013     str     r0,[sp,#0x4C]
0801E40E 3928     sub     r1,#0x28			@varMem + 0x70 moves to sp+0x24
0801E410 9109     str     r1,[sp,#0x24]
0801E412 3A37     sub     r2,#0x37			@varMem + 0x71 moves to sp+0x28
0801E414 920A     str     r2,[sp,#0x28]
0801E416 3B3E     sub     r3,#0x3E			@varMem + 0x72 moves to sp+0x2C
0801E418 930B     str     r3,[sp,#0x2C]
0801E41A 384D     sub     r0,#0x4D			@varMem + 0x73 moves to sp+0x30
0801E41C 900C     str     r0,[sp,#0x30]
0801E41E 2400     mov     r4,#0x0
0801E420 49C6     ldr     r1,=#0xAEA8
0801E422 187B     add     r3,r7,r1			@r3 AEA8
0801E424 1C3A     mov     r2,r7
0801E426 254F     mov     r5,#0x4F			@loop counter
0801E428 48C5     ldr     r0,=#0xAEA0
0801E42A 1811     add     r1,r2,r0			@r1 = varMem + 0xAEA0
0801E42C 20FF     mov     r0,#0xFF
0801E42E 7008     strb    r0,[r1]			@store 0xFF to varMem + 0xAEA0
0801E430 605C     str     r4,[r3,#0x4]		@store 0x0000 to varMem + 0xAEAC
0801E432 601C     str     r4,[r3]			@and to +0xAEA8
0801E434 49C3     ldr     r1,=#0xAEA6
0801E436 1850     add     r0,r2,r1
0801E438 8004     strh    r4,[r0]			@and store 0x0000 to +0xAEA6
0801E43A 48C3     ldr     r0,=#0xAEA4
0801E43C 1811     add     r1,r2,r0
0801E43E 2080     mov     r0,#0x80
0801E440 8008     strh    r0,[r1]			@store 0x0080 to varMem + 0xAEA4
0801E442 49C2     ldr     r1,=#0xAEA2
0801E444 1850     add     r0,r2,r1
0801E446 7004     strb    r4,[r0]			@store 0x00 to +0xAEA2
0801E448 48C1     ldr     r0,=#0xAEA1
0801E44A 1811     add     r1,r2,r0
0801E44C 2040     mov     r0,#0x40
0801E44E 7008     strb    r0,[r1]			@store 0x40 to +0xAEA1
0801E450 3310     add     r3,#0x10			@subtract these two by 10
0801E452 3210     add     r2,#0x10			@
0801E454 3D01     sub     r5,#0x1
0801E456 2D00     cmp     r5,#0x0			@so, repeat for 80 16-byte chunks
0801E458 DAE6     bge     #0x801E428		@looks like 800000000000000000000000FF400000 over 80 lines
0801E45A 4DBE     ldr     r5,=#0x801EC75
0801E45C 24FF     mov     r4,#0xFF
0801E45E 2300     mov     r3,#0x0
0801E460 4ABD     ldr     r2,=#0xB4E4
0801E462 18B9     add     r1,r7,r2			@r1 = varMem + 0xB4E4
0801E464 221F     mov     r2,#0x1F			@r2 = Loop Counter
0801E466 7808     ldrb    r0,[r1]			@Loop start, load from r1
0801E468 4320     orr     r0,r4
0801E46A 7008     strb    r0,[r1]
0801E46C 704B     strb    r3,[r1,#0x1]		@Stores 'FF 00 00 00' 32 times, going forward
0801E46E 3104     add     r1,#0x4
0801E470 3A01     sub     r2,#0x1
0801E472 2A00     cmp     r2,#0x0
0801E474 DAF7     bge     #0x801E466		@Loop End
0801E476 2200     mov     r2,#0x0			@store 0x2
0801E478 2105     mov     r1,#0x5
0801E47A 4BB8     ldr     r3,=#0xB4F8		@start at varMem + 0xB4F8
0801E47C 18F8     add     r0,r7,r3
0801E47E 7002     strb    r2,[r0]			@Loop start, store 0x0
0801E480 3804     sub     r0,#0x4			@Decrement offset by 4
0801E482 3901     sub     r1,#0x1
0801E484 2900     cmp     r1,#0x0			@stores 0x0 six times, going backward
0801E486 DAFA     bge     #0x801E47E		@Loop six times
0801E488 2202     mov     r2,#0x2			@Store 0x2
0801E48A 49B5     ldr     r1,=#0xB4FC		@start at varMem + 0xB4FC
0801E48C 1878     add     r0,r7,r1
0801E48E 2103     mov     r1,#0x3
0801E490 7002     strb    r2,[r0]			@Loop start...
0801E492 3004     add     r0,#0x4			@Increment offset by 4
0801E494 3901     sub     r1,#0x1
0801E496 2900     cmp     r1,#0x0
0801E498 DAFA     bge     #0x801E490		@repeat four times
0801E49A 2201     mov     r2,#0x1			@Store 0x1
0801E49C 4BB1     ldr     r3,=#0xB524		@start at varMem + 0xB524
0801E49E 18F8     add     r0,r7,r3
0801E4A0 2103     mov     r1,#0x3			@Loop four times
0801E4A2 7002     strb    r2,[r0]
0801E4A4 3004     add     r0,#0x4			@Store to every fourth byte, going forward
0801E4A6 3901     sub     r1,#0x1
0801E4A8 2900     cmp     r1,#0x0
0801E4AA DAFA     bge     #0x801E4A2
0801E4AC 49AE     ldr     r1,=#0xB4BE		@varMem + 0xB4BE (also written as +0xoffset)
0801E4AE 1878     add     r0,r7,r1
0801E4B0 2200     mov     r2,#0x0
0801E4B2 4692     mov     r10,r2
0801E4B4 4653     mov     r3,r10			@Store 0x0000
0801E4B6 8003     strh    r3,[r0]			@to varMem + 0xB4BE...
0801E4B8 3102     add     r1,#0x2
0801E4BA 1878     add     r0,r7,r1
0801E4BC 8003     strh    r3,[r0]			@...and +0xB4C0
0801E4BE 4AAB     ldr     r2,=#0xB4C2
0801E4C0 18B8     add     r0,r7,r2
0801E4C2 8003     strh    r3,[r0]			@...and +0xB4C2
0801E4C4 4BAA     ldr     r3,=#0xB4C4
0801E4C6 18F8     add     r0,r7,r3
0801E4C8 4651     mov     r1,r10
0801E4CA 8001     strh    r1,[r0]			@...and +0xB4C4
0801E4CC 3204     add     r2,#0x4			@0xB4C6
0801E4CE 18B8     add     r0,r7,r2
0801E4D0 2108     mov     r1,#0x8
0801E4D2 8001     strh    r1,[r0]			@store 0x0008 to +0xB4C6
0801E4D4 3304     add     r3,#0x4
0801E4D6 18F8     add     r0,r7,r3			@...and to 0xB4C8
0801E4D8 8001     strh    r1,[r0]
0801E4DA 49A6     ldr     r1,=#0xB4D2
0801E4DC 1878     add     r0,r7,r1
0801E4DE 4652     mov     r2,r10
0801E4E0 8002     strh    r2,[r0]			@store 0x0000 to +0xB4D2
0801E4E2 330C     add     r3,#0xC
0801E4E4 18F8     add     r0,r7,r3
0801E4E6 8002     strh    r2,[r0]			@...and to +0xB4D4
0801E4E8 3104     add     r1,#0x4
0801E4EA 1878     add     r0,r7,r1			@...and to +0xB4D6 (lots of space saving possible in this area of code...)
0801E4EC 8002     strh    r2,[r0]
0801E4EE 4AA2     ldr     r2,=#0xB4D8
0801E4F0 18B8     add     r0,r7,r2
0801E4F2 4653     mov     r3,r10
0801E4F4 8003     strh    r3,[r0]			@...and to +0xB4D8
0801E4F6 3104     add     r1,#0x4
0801E4F8 1878     add     r0,r7,r1
0801E4FA 8003     strh    r3,[r0]			@...and +0xB4DA
0801E4FC 3204     add     r2,#0x4
0801E4FE 18B8     add     r0,r7,r2
0801E500 8003     strh    r3,[r0]			@...and 0xB4DC
0801E502 2380     mov     r3,#0x80
0801E504 04DB     lsl     r3,r3,#0x13		@r3 = 0x40000000; I/O area
0801E506 8818     ldrh    r0,[r3]			@load first hw from I/O
0801E508 2280     mov     r2,#0x80
0801E50A 0092     lsl     r2,r2,#0x2
0801E50C 1C11     mov     r1,r2
0801E50E 4308     orr     r0,r1				@orr w/ 0x200
0801E510 8030     strh    r0,[r6]			@store in varMem + 0x78
0801E512 489A     ldr     r0,=#0x400000A
0801E514 8801     ldrh    r1,[r0]			@Load another I/O hw
0801E516 489A     ldr     r0,=#0xFFFC
0801E518 4008     and     r0,r1				@strip bits 0-1 from I/O hw
0801E51A 2100     mov     r1,#0x0
0801E51C 466B     mov     r3,r13
0801E51E 8219     strh    r1,[r3,#0x10]		@store 0x0 to [sp+0x10]
0801E520 2201     mov     r2,#0x1			@now add bit 0 to I/O hw
0801E522 4310     orr     r0,r2
0801E524 4643     mov     r3,r8
0801E526 8018     strh    r0,[r3]			@and store to varMem + 0x80
0801E528 4896     ldr     r0,=#0x4000048
0801E52A 8800     ldrh    r0,[r0]
0801E52C 4649     mov     r1,r9
0801E52E 8008     strh    r0,[r1]			@store IO $48 to varMem + 0x88
0801E530 4895     ldr     r0,=#0x400004A
0801E532 8800     ldrh    r0,[r0]
0801E534 4662     mov     r2,r12
0801E536 8010     strh    r0,[r2]			@store IO $4A to varMem + 0xD0
0801E538 4650     mov     r0,r10
0801E53A 9B0E     ldr     r3,[sp,#0x38]		@varMem + 0xA0
0801E53C 8018     strh    r0,[r3]			@store 0x0000 there
0801E53E 990D     ldr     r1,[sp,#0x34]		@varMem + 0x98
0801E540 8008     strh    r0,[r1]			@and there
0801E542 9A0F     ldr     r2,[sp,#0x3C]		@varMem + 0xA8
0801E544 8010     strh    r0,[r2]			@and there
0801E546 9B10     ldr     r3,[sp,#0x40]		@varMem + 0xB0
0801E548 8018     strh    r0,[r3]			@and there!
0801E54A 2101     mov     r1,#0x1
0801E54C 4249     neg     r1,r1				@r1 = mode select, r0 = varMem offset
0801E54E 1C38     mov     r0,r7				@subroutine here has two possible modes, but I'll describe it as it applies to this situation:
0801E550 F16DFE86 bl      #0x818C260		@Since r1 is negative, stores 0x000000 to [r0+C8], then:
0801E554 498D     ldr     r1,=#0x81BF050	@stores 0x00 to varMem + 0xCC, target ID byte to +0xCD, leaves +0xCE-CF alone, fills next 0x28 bytes with zeroes, repeats 256 times
0801E556 9A12     ldr     r2,[sp,#0x48]		@Load Spell/Weapon identifier pointer
0801E558 6810     ldr     r0,[r2]			@...and load the item in question
0801E55A 0080     lsl     r0,r0,#0x2		@
0801E55C 1840     add     r0,r0,r1
0801E55E 6800     ldr     r0,[r0]			@Load the animation data table pointer to use (there's 2 possibilities)
0801E560 9005     str     r0,[sp,#0x14]		@And store to sp+0x14
0801E562 9B11     ldr     r3,[sp,#0x44]		@Load varMem + 0xB4 (animation ID)
0801E564 6818     ldr     r0,[r3]
0801E566 0100     lsl     r0,r0,#0x4		@Multiply by 16...
0801E568 9905     ldr     r1,[sp,#0x14]
0801E56A 1840     add     r0,r0,r1			@Index to the animation pointer entry...
0801E56C 6840     ldr     r0,[r0,#0x4]		@Load the anim pointer itself...
0801E56E 9A13     ldr     r2,[sp,#0x4C]		@Load varMem + 0xC0
0801E570 6010     str     r0,[r2]			@Store anim pointer to varMem + 0xC0
0801E572 4B87     ldr     r3,=#0xAE9C
0801E574 18FB     add     r3,r7,r3
0801E576 9306     str     r3,[sp,#0x18]		@Store varMem + 0xAE9C to stack
0801E578 6818     ldr     r0,[r3]			@Also load its contents
0801E57A 4986     ldr     r1,=#0x287C
0801E57C 1840     add     r0,r0,r1			@Add 0x287C to it..
0801E57E 6800     ldr     r0,[r0]			@And load what's there (another pointer)
0801E580 3050     add     r0,#0x50			@Add 0x50 to it
0801E582 7801     ldrb    r1,[r0]			@And load the byte at that location
0801E584 4A84     ldr     r2,=#0xB578
0801E586 18B8     add     r0,r7,r2
0801E588 8001     strh    r1,[r0]			@Store as hw to varMem + 0xB578
0801E58A 6838     ldr     r0,[r7]			@Load pointer stored at start of varMem
0801E58C 4B83     ldr     r3,=#0x4C60		@Advance 0x4C60 bytes from there...
0801E58E 18C0     add     r0,r0,r3
0801E590 7801     ldrb    r1,[r0]			@And load the byte at that spot
0801E592 3202     add     r2,#0x2
0801E594 18B8     add     r0,r7,r2			@Advance to varMem + 0xB57A
0801E596 8001     strh    r1,[r0]			@and store that byte there as a halfword
0801E598 4B81     ldr     r3,=#0xB3A0
0801E59A 18F9     add     r1,r7,r3
0801E59C 20FF     mov     r0,#0xFF
0801E59E 7008     strb    r0,[r1]			@Store 0xFF to varMem + 0xB3A0
0801E5A0 6839     ldr     r1,[r7]
0801E5A2 4880     ldr     r0,=#0x4C10		@Go to [varMem] + 0x4C10
0801E5A4 180A     add     r2,r1,r0
0801E5A6 88D0     ldrh    r0,[r2,#0x6]		@Copy one halfword forward
0801E5A8 8110     strh    r0,[r2,#0x8]		@more similar stuff...
0801E5AA 4B7F     ldr     r3,=#0x4C64
0801E5AC 18CA     add     r2,r1,r3
0801E5AE 88D0     ldrh    r0,[r2,#0x6]
0801E5B0 8110     strh    r0,[r2,#0x8]
0801E5B2 4A7A     ldr     r2,=#0x4C60
0801E5B4 1888     add     r0,r1,r2
0801E5B6 7802     ldrb    r2,[r0]
0801E5B8 3B03     sub     r3,#0x3
0801E5BA 18C8     add     r0,r1,r3
0801E5BC 7002     strb    r2,[r0]
0801E5BE 4A7B     ldr     r2,=#0x4C84
0801E5C0 1888     add     r0,r1,r2
0801E5C2 7800     ldrb    r0,[r0]
0801E5C4 3324     add     r3,#0x24
0801E5C6 18C9     add     r1,r1,r3
0801E5C8 7008     strb    r0,[r1]
0801E5CA 6839     ldr     r1,[r7]
0801E5CC 4878     ldr     r0,=#0x4B98
0801E5CE 180A     add     r2,r1,r0
0801E5D0 88D0     ldrh    r0,[r2,#0x6]
0801E5D2 8110     strh    r0,[r2,#0x8]
0801E5D4 3B99     sub     r3,#0x99
0801E5D6 18CA     add     r2,r1,r3
0801E5D8 88D0     ldrh    r0,[r2,#0x6]
0801E5DA 8110     strh    r0,[r2,#0x8]
0801E5DC 4A75     ldr     r2,=#0x4BE8
0801E5DE 1888     add     r0,r1,r2
0801E5E0 7802     ldrb    r2,[r0]
0801E5E2 3B03     sub     r3,#0x3
0801E5E4 18C8     add     r0,r1,r3
0801E5E6 7002     strb    r2,[r0]
0801E5E8 4A73     ldr     r2,=#0x4C0C
0801E5EA 1888     add     r0,r1,r2
0801E5EC 7800     ldrb    r0,[r0]
0801E5EE 3324     add     r3,#0x24
0801E5F0 18C9     add     r1,r1,r3
0801E5F2 7008     strb    r0,[r1]
0801E5F4 9906     ldr     r1,[sp,#0x18]		@Load varMem + 0xAE9C; alias [varMem]
0801E5F6 6808     ldr     r0,[r1]
0801E5F8 4A66     ldr     r2,=#0x287C
0801E5FA 1880     add     r0,r0,r2
0801E5FC 6802     ldr     r2,[r0]
0801E5FE 88D0     ldrh    r0,[r2,#0x6]
0801E600 8110     strh    r0,[r2,#0x8]
0801E602 1C11     mov     r1,r2
0801E604 3154     add     r1,#0x54
0801E606 88C8     ldrh    r0,[r1,#0x6]
0801E608 8108     strh    r0,[r1,#0x8]
0801E60A 1C10     mov     r0,r2
0801E60C 3050     add     r0,#0x50
0801E60E 7800     ldrb    r0,[r0]
0801E610 3903     sub     r1,#0x3
0801E612 7008     strb    r0,[r1]
0801E614 1C10     mov     r0,r2
0801E616 3074     add     r0,#0x74
0801E618 7801     ldrb    r1,[r0]
0801E61A 3001     add     r0,#0x1
0801E61C 7001     strb    r1,[r0]
0801E61E 9B11     ldr     r3,[sp,#0x44]		@Load animID pointer!
0801E620 6818     ldr     r0,[r3]			@Load animID
0801E622 0100     lsl     r0,r0,#0x4		@Multiply by 16...
0801E624 9905     ldr     r1,[sp,#0x14]		@Load the pointer to anim.data table (PC or NPC, or ST/MT?)
0801E626 1840     add     r0,r0,r1			@Advance to the anim's 16-byte entry
0801E628 6881     ldr     r1,[r0,#0x8]		@Load GFX Tile data
0801E62A 2900     cmp     r1,#0x0
0801E62C D044     beq     #0x801E6B8		@If nothing's there, skip GFX handling
0801E62E 9A06     ldr     r2,[sp,#0x18]		@Dunno what part this section play exactly
0801E630 6810     ldr     r0,[r2]
0801E632 4B58     ldr     r3,=#0x287C
0801E634 18C0     add     r0,r0,r3
0801E636 6800     ldr     r0,[r0]
0801E638 4681     mov     r9,r0
0801E63A 88C0     ldrh    r0,[r0,#0x6]
0801E63C 4680     mov     r8,r0
0801E63E 464B     mov     r3,r9
0801E640 681A     ldr     r2,[r3]
0801E642 4442     add     r2,r8
0801E644 9207     str     r2,[sp,#0x1C]		@Stores VRAM offset destination to stack
0801E646 A801     add     r0,sp,#0x4
0801E648 4A5C     ldr     r2,=#0x8014EB1
0801E64A F16DFE03 bl      #0x818C254		@Find free space to stick GFX tiles in, then LZ77 decompress to that spot?
0801E64E A801     add     r0,sp,#0x4		@Returns pointer to pointer to decompressed OBJ Tiles
0801E650 2100     mov     r1,#0x0
0801E652 4A5B     ldr     r2,=#0x8014E4D
0801E654 F16DFDFE bl      #0x818C254		@Finds size of uncompressed OBJ Tiles, in bytes, from size byte
0801E658 1C04     mov     r4,r0
0801E65A 0424     lsl     r4,r4,#0x10
0801E65C 0C25     lsr     r5,r4,#0x10		@Tucks the result away in r5
0801E65E A801     add     r0,sp,#0x4
0801E660 2100     mov     r1,#0x0
0801E662 4A58     ldr     r2,=#0x8014E39
0801E664 F16DFDF6 bl      #0x818C254		@Returns pointer to actual start of tile data..?
0801E668 0CA4     lsr     r4,r4,#0x12		@Size/4, or number of words
0801E66A 2180     mov     r1,#0x80
0801E66C 04C9     lsl     r1,r1,#0x13		@0x4000000; datasize = 32bit
0801E66E 430C     orr     r4,r1				@Setting Mode; 32bit data size, wordcount = (spell GFX word count)
0801E670 9907     ldr     r1,[sp,#0x1C]		@Loads VRAM offset to store tile data to?
0801E672 1C22     mov     r2,r4				@I/O pointer
0801E674 4B29     ldr     r3,=#0x818C075	@r0 contains current offset of tile data
0801E676 F16DFDEF bl      #0x818C258		@CPUSet
0801E67A A801     add     r0,sp,#0x4		@pointers to GFX data in WRAM
0801E67C 2102     mov     r1,#0x2			@Parameter? Causes one part to be skipped
0801E67E 4A52     ldr     r2,=#0x8014F11	@Store 0x8EDC530 to r0+4, do some other things...
0801E680 F16DFDE8 bl      #0x818C254
0801E684 464A     mov     r2,r9
0801E686 88D0     ldrh    r0,[r2,#0x6]
0801E688 182D     add     r5,r5,r0			@Add to GFX data length...
0801E68A 80D5     strh    r5,[r2,#0x6]		@And store back
0801E68C 4643     mov     r3,r8				@This stuff is beyond me...
0801E68E 095B     lsr     r3,r3,#0x5
0801E690 4698     mov     r8,r3
0801E692 464B     mov     r3,r9
0801E694 3350     add     r3,#0x50
0801E696 7818     ldrb    r0,[r3]
0801E698 0040     lsl     r0,r0,#0x1
0801E69A 3210     add     r2,#0x10
0801E69C 1810     add     r0,r2,r0
0801E69E 4641     mov     r1,r8
0801E6A0 8001     strh    r1,[r0]
0801E6A2 4648     mov     r0,r9
0801E6A4 88C1     ldrh    r1,[r0,#0x6]
0801E6A6 7818     ldrb    r0,[r3]
0801E6A8 3001     add     r0,#0x1
0801E6AA 0040     lsl     r0,r0,#0x1
0801E6AC 1812     add     r2,r2,r0
0801E6AE 0949     lsr     r1,r1,#0x5
0801E6B0 8011     strh    r1,[r2]
0801E6B2 7818     ldrb    r0,[r3]
0801E6B4 3001     add     r0,#0x1
0801E6B6 7018     strb    r0,[r3]
0801E6B8 9911     ldr     r1,[sp,#0x44]		@Load animID pointer
0801E6BA 6808     ldr     r0,[r1]			@Load animID
0801E6BC 0100     lsl     r0,r0,#0x4		
0801E6BE 9A05     ldr     r2,[sp,#0x14]		@Load anim. data table pointer
0801E6C0 1880     add     r0,r0,r2
0801E6C2 68C0     ldr     r0,[r0,#0xC]		@Load this anim's palette data
0801E6C4 4681     mov     r9,r0				@Store it to r9
0801E6C6 2800     cmp     r0,#0x0			@If it doesn't exist, skip this next step
0801E6C8 D100     bne     #0x801E6CC
0801E6CA E0C4     b       #0x801E856
0801E6CC 9B06     ldr     r3,[sp,#0x18]		@Load varMem + 0xAE9C
0801E6CE 6818     ldr     r0,[r3]			@Load the pointer there (same as at varMem + 0x0?)
0801E6D0 4930     ldr     r1,=#0x287C
0801E6D2 1840     add     r0,r0,r1			@Add 0x287C, and load what's there
0801E6D4 6800     ldr     r0,[r0]
0801E6D6 4680     mov     r8,r0
0801E6D8 4645     mov     r5,r8
0801E6DA 3554     add     r5,#0x54
0801E6DC 88EB     ldrh    r3,[r5,#0x6]		@Load target ID..?
0801E6DE 466A     mov     r2,r13
0801E6E0 8413     strh    r3,[r2,#0x20]		@store to [sp+0x20]
0801E6E2 88E8     ldrh    r0,[r5,#0x6]
0801E6E4 0140     lsl     r0,r0,#0x5
0801E6E6 4641     mov     r1,r8
0801E6E8 6D4C     ldr     r4,[r1,#0x54]
0801E6EA 1824     add     r4,r4,r0
0801E6EC A801     add     r0,sp,#0x4		@sp+4
0801E6EE 2100     mov     r1,#0x0
0801E6F0 4A36     ldr     r2,=#0x8014E11	@Store 0x8EDC500 to r0+4,+8, do some other things...
0801E6F2 F16DFDAF bl      #0x818C254
0801E6F6 E06B     b       #0x801E7D0
0801E6F8 B57C    @Here be pointers and data
0801E6FA 0000    
0801E6FC B57D    
0801E6FE 0000    
0801E700 B590    
0801E702 0000    
0801E704 B580    
0801E706 0000    
0801E708 B3A1    
0801E70A 0000    
0801E70C B588    
0801E70E 0000    
0801E710 B58C    
0801E712 0000    
0801E714 B4B4    
0801E716 0000    
0801E718 0400    
0801E71A 0100    
0801E71C C075    
0801E71E 0818    
0801E720 B4B0    
0801E722 0000    
0801E724 2000    
0801E726 0100    
0801E728 B56C    
0801E72A 0000    
0801E72C 0200    
0801E72E 0100    
0801E730 B570    
0801E732 0000    
0801E734 B574    
0801E736 0000    
0801E738 0100    
0801E73A 0100    
0801E73C AEA8    
0801E73E 0000    
0801E740 AEA0    
0801E742 0000    
0801E744 AEA6    
0801E746 0000    
0801E748 AEA4    
0801E74A 0000    
0801E74C AEA2    
0801E74E 0000    
0801E750 AEA1    
0801E752 0000    
0801E754 EC75    
0801E756 0801    
0801E758 B4E4    
0801E75A 0000    
0801E75C B4F8    
0801E75E 0000    
0801E760 B4FC    
0801E762 0000    
0801E764 B524    
0801E766 0000    
0801E768 B4BE    
0801E76A 0000    
0801E76C B4C2    
0801E76E 0000    
0801E770 B4C4    
0801E772 0000    
0801E774 B4D2    
0801E776 0000    
0801E778 B4D8    
0801E77A 0000    
0801E77C 000A    
0801E77E 0400    
0801E780 FFFC    
0801E782 0000    
0801E784 0048    
0801E786 0400    
0801E788 004A    
0801E78A 0400    
0801E78C F050    
0801E78E 081B    
0801E790 AE9C    
0801E792 0000    
0801E794 287C    
0801E796 0000    
0801E798 B578    
0801E79A 0000    
0801E79C 4C60    
0801E79E 0000    
0801E7A0 B3A0    
0801E7A2 0000    
0801E7A4 4C10    
0801E7A6 0000    
0801E7A8 4C64    
0801E7AA 0000    
0801E7AC 4C84    
0801E7AE 0000    
0801E7B0 4B98    
0801E7B2 0000    
0801E7B4 4BE8    
0801E7B6 0000    
0801E7B8 4C0C    
0801E7BA 0000    
0801E7BC 4EB1    
0801E7BE 0801    
0801E7C0 4E4D    
0801E7C2 0801    
0801E7C4 4E39    
0801E7C6 0801    
0801E7C8 4F11    
0801E7CA 0801    
0801E7CC 4E11    
0801E7CE 0801    
0801E7D0 A801     add     r0,sp,#0x4		@
0801E7D2 4649     mov     r1,r9				@Palette data pointer
0801E7D4 4A32     ldr     r2,=#0x8014DCD
0801E7D6 F16DFD3D bl      #0x818C254		@Store palette data ptr to stack (also checks for compression?)
0801E7DA A801     add     r0,sp,#0x4
0801E7DC 2100     mov     r1,#0x0			@Header offset?
0801E7DE 4A31     ldr     r2,=#0x8014DA9
0801E7E0 F16DFD38 bl      #0x818C254		@Returns [r0+8]+8+(r1*2); start of actual palette data
0801E7E4 2218     mov     r2,#0x18
0801E7E6 2380     mov     r3,#0x80
0801E7E8 04DB     lsl     r3,r3,#0x13
0801E7EA 431A     orr     r2,r3				@0x18 words copied from ROM to WRAM
0801E7EC 1C21     mov     r1,r4
0801E7EE 4B2E     ldr     r3,=#0x818C075
0801E7F0 F16DFD32 bl      #0x818C258		@CPUSet
0801E7F4 A801     add     r0,sp,#0x4
0801E7F6 2102     mov     r1,#0x2
0801E7F8 4A2C     ldr     r2,=#0x8014F11
0801E7FA F16DFD2B bl      #0x818C254		@Store 0x8EDC530 to r0+4
0801E7FE 88E8     ldrh    r0,[r5,#0x6]
0801E800 3003     add     r0,#0x3
0801E802 80E8     strh    r0,[r5,#0x6]
0801E804 4642     mov     r2,r8
0801E806 3274     add     r2,#0x74
0801E808 4640     mov     r0,r8
0801E80A 3064     add     r0,#0x64
0801E80C 7811     ldrb    r1,[r2]
0801E80E 1840     add     r0,r0,r1
0801E810 AB08     add     r3,sp,#0x20
0801E812 781B     ldrb    r3,[r3]
0801E814 7003     strb    r3,[r0]
0801E816 7811     ldrb    r1,[r2]
0801E818 1C48     add     r0,r1,1
0801E81A 7010     strb    r0,[r2]
0801E81C 0609     lsl     r1,r1,#0x18
0801E81E 0E09     lsr     r1,r1,#0x18
0801E820 9A06     ldr     r2,[sp,#0x18]
0801E822 6810     ldr     r0,[r2]
0801E824 4B22     ldr     r3,=#0x287C
0801E826 18C0     add     r0,r0,r3
0801E828 6800     ldr     r0,[r0]
0801E82A 3064     add     r0,#0x64
0801E82C 1840     add     r0,r0,r1
0801E82E 7801     ldrb    r1,[r0]
0801E830 1C08     mov     r0,r1
0801E832 3010     add     r0,#0x10
0801E834 0080     lsl     r0,r0,#0x2
0801E836 1838     add     r0,r7,r0
0801E838 4B1E     ldr     r3,=#0xB4E4
0801E83A 18C0     add     r0,r0,r3
0801E83C 2204     mov     r2,#0x4
0801E83E 7002     strb    r2,[r0]
0801E840 1C08     mov     r0,r1
0801E842 3011     add     r0,#0x11
0801E844 0080     lsl     r0,r0,#0x2
0801E846 1838     add     r0,r7,r0
0801E848 18C0     add     r0,r0,r3
0801E84A 7002     strb    r2,[r0]
0801E84C 3112     add     r1,#0x12
0801E84E 0089     lsl     r1,r1,#0x2
0801E850 1879     add     r1,r7,r1
0801E852 18C9     add     r1,r1,r3
0801E854 700A     strb    r2,[r1]
0801E856 4918     ldr     r1,=#0xB564
0801E858 1878     add     r0,r7,r1
0801E85A 6800     ldr     r0,[r0]
0801E85C 4A17     ldr     r2,=#0xB568
0801E85E 18B9     add     r1,r7,r2
0801E860 6809     ldr     r1,[r1]
0801E862 2280     mov     r2,#0x80
0801E864 0092     lsl     r2,r2,#0x2
0801E866 4B10     ldr     r3,=#0x818C075
0801E868 F16DFCF6 bl      #0x818C258
0801E86C 2001     mov     r0,#0x1
0801E86E 9B09     ldr     r3,[sp,#0x24]
0801E870 7018     strb    r0,[r3]
0801E872 2101     mov     r1,#0x1
0801E874 980A     ldr     r0,[sp,#0x28]
0801E876 7001     strb    r1,[r0]
0801E878 9A0B     ldr     r2,[sp,#0x2C]
0801E87A 7011     strb    r1,[r2]
0801E87C 4B10     ldr     r3,=#0xB4B8
0801E87E 18F8     add     r0,r7,r3
0801E880 4651     mov     r1,r10
0801E882 7001     strb    r1,[r0]
0801E884 466A     mov     r2,r13
0801E886 7C13     ldrb    r3,[r2,#0x10]
0801E888 9A0C     ldr     r2,[sp,#0x30]
0801E88A 7013     strb    r3,[r2]
0801E88C 2001     mov     r0,#0x1
0801E88E B014     add     sp,#0x50
0801E890 BC38     pop     {r3-r5}
0801E892 4698     mov     r8,r3
0801E894 46A1     mov     r9,r4
0801E896 46AA     mov     r10,r5
0801E898 BCF0     pop     {r4-r7}
0801E89A BC02     pop     {r1}
0801E89C 4708     bx      r1
0801E89E 0000     lsl     r0,r0,#0x0
0801E8A0 4DCD     ldr     r5,=#0x790404
0801E8A2 0801     lsr     r1,r0,#0x20
0801E8A4 4DA9     ldr     r5,=#0x18408809
0801E8A6 0801     lsr     r1,r0,#0x20
0801E8A8 C075     stmia   r0!,{r0,r2,r4-r6}
0801E8AA 0818     lsr     r0,r3,#0x20
0801E8AC 4F11     ldr     r7,=#0x1C291C20
0801E8AE 0801     lsr     r1,r0,#0x20
0801E8B0 287C     cmp     r0,#0x7C
