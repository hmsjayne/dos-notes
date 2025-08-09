0802296C B5F0     push    {r4-r7,r14}
0802296E 4657     mov     r7,r10
08022970 464E     mov     r6,r9
08022972 4645     mov     r5,r8
08022974 B4E0     push    {r5-r7}
08022976 B085     add     sp,-#0x14
08022978 1C07     mov     r7,r0
0802297A 9103     str     r1,[sp,#0xC]
0802297C 0048     lsl     r0,r1,#0x1
0802297E 1840     add     r0,r0,r1
08022980 0100     lsl     r0,r0,#0x4
08022982 4681     mov     r9,r0
08022984 1C38     mov     r0,r7
08022986 30DC     add     r0,#0xDC
08022988 4448     add     r0,r9
0802298A 4682     mov     r10,r0
0802298C 6806     ldr     r6,[r0]                @Have we run this routine once already (nonzero segment count)?
0802298E 2E00     cmp     r6,#0x0                
08022990 D156     bne     #0x8022A40             
08022992 1C38     mov     r0,r7                  @If not, some setup
08022994 30D8     add     r0,#0xD8               
08022996 4448     add     r0,r9                  
08022998 6805     ldr     r5,[r0]                @Holding param +$20 from the script command
0802299A 1428     asr     r0,r5,#0x10
0802299C 4680     mov     r8,r0                  @Isolating X-param
0802299E 042D     lsl     r5,r5,#0x10
080229A0 142D     asr     r5,r5,#0x10            @Isolating Y-param
080229A2 2001     mov     r0,#0x1
080229A4 4651     mov     r1,r10
080229A6 6008     str     r0,[r1]                @Initialize segment count to 01
080229A8 1C3C     mov     r4,r7                  @Animation data pointer?
080229AA 34D4     add     r4,#0xD4
080229AC 444C     add     r4,r9
080229AE 7821     ldrb    r1,[r4]                @Loads some derived parameter...tile ID?
080229B0 1C38     mov     r0,r7
080229B2 4A3A     ldr     r2,=#0x802B535
080229B4 F169FC4E bl      #0x818C254             @Gets X-coord of moving tile under consideration
080229B8 1C39     mov     r1,r7
080229BA 31E0     add     r1,#0xE0
080229BC 4449     add     r1,r9
080229BE 0400     lsl     r0,r0,#0x10
080229C0 1400     asr     r0,r0,#0x10
080229C2 6008     str     r0,[r1]                @Stores it
080229C4 7821     ldrb    r1,[r4]
080229C6 1C38     mov     r0,r7
080229C8 4A35     ldr     r2,=#0x802B505
080229CA F169FC43 bl      #0x818C254             @Gets Y-coord
080229CE 1C39     mov     r1,r7
080229D0 31E4     add     r1,#0xE4
080229D2 4449     add     r1,r9
080229D4 0400     lsl     r0,r0,#0x10
080229D6 1400     asr     r0,r0,#0x10
080229D8 6008     str     r0,[r1]                @Store Y-coord
080229DA 1C38     mov     r0,r7
080229DC 30E8     add     r0,#0xE8
080229DE 4448     add     r0,r9
080229E0 6006     str     r6,[r0]                @Store 'have you been here before' number
080229E2 1C38     mov     r0,r7                  @Initializing segment distance to 0
080229E4 30EC     add     r0,#0xEC
080229E6 4448     add     r0,r9
080229E8 4C2E     ldr     r4,=#0x81D982C         @Load pointer to path data
080229EA 2200     mov     r2,#0x0
080229EC 5EA1     ldsh    r1,[r4,r2]             @Load starting X-coord
080229EE 6001     str     r1,[r0]                @Store to animMem
080229F0 6838     ldr     r0,[r7]
080229F2 4B2D     ldr     r3,=#0xB57D
080229F4 18FE     add     r6,r7,r3               @In BattleMem...
080229F6 7831     ldrb    r1,[r6]                @Load spell's target's actor ID
080229F8 2200     mov     r2,#0x0
080229FA 4B2C     ldr     r3,=#0x8070899         @Get target's Y-coord
080229FC F169FC2C bl      #0x818C258
08022A00 1C39     mov     r1,r7
08022A02 31F0     add     r1,#0xF0
08022A04 4449     add     r1,r9
08022A06 0400     lsl     r0,r0,#0x10
08022A08 1400     asr     r0,r0,#0x10
08022A0A 1940     add     r0,r0,r5               @Add to Y-param from script command
08022A0C 6008     str     r0,[r1]                @Store to AnimData; target Y is first destination
08022A0E 6838     ldr     r0,[r7]
08022A10 7831     ldrb    r1,[r6]
08022A12 2200     mov     r2,#0x0
08022A14 4B26     ldr     r3,=#0x8070701         @Get target's X-coord
08022A16 F169FC1F bl      #0x818C258
08022A1A 1C3A     mov     r2,r7
08022A1C 32F4     add     r2,#0xF4
08022A1E 444A     add     r2,r9
08022A20 0400     lsl     r0,r0,#0x10
08022A22 1400     asr     r0,r0,#0x10
08022A24 4440     add     r0,r8                  @Add to X-param from script command
08022A26 6010     str     r0,[r2]                @Store that too
08022A28 1C39     mov     r1,r7
08022A2A 31F8     add     r1,#0xF8
08022A2C 4449     add     r1,r9
08022A2E 250C     mov     r5,#0xC
08022A30 5F60     ldsh    r0,[r4,r5]             @From that path data,
08022A32 3810     sub     r0,#0x10               @Load destination Y displacement minus 10
08022A34 6008     str     r0,[r1]                @This affects where the object will end up.
08022A36 260A     mov     r6,#0xA                @Do the same for the X displacement
08022A38 5FA1     ldsh    r1,[r4,r6]
08022A3A 6810     ldr     r0,[r2]
08022A3C 1840     add     r0,r0,r1               @But for X, we add to the target's X coord
08022A3E 6010     str     r0,[r2]                @Then we store it back to the target's X-coord!
08022A40 4650     mov     r0,r10
08022A42 6804     ldr     r4,[r0]                @Loading +$DC, our run count
08022A44 1E66     sub     r6,r4,1                @Subtract one
08022A46 1C3B     mov     r3,r7
08022A48 33E8     add     r3,#0xE8               @Contains distance along segment
08022A4A 4649     mov     r1,r9
08022A4C 1859     add     r1,r3,r1
08022A4E 9104     str     r1,[sp,#0x10]          @Store to stack
08022A50 4A14     ldr     r2,=#0x81D982C         @reload path data
08022A52 00F0     lsl     r0,r6,#0x3
08022A54 1B80     sub     r0,r0,r6
08022A56 0040     lsl     r0,r0,#0x1             @Multiply index by 0xE
08022A58 1C11     mov     r1,r2
08022A5A 3108     add     r1,#0x8                @Add 8
08022A5C 1840     add     r0,r0,r1               @Add to path struct
08022A5E 2500     mov     r5,#0x0
08022A60 5F41     ldsh    r1,[r0,r5]             @Load (segment length?)
08022A62 9D04     ldr     r5,[sp,#0x10]
08022A64 6828     ldr     r0,[r5]                @Load segment distance
08022A66 469C     mov     r12,r3
08022A68 4690     mov     r8,r2
08022A6A 4288     cmp     r0,r1                  @Are the two different?
08022A6C D15E     bne     #0x8022B2C
08022A6E 1C60     add     r0,r4,1                @If not, this segment is over
08022A70 4656     mov     r6,r10                 @Increment the segment count!
08022A72 6030     str     r0,[r6]
08022A74 2803     cmp     r0,#0x3
08022A76 DD21     ble     #0x8022ABC             @Have we gone through all three paths?
08022A78 1C38     mov     r0,r7                  @If so, proceed to erase this object
08022A7A 30D4     add     r0,#0xD4
08022A7C 4448     add     r0,r9
08022A7E 7801     ldrb    r1,[r0]
08022A80 2000     mov     r0,#0x0
08022A82 9000     str     r0,[sp]
08022A84 1C38     mov     r0,r7
08022A86 2200     mov     r2,#0x0
08022A88 2300     mov     r3,#0x0
08022A8A 4C0A     ldr     r4,=#0x802AD91
08022A8C F169FBE6 bl      #0x818C25C
08022A90 1C38     mov     r0,r7
08022A92 9903     ldr     r1,[sp,#0xC]
08022A94 4A08     ldr     r2,=#0x801EC75
08022A96 F169FBDD bl      #0x818C254
08022A9A E08A     b       #0x8022BB2
08022A9C B535
08022A9E 0802
08022AA0 B505
08022AA2 0802
08022AA4 982C
08022AA6 081D
08022AA8 B57D
08022AAA 0000
08022AAC 0899
08022AAE 0807
08022AB0 0701
08022AB2 0807
08022AB4 AD91
08022AB6 0802
08022AB8 EC75
08022ABA 0801

08022ABC 1C26     mov     r6,r4                  @Move to next segment
08022ABE 00F2     lsl     r2,r6,#0x3
08022AC0 1B92     sub     r2,r2,r6
08022AC2 0052     lsl     r2,r2,#0x1
08022AC4 4640     mov     r0,r8
08022AC6 3006     add     r0,#0x6
08022AC8 1810     add     r0,r2,r0
08022ACA 2100     mov     r1,#0x0
08022ACC 5E40     ldsh    r0,[r0,r1]             @Next segment length
08022ACE 9B04     ldr     r3,[sp,#0x10]
08022AD0 6018     str     r0,[r3]
08022AD2 1C38     mov     r0,r7
08022AD4 30EC     add     r0,#0xEC
08022AD6 4448     add     r0,r9
08022AD8 4644     mov     r4,r8
08022ADA 1911     add     r1,r2,r4
08022ADC 2500     mov     r5,#0x0
08022ADE 5F49     ldsh    r1,[r1,r5]             @Next X-target
08022AE0 6001     str     r1,[r0]
08022AE2 1C39     mov     r1,r7
08022AE4 31F0     add     r1,#0xF0
08022AE6 4449     add     r1,r9
08022AE8 4640     mov     r0,r8
08022AEA 3002     add     r0,#0x2
08022AEC 1810     add     r0,r2,r0
08022AEE 2300     mov     r3,#0x0
08022AF0 5EC0     ldsh    r0,[r0,r3]             @Loading new Y-multiplier
08022AF2 6008     str     r0,[r1]
08022AF4 1C3C     mov     r4,r7
08022AF6 34F4     add     r4,#0xF4
08022AF8 444C     add     r4,r9
08022AFA 1C39     mov     r1,r7
08022AFC 31E0     add     r1,#0xE0
08022AFE 4449     add     r1,r9
08022B00 4640     mov     r0,r8
08022B02 300A     add     r0,#0xA                @Loading X-displacement
08022B04 1810     add     r0,r2,r0
08022B06 2500     mov     r5,#0x0
08022B08 5F43     ldsh    r3,[r0,r5]
08022B0A 6808     ldr     r0,[r1]
08022B0C 18C0     add     r0,r0,r3
08022B0E 6020     str     r0,[r4]
08022B10 1C3B     mov     r3,r7
08022B12 33F8     add     r3,#0xF8
08022B14 444B     add     r3,r9
08022B16 1C39     mov     r1,r7
08022B18 31E4     add     r1,#0xE4
08022B1A 4449     add     r1,r9
08022B1C 4640     mov     r0,r8
08022B1E 300C     add     r0,#0xC                @Loading Y-displacement
08022B20 1812     add     r2,r2,r0
08022B22 2000     mov     r0,#0x0
08022B24 5E12     ldsh    r2,[r2,r0]
08022B26 6808     ldr     r0,[r1]
08022B28 1880     add     r0,r0,r2
08022B2A 6018     str     r0,[r3]

08022B2C 9903     ldr     r1,[sp,#0xC]
08022B2E 004D     lsl     r5,r1,#0x1
08022B30 186D     add     r5,r5,r1
08022B32 012D     lsl     r5,r5,#0x4
08022B34 4663     mov     r3,r12
08022B36 195A     add     r2,r3,r5               @Recalcing animData struct
08022B38 00F0     lsl     r0,r6,#0x3
08022B3A 1B80     sub     r0,r0,r6
08022B3C 0040     lsl     r0,r0,#0x1
08022B3E 4641     mov     r1,r8
08022B40 3104     add     r1,#0x4
08022B42 1840     add     r0,r0,r1               @Load velocity (sort of) value for this segment
08022B44 2400     mov     r4,#0x0
08022B46 5F00     ldsh    r0,[r0,r4]
08022B48 6814     ldr     r4,[r2]
08022B4A 1824     add     r4,r4,r0               @Add to current distance
08022B4C 6014     str     r4,[r2]                @And store
08022B4E 1C29     mov     r1,r5
08022B50 31CC     add     r1,#0xCC
08022B52 1879     add     r1,r7,r1
08022B54 1C08     mov     r0,r1
08022B56 3014     add     r0,#0x14               @Offset of current x-coord
08022B58 3118     add     r1,#0x18               @Offset of current y-coord
08022B5A 1C3A     mov     r2,r7
08022B5C 32F4     add     r2,#0xF4               @Load x-displacement from target
08022B5E 1952     add     r2,r2,r5
08022B60 2600     mov     r6,#0x0
08022B62 5F92     ldsh    r2,[r2,r6]
08022B64 1C3B     mov     r3,r7
08022B66 33F8     add     r3,#0xF8
08022B68 195B     add     r3,r3,r5
08022B6A 2600     mov     r6,#0x0
08022B6C 5F9B     ldsh    r3,[r3,r6]             @Load y-displacement from target
08022B6E 0624     lsl     r4,r4,#0x18
08022B70 0E24     lsr     r4,r4,#0x18
08022B72 9400     str     r4,[sp]                @Store segment distance
08022B74 1C3C     mov     r4,r7
08022B76 34EC     add     r4,#0xEC
08022B78 1964     add     r4,r4,r5
08022B7A 8824     ldrh    r4,[r4]                @Load base x-coord
08022B7C 9401     str     r4,[sp,#0x4]
08022B7E 1C3C     mov     r4,r7
08022B80 34F0     add     r4,#0xF0
08022B82 1964     add     r4,r4,r5               @Load target Y-coord
08022B84 8824     ldrh    r4,[r4]
08022B86 9402     str     r4,[sp,#0x8]
08022B88 4C0E     ldr     r4,=#0x80696D1
08022B8A F169FB67 bl      #0x818C25C             @Based on all those params, update current coords
@Seems that X-multiplier is a constant in this first entry,
@While Y-multiplier is based on target Y-coord.
@Makes sense, since in Life the ball of light drops to the target's level but
@Moves back left

08022B8E 1C38     mov     r0,r7
08022B90 30D4     add     r0,#0xD4
08022B92 1940     add     r0,r0,r5
08022B94 7801     ldrb    r1,[r0]
08022B96 1C38     mov     r0,r7
08022B98 30E0     add     r0,#0xE0
08022B9A 1940     add     r0,r0,r5
08022B9C 2300     mov     r3,#0x0
08022B9E 5EC2     ldsh    r2,[r0,r3]
08022BA0 1C38     mov     r0,r7
08022BA2 30E4     add     r0,#0xE4
08022BA4 1940     add     r0,r0,r5
08022BA6 2400     mov     r4,#0x0
08022BA8 5F03     ldsh    r3,[r0,r4]
08022BAA 1C38     mov     r0,r7
08022BAC 4C06     ldr     r4,=#0x802B565         @Finally, store the object's coords to its object data struct
08022BAE F169FB55 bl      #0x818C25C
08022BB2 B005     add     sp,#0x14
08022BB4 BC38     pop     {r3-r5}
08022BB6 4698     mov     r8,r3
08022BB8 46A1     mov     r9,r4
08022BBA 46AA     mov     r10,r5
08022BBC BCF0     pop     {r4-r7}
08022BBE BC01     pop     {r0}
08022BC0 4700     bx      r0
