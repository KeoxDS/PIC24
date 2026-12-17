VERSION 6
BEGIN SCHEMATIC
    BEGIN ATTR DeviceFamilyName "spartan3"
        DELETE all:0
        EDITNAME all:0
        EDITTRAIT all:0
    END ATTR
    BEGIN NETLIST
        SIGNAL Clk
        SIGNAL NewPC(5:0)
        SIGNAL PC(5:0)
        SIGNAL PC(5:1)
        SIGNAL Data(23:0)
        SIGNAL Data(23:19)
        SIGNAL MemWr
        SIGNAL Mem2Reg
        SIGNAL RegWr
        SIGNAL RegDest
        SIGNAL Branch
        SIGNAL CE_N
        SIGNAL CE_OV
        SIGNAL CE_Z
        SIGNAL CE_C
        SIGNAL ALUOP(2:0)
        SIGNAL Data(10:7)
        SIGNAL Data(3:0)
        SIGNAL Data(18:15)
        SIGNAL Data(14:11)
        SIGNAL RegBase
        SIGNAL RdReg1(3:0)
        SIGNAL WrReg(3:0)
        SIGNAL RdData1(15:0)
        SIGNAL RdData2(15:0)
        SIGNAL Data(18:16)
        SIGNAL WrData(15:0)
        SIGNAL Data(9:0)
        SIGNAL Data(4:0)
        SIGNAL ALUResult(15:0)
        SIGNAL C
        SIGNAL Z
        SIGNAL OV
        SIGNAL N
        SIGNAL INW1(15:0)
        SIGNAL OUTW0(15:0)
        SIGNAL INW0(15:0)
        SIGNAL MemDataOut(15:0)
        SIGNAL Data(8:4)
        PORT Input Clk
        PORT Input INW1(15:0)
        PORT Output OUTW0(15:0)
        PORT Input INW0(15:0)
        BEGIN BLOCKDEF DataMem
            TIMESTAMP 2026 1 9 16 58 34
            RECTANGLE N 0 68 64 92 
            LINE N 64 80 0 80 
            RECTANGLE N 0 132 64 156 
            LINE N 64 144 0 144 
            RECTANGLE N 384 132 448 156 
            LINE N 384 144 448 144 
            LINE N 64 16 0 16 
            RECTANGLE N 64 -240 384 188 
            LINE N 64 -208 0 -208 
            RECTANGLE N 0 -156 64 -132 
            LINE N 64 -144 0 -144 
            RECTANGLE N 384 -156 448 -132 
            LINE N 384 -144 448 -144 
            RECTANGLE N 0 -92 64 -68 
            LINE N 64 -80 0 -80 
        END BLOCKDEF
        BEGIN BLOCKDEF File_Regs
            TIMESTAMP 2026 1 9 13 27 6
            LINE N 64 -416 0 -416 
            RECTANGLE N 0 -236 64 -212 
            LINE N 64 -224 0 -224 
            RECTANGLE N 0 -172 64 -148 
            LINE N 64 -160 0 -160 
            RECTANGLE N 416 -428 480 -404 
            LINE N 416 -416 480 -416 
            RECTANGLE N 0 -12 64 12 
            LINE N 64 0 0 0 
            RECTANGLE N 416 -364 480 -340 
            LINE N 416 -352 480 -352 
            RECTANGLE N 0 84 64 108 
            LINE N 64 96 0 96 
            RECTANGLE N 64 -448 416 132 
            LINE N 64 -352 0 -352 
        END BLOCKDEF
        BEGIN BLOCKDEF ProgramCounter
            TIMESTAMP 2026 1 9 10 17 9
            RECTANGLE N 64 -128 320 0 
            LINE N 64 -96 0 -96 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 320 -108 384 -84 
            LINE N 320 -96 384 -96 
        END BLOCKDEF
        BEGIN BLOCKDEF PCUpdate
            TIMESTAMP 2026 1 9 10 37 14
            RECTANGLE N 64 -512 384 0 
            LINE N 64 -480 0 -480 
            LINE N 64 -416 0 -416 
            LINE N 64 -352 0 -352 
            LINE N 64 -288 0 -288 
            LINE N 64 -224 0 -224 
            RECTANGLE N 0 -172 64 -148 
            LINE N 64 -160 0 -160 
            RECTANGLE N 0 -108 64 -84 
            LINE N 64 -96 0 -96 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 384 -492 448 -468 
            LINE N 384 -480 448 -480 
        END BLOCKDEF
        BEGIN BLOCKDEF ROM32x24
            TIMESTAMP 2026 1 9 19 18 49
            RECTANGLE N 64 -64 320 0 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 320 -44 384 -20 
            LINE N 320 -32 384 -32 
        END BLOCKDEF
        BEGIN BLOCKDEF ControlBlock
            TIMESTAMP 2026 1 9 13 14 50
            LINE N 352 32 416 32 
            RECTANGLE N 0 -620 64 -596 
            LINE N 64 -608 0 -608 
            LINE N 352 -608 416 -608 
            LINE N 352 -544 416 -544 
            LINE N 352 -480 416 -480 
            LINE N 352 -416 416 -416 
            LINE N 352 -352 416 -352 
            LINE N 352 -288 416 -288 
            LINE N 352 -224 416 -224 
            LINE N 352 -160 416 -160 
            LINE N 352 -96 416 -96 
            RECTANGLE N 352 -44 416 -20 
            LINE N 352 -32 416 -32 
            RECTANGLE N 64 -640 352 64 
        END BLOCKDEF
        BEGIN BLOCKDEF MUX2v4
            TIMESTAMP 2026 1 9 12 45 33
            RECTANGLE N 64 -192 320 0 
            LINE N 64 -160 0 -160 
            RECTANGLE N 0 -108 64 -84 
            LINE N 64 -96 0 -96 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 320 -172 384 -148 
            LINE N 320 -160 384 -160 
        END BLOCKDEF
        BEGIN BLOCKDEF ALU
            TIMESTAMP 2026 1 9 16 2 38
            RECTANGLE N 64 -704 384 0 
            LINE N 64 -672 0 -672 
            LINE N 64 -608 0 -608 
            LINE N 64 -544 0 -544 
            LINE N 64 -480 0 -480 
            LINE N 64 -416 0 -416 
            LINE N 64 -352 0 -352 
            RECTANGLE N 0 -300 64 -276 
            LINE N 64 -288 0 -288 
            RECTANGLE N 0 -236 64 -212 
            LINE N 64 -224 0 -224 
            RECTANGLE N 0 -172 64 -148 
            LINE N 64 -160 0 -160 
            RECTANGLE N 0 -108 64 -84 
            LINE N 64 -96 0 -96 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            LINE N 384 -672 448 -672 
            LINE N 384 -512 448 -512 
            LINE N 384 -352 448 -352 
            LINE N 384 -192 448 -192 
            RECTANGLE N 384 -44 448 -20 
            LINE N 384 -32 448 -32 
        END BLOCKDEF
        BEGIN BLOCKDEF MUX2v16
            TIMESTAMP 2026 1 9 16 35 34
            RECTANGLE N 64 -192 320 0 
            LINE N 64 -160 0 -160 
            RECTANGLE N 0 -108 64 -84 
            LINE N 64 -96 0 -96 
            RECTANGLE N 0 -44 64 -20 
            LINE N 64 -32 0 -32 
            RECTANGLE N 320 -172 384 -148 
            LINE N 320 -160 384 -160 
        END BLOCKDEF
        BEGIN BLOCK XLXI_3 ProgramCounter
            PIN CLK Clk
            PIN NewPC(5:0) NewPC(5:0)
            PIN PC(5:0) PC(5:0)
        END BLOCK
        BEGIN BLOCK XLXI_4 PCUpdate
            PIN Branch Branch
            PIN N N
            PIN C C
            PIN Z Z
            PIN OV OV
            PIN PC(5:0) PC(5:0)
            PIN Offset(4:0) Data(4:0)
            PIN BranchType(2:0) Data(18:16)
            PIN NewPC(5:0) NewPC(5:0)
        END BLOCK
        BEGIN BLOCK XLXI_5 ROM32x24
            PIN Addr(4:0) PC(5:1)
            PIN Data(23:0) Data(23:0)
        END BLOCK
        BEGIN BLOCK XLXI_2 File_Regs
            PIN Clk Clk
            PIN WrEn RegWr
            PIN RdReg1(3:0) RdReg1(3:0)
            PIN RdReg2(3:0) Data(3:0)
            PIN WrReg(3:0) WrReg(3:0)
            PIN WrData(15:0) WrData(15:0)
            PIN RdData1(15:0) RdData1(15:0)
            PIN RdData2(15:0) RdData2(15:0)
        END BLOCK
        BEGIN BLOCK XLXI_11 ControlBlock
            PIN OPCODE(4:0) Data(23:19)
            PIN MemWr MemWr
            PIN Mem2Reg Mem2Reg
            PIN RegWr RegWr
            PIN RegDest RegDest
            PIN Branch Branch
            PIN CE_N CE_N
            PIN CE_OV CE_OV
            PIN CE_Z CE_Z
            PIN CE_C CE_C
            PIN ALUOP(2:0) ALUOP(2:0)
            PIN RegBase RegBase
        END BLOCK
        BEGIN BLOCK XLXI_12 MUX2v4
            PIN Sel RegDest
            PIN I0(3:0) Data(3:0)
            PIN I1(3:0) Data(10:7)
            PIN Y(3:0) WrReg(3:0)
        END BLOCK
        BEGIN BLOCK XLXI_13 MUX2v4
            PIN Sel RegBase
            PIN I0(3:0) Data(14:11)
            PIN I1(3:0) Data(18:15)
            PIN Y(3:0) RdReg1(3:0)
        END BLOCK
        BEGIN BLOCK XLXI_14 ALU
            PIN CLK Clk
            PIN CE_N CE_N
            PIN CE_OV CE_OV
            PIN CE_Z CE_Z
            PIN CE_C CE_C
            PIN CarryIn C
            PIN RdData1(15:0) RdData1(15:0)
            PIN RdData2(15:0) RdData2(15:0)
            PIN lit5(4:0) Data(4:0)
            PIN lit10(9:0) Data(9:0)
            PIN ALUOP(2:0) ALUOP(2:0)
            PIN N N
            PIN OV OV
            PIN Z Z
            PIN C C
            PIN Rezultat(15:0) ALUResult(15:0)
        END BLOCK
        BEGIN BLOCK XLXI_22 MUX2v16
            PIN Sel Mem2Reg
            PIN I0(15:0) ALUResult(15:0)
            PIN I1(15:0) MemDataOut(15:0)
            PIN Y(15:0) WrData(15:0)
        END BLOCK
        BEGIN BLOCK XLXI_1 DataMem
            PIN Clk Clk
            PIN Wr MemWr
            PIN INW0(15:0) INW0(15:0)
            PIN INW1(15:0) INW1(15:0)
            PIN Addr(4:0) Data(8:4)
            PIN DataIn(15:0) RdData2(15:0)
            PIN OUTW0(15:0) OUTW0(15:0)
            PIN DataOut(15:0) MemDataOut(15:0)
        END BLOCK
    END NETLIST
    BEGIN SHEET 1 5440 3520
        BEGIN INSTANCE XLXI_3 1072 1584 R0
        END INSTANCE
        BEGIN INSTANCE XLXI_4 1504 1200 M0
        END INSTANCE
        BEGIN BRANCH Clk
            WIRE 960 1488 1072 1488
        END BRANCH
        BEGIN BRANCH NewPC(5:0)
            WIRE 688 720 1056 720
            WIRE 688 720 688 1024
            WIRE 688 1024 688 1552
            WIRE 688 1552 1072 1552
            BEGIN DISPLAY 688 1024 ATTR Name
                ALIGNMENT SOFT-TVCENTER
            END DISPLAY
        END BRANCH
        IOMARKER 960 1488 Clk R180 28
        BEGIN BRANCH PC(5:0)
            WIRE 1456 1488 1616 1488
            WIRE 1504 1040 1616 1040
            WIRE 1616 1040 1616 1296
            WIRE 1616 1296 1616 1472
            WIRE 1616 1472 1616 1488
            BEGIN DISPLAY 1616 1296 ATTR Name
                ALIGNMENT SOFT-TVCENTER
            END DISPLAY
        END BRANCH
        BUSTAP 1616 1472 1712 1472
        BEGIN INSTANCE XLXI_5 1824 1504 R0
        END INSTANCE
        BEGIN BRANCH PC(5:1)
            WIRE 1712 1472 1728 1472
            WIRE 1728 1472 1824 1472
            BEGIN DISPLAY 1728 1472 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Data(23:0)
            WIRE 2208 1472 2240 1472
            WIRE 2240 1472 2384 1472
            WIRE 2384 1472 2384 1488
            WIRE 2384 1488 2384 1552
            WIRE 2384 1552 2384 1792
            WIRE 2384 1792 2384 1984
            WIRE 2384 1984 2384 2128
            WIRE 2384 640 2384 944
            WIRE 2384 944 2384 1104
            WIRE 2384 1104 2384 1168
            WIRE 2384 1168 2384 1280
            WIRE 2384 1280 2384 1472
            BEGIN DISPLAY 2240 1472 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BUSTAP 2384 1984 2480 1984
        BEGIN INSTANCE XLXI_11 2640 2592 R0
        END INSTANCE
        BEGIN BRANCH Data(23:19)
            WIRE 2480 1984 2560 1984
            WIRE 2560 1984 2640 1984
            BEGIN DISPLAY 2560 1984 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH MemWr
            WIRE 3056 1984 3088 1984
            WIRE 3088 1984 3120 1984
            BEGIN DISPLAY 3088 1984 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Mem2Reg
            WIRE 3056 2048 3088 2048
            WIRE 3088 2048 3120 2048
            BEGIN DISPLAY 3088 2048 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegWr
            WIRE 3056 2112 3072 2112
            WIRE 3072 2112 3120 2112
            BEGIN DISPLAY 3072 2112 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegDest
            WIRE 3056 2176 3088 2176
            WIRE 3088 2176 3120 2176
            BEGIN DISPLAY 3088 2176 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Branch
            WIRE 3056 2240 3088 2240
            WIRE 3088 2240 3120 2240
            BEGIN DISPLAY 3088 2240 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_N
            WIRE 3056 2304 3072 2304
            WIRE 3072 2304 3120 2304
            BEGIN DISPLAY 3072 2304 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_OV
            WIRE 3056 2368 3072 2368
            WIRE 3072 2368 3120 2368
            BEGIN DISPLAY 3072 2368 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_Z
            WIRE 3056 2432 3072 2432
            WIRE 3072 2432 3120 2432
            BEGIN DISPLAY 3072 2432 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_C
            WIRE 3056 2496 3072 2496
            WIRE 3072 2496 3120 2496
            BEGIN DISPLAY 3072 2496 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH ALUOP(2:0)
            WIRE 3056 2560 3088 2560
            WIRE 3088 2560 3120 2560
            BEGIN DISPLAY 3088 2560 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN INSTANCE XLXI_12 2704 1584 R0
        END INSTANCE
        BEGIN INSTANCE XLXI_13 2704 1200 R0
        END INSTANCE
        BUSTAP 2384 1104 2480 1104
        BUSTAP 2384 1168 2480 1168
        BUSTAP 2384 1488 2480 1488
        BUSTAP 2384 1552 2480 1552
        BEGIN BRANCH Data(10:7)
            WIRE 2480 1552 2560 1552
            WIRE 2560 1552 2704 1552
            BEGIN DISPLAY 2560 1552 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Data(3:0)
            WIRE 2480 1488 2528 1488
            WIRE 2528 1488 2704 1488
            BEGIN DISPLAY 2528 1488 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Data(18:15)
            WIRE 2480 1168 2512 1168
            WIRE 2512 1168 2704 1168
            BEGIN DISPLAY 2512 1168 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Data(14:11)
            WIRE 2480 1104 2560 1104
            WIRE 2560 1104 2704 1104
            BEGIN DISPLAY 2560 1104 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegDest
            WIRE 2624 1424 2640 1424
            WIRE 2640 1424 2704 1424
            BEGIN DISPLAY 2640 1424 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegBase
            WIRE 2576 1040 2624 1040
            WIRE 2624 1040 2704 1040
            BEGIN DISPLAY 2624 1040 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegBase
            WIRE 3056 2624 3088 2624
            WIRE 3088 2624 3120 2624
            BEGIN DISPLAY 3088 2624 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Branch
            WIRE 1504 720 1568 720
            BEGIN DISPLAY 1568 720 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH N
            WIRE 1504 784 1552 784
            BEGIN DISPLAY 1552 784 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH C
            WIRE 1504 848 1552 848
            BEGIN DISPLAY 1552 848 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Z
            WIRE 1504 912 1552 912
            BEGIN DISPLAY 1552 912 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH OV
            WIRE 1504 976 1536 976
            BEGIN DISPLAY 1536 976 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Data(4:0)
            WIRE 1504 1104 1536 1104
            WIRE 1536 1104 1904 1104
            WIRE 1904 944 1904 1104
            WIRE 1904 944 1984 944
            WIRE 1984 944 2288 944
            BEGIN DISPLAY 1984 944 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Data(18:16)
            WIRE 1504 1168 1536 1168
            BEGIN DISPLAY 1536 1168 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Clk
            WIRE 3360 1040 3408 1040
            BEGIN DISPLAY 3360 1040 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Data(3:0)
            WIRE 2480 1280 2672 1280
            WIRE 2672 1280 3344 1280
            WIRE 3344 1280 3344 1296
            WIRE 3344 1296 3408 1296
            BEGIN DISPLAY 2672 1280 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BUSTAP 2384 1280 2480 1280
        BEGIN BRANCH WrReg(3:0)
            WIRE 3088 1424 3168 1424
            WIRE 3168 1424 3248 1424
            WIRE 3248 1424 3248 1456
            WIRE 3248 1456 3408 1456
            BEGIN DISPLAY 3168 1424 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RdReg1(3:0)
            WIRE 3088 1040 3200 1040
            WIRE 3200 1040 3248 1040
            WIRE 3248 1040 3248 1232
            WIRE 3248 1232 3408 1232
            BEGIN DISPLAY 3200 1040 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH RegWr
            WIRE 3360 1104 3408 1104
            BEGIN DISPLAY 3360 1104 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN INSTANCE XLXI_2 3408 1456 R0
        END INSTANCE
        BEGIN BRANCH RdData1(15:0)
            WIRE 3888 1040 4016 1040
            WIRE 4016 1040 4304 1040
            BEGIN DISPLAY 4016 1040 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH WrData(15:0)
            WIRE 3344 1552 3408 1552
            WIRE 3344 1552 3344 2432
            WIRE 3344 2432 5376 2432
            WIRE 5312 1280 5376 1280
            WIRE 5376 1280 5376 1600
            WIRE 5376 1600 5376 2432
            BEGIN DISPLAY 5376 1600 ATTR Name
                ALIGNMENT SOFT-TVCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Data(9:0)
            WIRE 4080 1216 4096 1216
            WIRE 4096 1216 4096 1232
            WIRE 4096 1232 4304 1232
            BEGIN DISPLAY 4096 1216 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Data(4:0)
            WIRE 4096 1152 4112 1152
            WIRE 4112 1152 4112 1168
            WIRE 4112 1168 4304 1168
            BEGIN DISPLAY 4112 1152 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BEGIN INSTANCE XLXI_14 4304 1328 R0
        END INSTANCE
        BEGIN BRANCH ALUResult(15:0)
            WIRE 4752 1296 4832 1296
            WIRE 4832 1296 4832 1312
            WIRE 4832 1312 4832 1344
            WIRE 4832 1344 4928 1344
            BEGIN DISPLAY 4832 1312 ATTR Name
                ALIGNMENT SOFT-TVCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH C
            WIRE 4752 1136 4832 1136
            BEGIN DISPLAY 4832 1136 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Z
            WIRE 4752 976 4832 976
            BEGIN DISPLAY 4832 976 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH OV
            WIRE 4752 816 4832 816
            BEGIN DISPLAY 4832 816 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH N
            WIRE 4752 656 4848 656
            BEGIN DISPLAY 4848 656 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH ALUOP(2:0)
            WIRE 4208 1296 4304 1296
            BEGIN DISPLAY 4208 1296 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH C
            WIRE 4224 976 4304 976
            BEGIN DISPLAY 4224 976 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_C
            WIRE 4208 912 4304 912
            BEGIN DISPLAY 4208 912 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_Z
            WIRE 4224 848 4304 848
            BEGIN DISPLAY 4224 848 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_OV
            WIRE 4224 784 4304 784
            BEGIN DISPLAY 4224 784 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH CE_N
            WIRE 4224 720 4304 720
            BEGIN DISPLAY 4224 720 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH Clk
            WIRE 4224 640 4224 656
            WIRE 4224 656 4304 656
            BEGIN DISPLAY 4224 640 ATTR Name
                ALIGNMENT SOFT-VLEFT
            END DISPLAY
        END BRANCH
        BEGIN INSTANCE XLXI_22 4928 1440 R0
        END INSTANCE
        BEGIN INSTANCE XLXI_1 3984 2048 R0
        END INSTANCE
        BEGIN BRANCH INW1(15:0)
            WIRE 3904 1968 3984 1968
        END BRANCH
        BEGIN BRANCH OUTW0(15:0)
            WIRE 4432 1904 4512 1904
        END BRANCH
        BEGIN BRANCH INW0(15:0)
            WIRE 3904 1904 3984 1904
        END BRANCH
        BEGIN BRANCH Clk
            WIRE 3904 1840 3984 1840
            BEGIN DISPLAY 3904 1840 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        BEGIN BRANCH MemDataOut(15:0)
            WIRE 4432 2192 4736 2192
            WIRE 4736 1408 4928 1408
            WIRE 4736 1408 4736 2064
            WIRE 4736 2064 4736 2192
            BEGIN DISPLAY 4736 2064 ATTR Name
                ALIGNMENT SOFT-TVCENTER
            END DISPLAY
        END BRANCH
        BEGIN BRANCH MemWr
            WIRE 3904 2064 3984 2064
            BEGIN DISPLAY 3904 2064 ATTR Name
                ALIGNMENT SOFT-RIGHT
            END DISPLAY
        END BRANCH
        IOMARKER 3904 1904 INW0(15:0) R180 28
        IOMARKER 3904 1968 INW1(15:0) R180 28
        IOMARKER 4512 1904 OUTW0(15:0) R0 28
        BEGIN BRANCH RdData2(15:0)
            WIRE 3616 1728 3920 1728
            WIRE 3920 1728 3936 1728
            WIRE 3616 1728 3616 2192
            WIRE 3616 2192 3632 2192
            WIRE 3632 2192 3920 2192
            WIRE 3920 2192 3936 2192
            WIRE 3936 2192 3984 2192
            WIRE 3888 1104 3936 1104
            WIRE 3936 1104 3968 1104
            WIRE 3968 1104 4304 1104
            WIRE 3936 1104 3936 1728
            BEGIN DISPLAY 3968 1104 ATTR Name
                ALIGNMENT SOFT-BCENTER
            END DISPLAY
        END BRANCH
        BUSTAP 2384 1792 2480 1792
        BEGIN BRANCH Data(8:4)
            WIRE 2480 1792 3184 1792
            WIRE 3184 1792 3184 1872
            WIRE 3184 1872 3184 2128
            WIRE 3184 2128 3904 2128
            WIRE 3904 2128 3984 2128
            BEGIN DISPLAY 3184 1872 ATTR Name
                ALIGNMENT SOFT-TVCENTER
            END DISPLAY
        END BRANCH
        BUSTAP 2384 944 2288 944
        BEGIN BRANCH Mem2Reg
            WIRE 4912 1232 4928 1232
            WIRE 4912 1232 4912 1280
            WIRE 4912 1280 4928 1280
            BEGIN DISPLAY 4928 1232 ATTR Name
                ALIGNMENT SOFT-LEFT
            END DISPLAY
        END BRANCH
    END SHEET
END SCHEMATIC
