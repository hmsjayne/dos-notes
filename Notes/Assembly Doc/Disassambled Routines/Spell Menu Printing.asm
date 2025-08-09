@This routine is used to populate the field spell menu with all of the text/numbers that appear in it.
@It is called both in "Use" and "Discard" modes.
@In Discard, all spells are printed in white; in Use, only spells usable by the caster in the field are in white.
@If the caster is unable to cast spells, all spells will be printed in gray.
@r0 = BattleMem base offset
@r1 = Mode; 0 = (print all spells in gray); 1 = Discard; 2 = Use

08039588 B5F0     push    {r4-r7,r14}
0803958A 4657     mov     r7,r10
0803958C 464E     mov     r6,r9
0803958E 4645     mov     r5,r8
08039590 B4E0     push    {r5-r7}
08039592 B088     add     sp,-#0x20
08039594 1C07     mov     r7,r0
08039596 9104     str     r1,[sp,#0x10]			@Store the mode
08039598 490B     ldr     r1,=#0x81DA857		@This contains the X-offsets to print spell names in each row from
0803959A A803     add     r0,sp,#0xC
0803959C 2203     mov     r2,#0x3				@Will copy three bytes from it
0803959E 4B0B     ldr     r3,=#0x8191B69
080395A0 F152FE5A bl      #0x818C258			@So, copy these three bytes to [sp+0xC]
080395A4 490A     ldr     r1,=#0x5708			@BattleMem+$5708 holds selected unit's ID in the field
080395A6 1878     add     r0,r7,r1
080395A8 6801     ldr     r1,[r0]				@Let's load that ID
080395AA 4A0A     ldr     r2,=#0x5714			@+$5714 is a pointer to the start of PC data structs
080395AC 18B8     add     r0,r7,r2
080395AE 6802     ldr     r2,[r0]
080395B0 00C8     lsl     r0,r1,#0x3
080395B2 1840     add     r0,r0,r1
080395B4 00C0     lsl     r0,r0,#0x3
080395B6 1881     add     r1,r0,r2				@Now we have the offset of this PC's data struct
080395B8 7B48     ldrb    r0,[r1,#0xD]			@Let's load thier class ID
080395BA 2809     cmp     r0,#0x9				@This section of the code limits the apparent magic level of classes
080395BC D874     bhi     #0x80396A8			@White Wizard and Black Wizard (0xA and 0xB) have no limit
080395BE 0080     lsl     r0,r0,#0x2
080395C0 4905     ldr     r1,=#0x80395DC		@Otherwise, proceed to the Magic Level-limiters
080395C2 1840     add     r0,r0,r1
080395C4 6800     ldr     r0,[r0]
080395C6 4687     mov     r15,r0
080395C8 A857
080395CA 081D
080395CC 1B69
080395CE 0819
080395D0 5708
080395D2 0000
080395D4 5714
080395D6 0000
080395D8 95DC
080395DA 0803
080395DC 9604
080395DE 0803
080395E0 9604
080395E2 0803
080395E4 9604
080395E6 0803
080395E8 9658
080395EA 0803
080395EC 9680
080395EE 0803
080395F0 9680
080395F2 0803
080395F4 960A
080395F6 0803
080395F8 9630
080395FA 0803
080395FC 9604
080395FE 0803
08039600 9680
08039602 0803
08039604 2300     mov     r3,#0x0			@Monk, Master, Thief, Warrior - no magic allowed
08039606 9305     str     r3,[sp,#0x14]
08039608 E050     b       #0x80396AC
0803960A 4C07     ldr     r4,=#0x5708		@Knight - only up to level 3 permitted
0803960C 1938     add     r0,r7,r4
0803960E 6801     ldr     r1,[r0]
08039610 4A06     ldr     r2,=#0x5714
08039612 18B8     add     r0,r7,r2
08039614 6802     ldr     r2,[r0]
08039616 00C8     lsl     r0,r1,#0x3
08039618 1840     add     r0,r0,r1
0803961A 00C0     lsl     r0,r0,#0x3
0803961C 1880     add     r0,r0,r2
0803961E 7F00     ldrb    r0,[r0,#0x1C]		@Loading this PC's Magic Level byte
08039620 2803     cmp     r0,#0x3
08039622 D93B     bls     #0x803969C
08039624 2003     mov     r0,#0x3
08039626 E039     b       #0x803969C
08039628 5708
0803962A 0000
0803962C 5714
0803962E 0000
08039630 4B07     ldr     r3,=#0x5708		@Ninja - only up to Level 4
08039632 18F8     add     r0,r7,r3
08039634 6801     ldr     r1,[r0]
08039636 4C07     ldr     r4,=#0x5714
08039638 1938     add     r0,r7,r4
0803963A 6802     ldr     r2,[r0]
0803963C 00C8     lsl     r0,r1,#0x3
0803963E 1840     add     r0,r0,r1
08039640 00C0     lsl     r0,r0,#0x3
08039642 1880     add     r0,r0,r2
08039644 7F00     ldrb    r0,[r0,#0x1C]
08039646 2804     cmp     r0,#0x4
08039648 D928     bls     #0x803969C
0803964A 2004     mov     r0,#0x4
0803964C E026     b       #0x803969C
0803964E 0000
08039650 5708
08039652 0000
08039654 5714
08039656 0000
08039658 4907     ldr     r1,=#0x5708		@Black Mage, White Mage - only up to Level 6
0803965A 1878     add     r0,r7,r1
0803965C 6801     ldr     r1,[r0]
0803965E 4A07     ldr     r2,=#0x5714
08039660 18B8     add     r0,r7,r2
08039662 6802     ldr     r2,[r0]
08039664 00C8     lsl     r0,r1,#0x3
08039666 1840     add     r0,r0,r1
08039668 00C0     lsl     r0,r0,#0x3
0803966A 1880     add     r0,r0,r2
0803966C 7F00     ldrb    r0,[r0,#0x1C]
0803966E 2806     cmp     r0,#0x6
08039670 D914     bls     #0x803969C
08039672 2006     mov     r0,#0x6
08039674 E012     b       #0x803969C
08039676 0000
08039678 5708
0803967A 0000
0803967C 5714
0803967E 0000
08039680 4B07     ldr     r3,=#0x5708		@Red Wizard - only up to Level 7
08039682 18F8     add     r0,r7,r3
08039684 6801     ldr     r1,[r0]
08039686 4C07     ldr     r4,=#0x5714
08039688 1938     add     r0,r7,r4
0803968A 6802     ldr     r2,[r0]
0803968C 00C8     lsl     r0,r1,#0x3
0803968E 1840     add     r0,r0,r1
08039690 00C0     lsl     r0,r0,#0x3
08039692 1880     add     r0,r0,r2
08039694 7F00     ldrb    r0,[r0,#0x1C]
08039696 2807     cmp     r0,#0x7
08039698 D900     bls     #0x803969C
0803969A 2007     mov     r0,#0x7
0803969C 9005     str     r0,[sp,#0x14]
0803969E E005     b       #0x80396AC
080396A0 5708
080396A2 0000
080396A4 5714
080396A6 0000
080396A8 7F09     ldrb    r1,[r1,#0x1C]		@Black Wizard, White Wizard - no limit
080396AA 9105     str     r1,[sp,#0x14]
080396AC 2000     mov     r0,#0x0			@All classes rejoin here, to start the spell list printing loop
080396AE 4681     mov     r9,r0				@Start at Level 1
080396B0 4911     ldr     r1,=#0x56F0
080396B2 19C9     add     r1,r1,r7
080396B4 468A     mov     r10,r1			@This contains a pointer to WRAM, used in printing text
080396B6 9A05     ldr     r2,[sp,#0x14]		@Load the maximum Magic Level; this is the head of the loop
080396B8 454A     cmp     r2,r9				@If less than the current Magic Level, we'll print the "Lv.X" text in gray
080396BA D825     bhi     #0x8039708
080396BC 4653     mov     r3,r10
080396BE 6818     ldr     r0,[r3]			@Preparing to print - get WRAM pointer
080396C0 464C     mov     r4,r9
080396C2 00E4     lsl     r4,r4,#0x3
080396C4 46A0     mov     r8,r4
080396C6 4646     mov     r6,r8
080396C8 3646     add     r6,#0x46			@Constructing the Y-coordinate to print at
080396CA 2101     mov     r1,#0x1			@Text will be gray
080396CC 9100     str     r1,[sp]
080396CE 490B     ldr     r1,=#0x81DA4DC	@Contains codes for "Lv."
080396D0 2208     mov     r2,#0x8			@Print at X = 8
080396D2 1C33     mov     r3,r6
080396D4 4C0A     ldr     r4,=#0x802CABD	@Print text (special)
080396D6 F152FDC1 bl      #0x818C25C
080396DA 4652     mov     r2,r10
080396DC 6810     ldr     r0,[r2]
080396DE 464D     mov     r5,r9
080396E0 3501     add     r5,#0x1
080396E2 2301     mov     r3,#0x1			@Also print the number in gray
080396E4 9300     str     r3,[sp]
080396E6 9301     str     r3,[sp,#0x4]		@Print left-aligned
080396E8 9302     str     r3,[sp,#0x8]		@Don't print leading zeros
080396EA 1C29     mov     r1,r5				@Print current spell level
080396EC 2218     mov     r2,#0x18			@Print starting from X=0x18
080396EE 1C33     mov     r3,r6				@Use same Y-coord we calculated already
080396F0 4C04     ldr     r4,=#0x802C441
080396F2 F152FDB3 bl      #0x818C25C
080396F6 E025     b       #0x8039744
080396F8 56F0     
080396FA 0000     
080396FC A4DC     
080396FE 081D     
08039700 CABD     
08039702 0802     
08039704 C441     
08039706 0802     
08039708 4654     mov     r4,r10			@Go here if we're printing in white; details are otherwise identical
0803970A 6820     ldr     r0,[r4]
0803970C 4649     mov     r1,r9
0803970E 00C9     lsl     r1,r1,#0x3
08039710 4688     mov     r8,r1
08039712 4646     mov     r6,r8
08039714 3646     add     r6,#0x46			@Constructing Y-coord to print at
08039716 2200     mov     r2,#0x0
08039718 9200     str     r2,[sp]
0803971A 4916     ldr     r1,=#0x81DA4DC
0803971C 2204     mov     r2,#0x8
0803971E 1C33     mov     r3,r6
08039720 4C15     ldr     r4,=#0x802CABD
08039722 F152FD9B bl      #0x818C25C
08039726 4653     mov     r3,r10
08039728 6818     ldr     r0,[r3]
0803972A 464D     mov     r5,r9
0803972C 3501     add     r5,#0x1
0803972E 2400     mov     r4,#0x0
08039730 9400     str     r4,[sp]
08039732 2101     mov     r1,#0x1
08039734 9101     str     r1,[sp,#0x4]
08039736 9102     str     r1,[sp,#0x8]
08039738 1C29     mov     r1,r5
0803973A 220C     mov     r2,#0x18
0803973C 1C33     mov     r3,r6
0803973E 4C0F     ldr     r4,=#0x802C441
08039740 F152FD8C bl      #0x818C25C
08039744 4640     mov     r0,r8				@Whether you printed white or gray, join up here; r1 = primary loop*8
08039746 9507     str     r5,[sp,#0x1C]
08039748 2600     mov     r6,#0x0			@Start up smaller loop for printing up to three spells in each row
0803974A 464A     mov     r2,r9
0803974C 0052     lsl     r2,r2,#0x1
0803974E 4690     mov     r8,r2				@r8 = (primary loop counter)*2
08039750 3046     add     r0,#0x46			@r0 = primary*8 + 0x46
08039752 0400     lsl     r0,r0,#0x10
08039754 9006     str     r0,[sp,#0x18]		@store the Y-coord to use for printing to the stack
08039756 4B0A     ldr     r3,=#0x5708
08039758 18FD     add     r5,r7,r3			@Offset of unit ID...
0803975A 9C04     ldr     r4,[sp,#0x10]		@Now we check the mode
0803975C 2C00     cmp     r4,#0x0			@If mode = 0, all spells are printed in gray
0803975E D011     beq     #0x8039784
08039760 2C01     cmp     r4,#0x1			@If mode = 1, all spells are printed in white
08039762 D031     beq     #0x80397C8
08039764 21AE     mov     r1,#0xAE			@Otherwise, spells are printed according to whether they can be cast
08039766 01C9     lsl     r1,r1,#0x7		@r1 = 0x5700
08039768 1878     add     r0,r7,r1
0803976A 6800     ldr     r0,[r0]			@Load...some sort of selection indicator. Sub-menu ID?
0803976C 2802     cmp     r0,#0x2			@0x0 if choosing between Use and Discard; 0x1 if in spell list; 0x2 if ?
0803976E D153     bne     #0x8039818		@If
08039770 E08E     b       #0x8039890		@Here, all spells are printed in white
08039772 0000
08039774 A4DC
08039776 081D
08039778 CABD
0803977A 0802
0803977C C441
0803977E 0802
08039780 5708
08039782 0000
08039784 4652     mov     r2,r10			@Here we are in mode 0
08039786 6810     ldr     r0,[r2]
08039788 682A     ldr     r2,[r5]
0803978A 4B0D     ldr     r3,=#0x5714
0803978C 18F9     add     r1,r7,r3
0803978E 680B     ldr     r3,[r1]
08039790 00D1     lsl     r1,r2,#0x3
08039792 1889     add     r1,r1,r2
08039794 00C9     lsl     r1,r1,#0x3
08039796 18C9     add     r1,r1,r3
08039798 4642     mov     r2,r8
0803979A 444A     add     r2,r9
0803979C 18B2     add     r2,r6,r2
0803979E 312D     add     r1,#0x2D
080397A0 1889     add     r1,r1,r2
080397A2 7809     ldrb    r1,[r1]
080397A4 00C9     lsl     r1,r1,#0x3
080397A6 4C07     ldr     r4,=#0x81A1650
080397A8 1909     add     r1,r1,r4
080397AA 6809     ldr     r1,[r1]
080397AC 466A     mov     r2,r13
080397AE 1992     add     r2,r2,r6
080397B0 320C     add     r2,#0xC
080397B2 7812     ldrb    r2,[r2]
080397B4 2301     mov     r3,#0x1
080397B6 9300     str     r3,[sp]
080397B8 9C04     ldr     r4,[sp,#0x10]
080397BA 9401     str     r4,[sp,#0x4]
080397BC E01F     b       #0x80397FE
080397BE 0000
080397C0 5714
080397C2 0000
080397C4 1650
080397C6 081A
080397C8 4651     mov     r1,r10			@Mode 0
080397CA 6808     ldr     r0,[r1]
080397CC 682A     ldr     r2,[r5]
080397CE 4B0F     ldr     r3,=#0x5714
080397D0 18F9     add     r1,r7,r3
080397D2 680B     ldr     r3,[r1]
080397D4 00D1     lsl     r1,r2,#0x3
080397D6 1889     add     r1,r1,r2
080397D8 00C9     lsl     r1,r1,#0x3
080397DA 18C9     add     r1,r1,r3
080397DC 4642     mov     r2,r8
080397DE 444A     add     r2,r9
080397E0 18B2     add     r2,r6,r2
080397E2 312D     add     r1,#0x2D
080397E4 1889     add     r1,r1,r2
080397E6 7809     ldrb    r1,[r1]			@Find ID of spell currently processed
080397E8 00C9     lsl     r1,r1,#0x3
080397EA 4C09     ldr     r4,=#0x81A1650	@Load its name text pointer
080397EC 1909     add     r1,r1,r4
080397EE 6809     ldr     r1,[r1]
080397F0 466A     mov     r2,r13
080397F2 1992     add     r2,r2,r6
080397F4 320C     add     r2,#0xC			@Load X-Coord from stack table
080397F6 7812     ldrb    r2,[r2]
080397F8 2300     mov     r3,#0x0			@Print text in white
080397FA 9300     str     r3,[sp]
080397FC 9301     str     r3,[sp,#0x4]
080397FE 9C06     ldr     r4,[sp,#0x18]
08039800 0C23     lsr     r3,r4,#0x10
08039802 4C04     ldr     r4,=#0x802BF81
08039804 F152FD2A bl      #0x818C25C
08039808 E063     b       #0x80398D2
0803980A 0000
0803980C 5714
0803980E 0000
08039810 1650
08039812 081A
08039814 BF81
08039816 0802
08039818 6829     ldr     r1,[r5]			@Here's mode 2
0803981A 4A19     ldr     r2,=#0x5714
0803981C 18B8     add     r0,r7,r2
0803981E 6802     ldr     r2,[r0]			@Loading PC data structs offset
08039820 00C8     lsl     r0,r1,#0x3
08039822 1840     add     r0,r0,r1
08039824 00C0     lsl     r0,r0,#0x3
08039826 1883     add     r3,r0,r2			@And going to our PC's struct
08039828 4641     mov     r1,r8
0803982A 4449     add     r1,r9
0803982C 1871     add     r1,r6,r1
0803982E 1C18     mov     r0,r3
08039830 302D     add     r0,#0x2D
08039832 1840     add     r0,r0,r1
08039834 7804     ldrb    r4,[r0]			@Here we get the spell ID of the currently processed spell
08039836 0120     lsl     r0,r4,#0x4
08039838 4912     ldr     r1,=#0x81A1980
0803983A 1842     add     r2,r0,r1
0803983C 7811     ldrb    r1,[r2]			@Checking for usability
0803983E 2001     mov     r0,#0x1
08039840 4388     bic     r0,r1
08039842 2800     cmp     r0,#0x0			@Specifically, checking if this is a field-usable spell
08039844 D119     bne     #0x803987A		@If not, will print gray
08039846 8B18     ldrh    r0,[r3,#0x18]		@If usable, check if the caster has enough MP....
08039848 7A92     ldrb    r2,[r2,#0xA]
0803984A 4290     cmp     r0,r2
0803984C D315     bcc     #0x803987A
0803984E 7F18     ldrb    r0,[r3,#0x1C]		@...And if they have sufficient Magic Level to cast the spell
08039850 4548     cmp     r0,r9
08039852 D912     bls     #0x803987A
08039854 1C20     mov     r0,r4
08039856 2816     cmp     r0,#0x16			@Hardcoded checks for Exit and Teleport
08039858 D001     beq     #0x803985E
0803985A 2833     cmp     r0,#0x33
0803985C D118     bne     #0x8039890		@These can only be used indoors
0803985E 4A0A     ldr     r2,=#0x619
08039860 18B8     add     r0,r7,r2
08039862 7801     ldrb    r1,[r0]
08039864 2001     mov     r0,#0x1
08039866 4008     and     r0,r1
08039868 2800     cmp     r0,#0x0
0803986A D106     bne     #0x803987A		@If bit 0x1 is set in BattleMem+$619, can't cast Exit/Teleport
0803986C 4807     ldr     r0,=#0x807F15D
0803986E F152FCED bl      #0x818C24C
08039872 6800     ldr     r0,[r0]			@Otherwise, check map ID; if in the overworld you can't warp either
08039874 2400     mov     r4,#0x0
08039876 2800     cmp     r0,#0x0
08039878 D10B     bne     #0x8039892
0803987A 2401     mov     r4,#0x1
0803987C E009     b       #0x8039892
0803987E
08039880
08039882
08039884
08039886
08039888
0803988A
0803988C
0803988E
08039890 2400     mov     r4,#0x0			@Set text color to white
08039892 4653     mov     r3,r10
08039894 6818     ldr     r0,[r3]			@Get the WRAM pointer for printing
08039896 682A     ldr     r2,[r5]
08039898 4B18     ldr     r3,=#0x5714
0803989A 18F9     add     r1,r7,r3
0803989C 680B     ldr     r3,[r1]
0803989E 00D1     lsl     r1,r2,#0x3
080398A0 1889     add     r1,r1,r2
080398A2 00C9     lsl     r1,r1,#0x3
080398A4 18C9     add     r1,r1,r3			@Locate selected PC's data struct
080398A6 4642     mov     r2,r8
080398A8 444A     add     r2,r9
080398AA 18B2     add     r2,r6,r2
080398AC 312D     add     r1,#0x2D
080398AE 1889     add     r1,r1,r2
080398B0 7809     ldrb    r1,[r1]			@Find ID of currently processed spell, using PC's spell list
080398B2 00C9     lsl     r1,r1,#0x3
080398B4 4A12     ldr     r2,=#0x81A1650
080398B6 1889     add     r1,r1,r2
080398B8 6809     ldr     r1,[r1]			@Load name text pointer
080398BA 466A     mov     r2,r13
080398BC 1992     add     r2,r2,r6
080398BE 320C     add     r2,#0xC
080398C0 7812     ldrb    r2,[r2]			@Use inner/secondary loop counter to load X-Coord to use
080398C2 9400     str     r4,[sp]
080398C4 2300     mov     r3,#0x0
080398C6 9301     str     r3,[sp,#0x4]
080398C8 9C06     ldr     r4,[sp,#0x18]		@Retrieve previously calculated Y-Coord
080398CA 0C23     lsr     r3,r4,#0x10
080398CC 4C0D     ldr     r4,=#0x802BF81	@and print!
080398CE F152FCC5 bl      #0x818C25C
080398D2 1C70     add     r0,r6,1			@Increment inner loop counter
080398D4 0600     lsl     r0,r0,#0x18
080398D6 0E06     lsr     r6,r0,#0x18
080398D8 2E02     cmp     r6,#0x2
080398DA D800     bhi     #0x80398DE		@Once we've finished with one row, move to the next
080398DC E73D     b       #0x803975A
080398DE 9907     ldr     r1,[sp,#0x1C]		@Increment the outer loop count (sp+0x1C = r9+1)
080398E0 0608     lsl     r0,r1,#0x18
080398E2 0E00     lsr     r0,r0,#0x18
080398E4 4681     mov     r9,r0
080398E6 2807     cmp     r0,#0x7
080398E8 D800     bhi     #0x80398EC		@Once we've finished with all eight rows, we're done!
080398EA E6E4     b       #0x80396B6
080398EC B008     add     sp,#0x20
080398EE BC38     pop     {r3-r5}
080398F0 4698     mov     r8,r3
080398F2 46A1     mov     r9,r4
080398F4 46AA     mov     r10,r5
080398F6 BCF0     pop     {r4-r7}
080398F8 BC01     pop     {r0}
080398FA 4700     bx      r0
080398FC 5714
080398FE 0000
08039900 1650
08039902 081A
08039904 BF81
08039906 0802
