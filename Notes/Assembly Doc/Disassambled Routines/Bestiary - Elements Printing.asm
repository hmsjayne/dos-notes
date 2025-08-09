@This routine is used to print a monster's list of weaknesses or resistances,
@when viewed in the Bestiary.
@Elements are printed two to a row.

0804142C B5F0     push    {r4-r7,r14}
0804142E 4657     mov     r7,r10
08041430 464E     mov     r6,r9
08041432 4645     mov     r5,r8
08041434 B4E0     push    {r5-r7}
08041436 B0C2     add     sp,-#0x108
08041438 4680     mov     r8,r0				@WRAM region for text printing
0804143A 1C0F     mov     r7,r1				@Re-ordered Weakness/Resistance bits
0804143C 4691     mov     r9,r2				@Base X-Coord 
0804143E 469A     mov     r10,r3			@Base Y-Coord
08041440 A902     add     r1,sp,#0x8
08041442 2000     mov     r0,#0x0
08041444 7008     strb    r0,[r1]			@Set misc text printing flags to 00
08041446 2F00     cmp     r7,#0x0
08041448 D114     bne     #0x8041474
0804144A 4807     ldr     r0,=#0x464		@If there are no weaknesses/resistances, print "None"
0804144C 4440     add     r0,r8
0804144E 4907     ldr     r1,=#0x81DC918	@"None"
08041450 0412     lsl     r2,r2,#0x10
08041452 0C12     lsr     r2,r2,#0x10
08041454 041B     lsl     r3,r3,#0x10
08041456 0C1B     lsr     r3,r3,#0x10		@Use the base coords
08041458 2402     mov     r4,#0x2			@Text will be yellow
0804145A 9400     str     r4,[sp]
0804145C 9701     str     r7,[sp,#0x4]		@No flags
0804145E 4C04     ldr     r4,=#0x802BF81
08041460 F14AFEFC bl      #0x818C25C
08041464 E031     b       #0x80414CA		@Print the "None" and skip to the end
08041466 0000     
08041468 0464     .long   0x00000464
0804146A 0000     
0804146C C918     .long   0x081DC918
0804146E 081D     
08041470 BF81     .long   0x0802BF81
08041472 0802     
08041474 2600     mov     r6,#0x0			@If there are elements, initialize "number printed" counter
08041476 2500     mov     r5,#0x0			@Also initialize element counter
08041478 1C38     mov     r0,r7
0804147A 4128     asr     r0,r5				@Check element list against current element
0804147C 2101     mov     r1,#0x1
0804147E 4008     and     r0,r1
08041480 2800     cmp     r0,#0x0			@If not weak/resistant, loop again
08041482 D01D     beq     #0x80414C0
08041484 4915     ldr     r1,=#0x81DC9F8	@Otherwise, load pointer table for element names
08041486 00A8     lsl     r0,r5,#0x2
08041488 1840     add     r0,r0,r1			@Index to this element's entry
0804148A 6801     ldr     r1,[r0]
0804148C 1C30     mov     r0,r6				@To determine where to print, use the number printed counter
0804148E 2201     mov     r2,#0x1
08041490 4010     and     r0,r2
08041492 00C2     lsl     r2,r0,#0x3
08041494 1A12     sub     r2,r2,r0			@If it's odd, shift the printing to the right
08041496 00D2     lsl     r2,r2,#0x3
08041498 444A     add     r2,r9
0804149A 0412     lsl     r2,r2,#0x10
0804149C 0C12     lsr     r2,r2,#0x10
0804149E 0873     lsr     r3,r6,#0x1		@For every two elements printed, move printing down by 8px
080414A0 00DB     lsl     r3,r3,#0x3
080414A2 4453     add     r3,r10
080414A4 041B     lsl     r3,r3,#0x10
080414A6 0C1B     lsr     r3,r3,#0x10
080414A8 2002     mov     r0,#0x2			@Element text will be yellow
080414AA 9000     str     r0,[sp]
080414AC 2000     mov     r0,#0x0			@No flags
080414AE 9001     str     r0,[sp,#0x4]
080414B0 480B     ldr     r0,=#0x464
080414B2 4440     add     r0,r8				@Get the WRAM pointer for text printing
080414B4 4C0B     ldr     r4,=#0x802BF81
080414B6 F14AFED1 bl      #0x818C25C		@And print!
080414BA 1C70     add     r0,r6,1			@Increment number of elements printed thus far
080414BC 0600     lsl     r0,r0,#0x18
080414BE 0E06     lsr     r6,r0,#0x18
080414C0 1C68     add     r0,r5,1			@In any case increment the element counter
080414C2 0600     lsl     r0,r0,#0x18
080414C4 0E05     lsr     r5,r0,#0x18
080414C6 2D0F     cmp     r5,#0xF
080414C8 D9D6     bls     #0x8041478		@Only 16 elements supported (and only 14 used anyway)
080414CA B042     add     sp,#0x108
080414CC BC38     pop     {r3-r5}
080414CE 4698     mov     r8,r3
080414D0 46A1     mov     r9,r4
080414D2 46AA     mov     r10,r5
080414D4 BCF0     pop     {r4-r7}
080414D6 BC01     pop     {r0}
080414D8 4700     bx      r0
080414DA 0000     lsl     r0,r0,#0x0
080414DC C9F8     .long   0x081DC9F8
080414DE 081D     
080414E0 0464     .long   0x00000464
080414E2 0000     
080414E4 BF81     .long   0x0802BF81
080414E6 0802     
