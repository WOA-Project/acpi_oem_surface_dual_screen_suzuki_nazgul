

Device (GPU0)
{
    Name (_HID, "QCOM007C")
    Alias(\_SB.PSUB, _SUB)
    Name (_CID, "ACPI\QCOM007C")
    Name (_UID, 0)
    Name (_CLS, 0x0003000000000000)
    Name (_HRV, 0x07C)

    Device (MON0)
    {
        Method(_ADR)
        {

            Return(0)
        }
    }

    Name (_DEP, Package()
    {
        \_SB_.MMU0,
        \_SB_.MMU1,
        \_SB_.PEP0,
        \_SB_.PMIC,
        \_SB_.PILC,
        \_SB_.RPEN,
        \_SB_.TREE,
        \_SB_.SCM0,
    })

    Method (_CRS, 0x0, NotSerialized)
    {
        Name (RBUF, ResourceTemplate ()
        {

            Memory32Fixed(ReadWrite, 0x0C900000, 0x000BA008)

            Interrupt(ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) {115}

            Memory32Fixed(ReadWrite, 0x05000000, 0x0003F000)

            Interrupt(ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) {332}

            Memory32Fixed(ReadWrite, 0x0CC00000, 0x00100000)

            Memory32Fixed(ReadWrite, 0x0C880000, 0x00000800)

            Interrupt(ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) {319}

            Memory32Fixed(ReadWrite, 0x0C9E0000, 0x0000002C)

            GpioIo(Exclusive, PullUp, 0, 0, , "\\_SB.GIO0", ,) {94}

            GpioIo(Exclusive, PullUp, 0, 0, , "\\_SB.GIO0", ,) {91}
        })
        Return (RBUF)
    }

    Method (RESI, 0x0, NotSerialized)
    {
        Name (RINF, Package()
        {
            3,
            0,

            Package()
            {
                "RESOURCE",
                "MDP_REGS",
                "DISPLAY",
            },

            Package()
            {
                "RESOURCE",
                "VSYNC_INTERRUPT",
                "DISPLAY",
            },

            Package()
            {
                "RESOURCE",
                "GFX_REGS",
                "GRAPHICS",
            },

            Package()
            {
                "RESOURCE",
                "GFX_INTERRUPT",
                "GRAPHICS",
            },

            Package()
            {
                "RESOURCE",
                "VIDEO_REGS",
                "VIDEO",
            },

            Package()
            {
                "RESOURCE",
                "VIDEO_VMEM_REGS",
                "VIDEO",
            },

            Package()
            {
                "RESOURCE",
                "VIDC_INTERRUPT",
                "VIDEO",
            },

            Package()
            {
                "RESOURCE",
                "SE_CTRL_REGS",
                "DISPLAY",
            },

            Package()
            {
                "RESOURCE",
                "DSI_PANEL_RESET",
                "DISPLAY",
            },

            Package()
            {
                "RESOURCE",
                "DSI_PANEL_MODE_SELECT",
                "DISPLAY",
            },
        })

        Return (RINF)
    }

    Method (ENGS)
    {
        Name (EBUF, Package()
        {
            3,
            2,
            0x0034000E,

            Package()
            {
                "ENGINES",
                6,

                Package()
                {
                    "ENGINE",
                    "GRAPHICS",
                    "Adreno5X",
                    1,
                    1,
                    0,
                    Package()
                    {
                        "MMUINFO",
                        "Miniport",
                        "ArmSmmuV2",
                        2,
                        49,
                        "V8L",
                        "SMMUID",             ToUUID("9833C712-3292-4FFB-B0F4-2BD20E1F7F66"),
                        "SMMUINTERFACEID",    ToUUID("00000000-0000-0000-0000-000000000000"),

                        Package()
                        {
                            "PAGETABLEUSAGE",
                            3,
                            "GraphicsGlobalPT",
                            "GraphicsPerProcessPT",
                            "GraphicsSecurePT",
                        },
                    },
                    Package()
                    {
                        "PERF_CONTROLS",
                        Package()
                        {
                            2,
                            Package()
                            {
                                "LimitForPassiveCooling",
                                0x00000001,
                            },
                        },
                        Package()
                        {
                            3,
                            Package()
                            {
                                "LimitForPassiveCooling",
                                0x00000001,
                            },
                        },
                    },
                    Package()
                    {
                        "THERMAL_DOMAINS",
                        "GPU",
                    },
                    Package()
                    {
                        "PROPERTIES",
                        3,
                        Package()
                        {
                            "GmemBaseAddr",
                            0x00000000,
                        },
                        Package()
                        {
                            "GmemSize",
                            0x00100000,
                        },
                        Package()
                        {
                            "SMMUCount",
                            0x00000001,
                        },
                    },
                },

                Package()
                {
                    "ENGINE",
                    "MDPBLT",
                    "MDP5.x",
                    2,
                    1,
                    0,
                    Package()
                    {
                        "SHAREDSMMU",
                        "ROTATOR",
                    },
                    Package()
                    {
                        "PERF_CONTROLS",
                        Package()
                        {
                            2,
                            Package()
                            {
                                "LimitForPassiveCooling",
                                0x00000001,
                            },
                        },
                        Package()
                        {
                            3,
                            Package()
                            {
                                "LimitForPassiveCooling",
                                0x00000001,
                            },
                        },
                    },
                    Package()
                    {
                        "THERMAL_DOMAINS",
                        "GPU",
                    },
                },

                Package()
                {
                    "ENGINE",
                    "ROTATOR",
                    "MDP5.x",
                    3,
                    1,
                    0,
                    Package()
                    {
                        "MMUINFO",
                        "Miniport",
                        "ArmSmmuV2",
                        2,
                        32,
                        "V7S",
                        "SMMUID",             ToUUID("665E0F8E-ADD3-49D1-91BC-5540C5F57FBA"),
                        "SMMUINTERFACEID",    ToUUID("00000000-0000-0000-0000-000000000000"),

                        Package()
                        {
                            "PAGETABLEUSAGE",
                            2,
                            "MdpNonSecurePT",
                            "MdpSecurePT",
                        },
                    },
                    Package()
                    {
                        "PERF_CONTROLS",
                        Package()
                        {
                            2,
                            Package()
                            {
                                "LimitForPassiveCooling",
                                0x00000001,
                            },
                        },
                        Package()
                        {
                            3,
                            Package()
                            {
                                "LimitForPassiveCooling",
                                0x00000001,
                            },
                        },
                    },
                    Package()
                    {
                        "THERMAL_DOMAINS",
                        "GPU",
                    },
                },

                Package()
                {
                    "ENGINE",
                    "VIDEO",
                    "Venus",
                    4,
                    1,
                    0,
                    Package()
                    {
                        "MMUINFO",
                        "Engine",
                        "ArmSmmuV2",
                        2,
                        32,
                        "V7S",
                        "SMMUID",             ToUUID("665E0F8E-ADD3-49D1-91BC-5540C5F57FBA"),
                        "SMMUINTERFACEID",    ToUUID("1C3FC0E8-0B11-4EE0-BE89-3E21420A865F"),

                        Package()
                        {
                            "PAGETABLEUSAGE",
                            5,
                            "VideoNonSecurePT",
                            "VideoSecurePT1",
                            "VideoSecurePT2",
                            "VideoSecurePT3",
                            "VideoSecurePT4",
                        },
                    },
                    Package()
                    {
                        "PERF_CONTROLS",
                        Package()
                        {
                            2,
                        },
                        Package()
                        {
                            3,
                        },
                    },
                    Package()
                    {
                        "THERMAL_DOMAINS",
                    },
                    Package()
                    {
                        "PROPERTIES",
                        4,
                        Package()
                        {
                            "DecMaxFps",
                            0x0000003C,
                        },
                        Package()
                        {
                            "VmemBaseAddr",
                            0x14800000,
                        },
                        Package()
                        {
                            "VmemSize",
                            0x00080000,
                        },
                        Package()
                        {
                            "VmemNumBanks",
                            0x00000004,
                        },
                    },
                },

                Package()
                {
                    "ENGINE",
                    "CRYPTO",
                    "Crypto1.0",
                    5,
                    1,
                    0,
                    Package()
                    {
                        "PERF_CONTROLS",
                        Package()
                        {
                            2,
                        },
                    },
                    Package()
                    {
                        "THERMAL_DOMAINS",
                    },
                },

                Package()
                {
                    "ENGINE",
                    "VIDEO_ENCODER",
                    "Venus",
                    6,
                    1,
                    0,
                    Package()
                    {
                        "PERF_CONTROLS",
                        Package()
                        {
                            2,
                        },
                        Package()
                        {
                            3,
                        },
                    },
                    Package()
                    {
                        "THERMAL_DOMAINS",
                    },
                },
            },

            Package()
            {
                "DISPLAYS",
                "MDP5.x",
                3,

                Package()
                {
                    "DISPLAY",
                    "INTERNAL1",

                    0,
                    1,
                    0,

                    Package()
                    {
                        "PERF_CONTROLS",
                        Package()
                        {
                            2,
                        },
                        Package()
                        {
                            3,
                        },
                        Package()
                        {
                            4,
                        },
                    },
                    Package()
                    {
                        "THERMAL_DOMAINS",
                    },
                },
                Package()
                {
                    "DISPLAY",
                    "INTERNAL2",

                    7,
                    1,
                    0,

                    Package()
                    {
                        "PERF_CONTROLS",
                        Package()
                        {
                            2,
                        },
                        Package()
                        {
                            3,
                        },
                        Package()
                        {
                            4,
                        },
                    },
                    Package()
                    {
                        "THERMAL_DOMAINS",
                    },
                },
                Package()
                {
                    "DISPLAY",
                    "EXTERNAL1",

                    8,
                    1,
                    0,

                    Package()
                    {
                        "PERF_CONTROLS",
                        Package()
                        {
                            2,
                        },
                        Package()
                        {
                            3,
                        },
                    },
                    Package()
                    {
                        "THERMAL_DOMAINS",
                    },
                },

                Package()
                {
                    "RESOURCES",
                    Package()
                    {
                        "MMUINFO",
                        "Miniport",
                        "ArmSmmuV2",
                        2,
                        32,
                        "V7S",
                        "SMMUID",             ToUUID("665E0F8E-ADD3-49D1-91BC-5540C5F57FBA"),
                        "SMMUINTERFACEID",    ToUUID("00000000-0000-0000-0000-000000000000"),

                        Package()
                        {
                            "PAGETABLEUSAGE",
                            2,
                            "MdpNonSecurePT",
                            "MdpSecurePT",
                        },
                    },
                    Package()
                    {
                        "PROPERTIES",
                        1,
                        Package()
                        {
                            "DisableHDMI",
                            0x00000000,
                        },
                    },
                },
            },

            Package()
            {
                "PAGETABLES",
                10,
                Package()
                {
                    "GraphicsGlobalPT",
                    1,
                    0,
                    1,
                    1,
                    0x8000000000,
                    0x800000000,
                },
                Package()
                {
                    "GraphicsPerProcessPT",
                    0,
                    0,
                    0,
                    0,
                    0x00400000,
                    0x7FFFC00000,
                },
                Package()
                {
                    "GraphicsSecurePT",
                    0,
                    1,
                    0,
                    1,
                    0x8800000000,
                    0x40000000,
                },
                Package()
                {
                    "MdpNonSecurePT",
                    0,
                    0,
                    0,
                    0,
                    0x00100000,
                    0xDFF00000,
                },
                Package()
                {
                    "MdpSecurePT",
                    0,
                    1,
                    0,
                    1,
                    0xE0000000,
                    0x20000000,
                },
                Package()
                {
                    "VideoNonSecurePT",
                    0,
                    0,
                    0,
                    1,
                    0x00100000,
                    0xBFF00000,
                    0x0000001B,
                    0,
                },
                Package()
                {
                    "VideoSecurePT1",
                    0,
                    1,
                    0,
                    1,
                    0xC0000000,
                    0x10000000,
                    0x00000009,
                    1,
                },
                Package()
                {
                    "VideoSecurePT2",
                    0,
                    1,
                    0,
                    1,
                    0xD0000000,
                    0x10000000,
                    0x00000007,
                    2,
                },
                Package()
                {
                    "VideoSecurePT3",
                    0,
                    1,
                    0,
                    1,
                    0xE0000000,
                    0x10000000,
                    0x00000002,
                    3,
                },
                Package()
                {
                    "VideoSecurePT4",
                    0,
                    1,
                    0,
                    1,
                    0xF0000000,
                    0x10000000,
                    0x0000002A,
                    4,
                },
            },
        })

        Return (EBUF)
    }

    Method (TMDT)
    {
        Name (RBUF, Package()
        {
            1,
            0,

            Package()
            {
                "THERMAL_DOMAINS",
                1,

                Package() { "GPU",         "GPU0",         Package() { "GRAPHICS", "MDPBLT", "ROTATOR", } },
            }
        })

        Return (RBUF)
    }

    Method (PMCL)
    {
        Name (RBUF, Package()
        {
            3,
            1,
            11,

            Package()
            {
                "COMPONENT",
                0,
                Buffer()
                {
                    0x91, 0x59, 0x13, 0x2C, 0x91, 0x43, 0x33, 0x46,
                    0x90, 0xB1, 0xFA, 0x96, 0xF2, 0xE2, 0xCC, 0x04
                },

                "PRIMDISPLAY_POWER_STATES",
                "HW_BLOCK_MDP",

                Package()
                {
                    "DISPLAY",
                    "INTERNAL1",
                },

                2,
                5,

                Package() { "FSTATE",  0,    "ALL_ON",          0,           0,       2  },
                Package() { "FSTATE",  1,   "PWR_OFF",          1,           1,       1  },

                Package()
                {
                    "PSTATE_SET",
                    0,
                    "INTERNAL1_RESET",
                    "*",
                    "RESET",
                    1,
                    0,
                    0,

                    Package() { "PSTATE",   0,            1,     2 },
                },

                Package()
                {
                    "PSTATE_SET",
                    1,
                    "INTERNAL1_FOOTSWITCH_OVERRIDE",
                    "*",
                    "FOOTSWITCH_OVERRIDE",
                    2,
                    0xFFFFFFFF,
                    0,

                    Package() { "PSTATE",   0,            1,     2 },
                    Package() { "PSTATE",   1,            0,     2 },
                },

                Package()
                {
                    "PSTATE_SET",
                    2,
                    "INTERNAL1_SCAN_CONTROL",
                    "*",
                    "DISPLAY_SOURCE_SCAN_CTRL",
                    5,
                    0,
                    0,

                    Package() { "PSTATE",   0,            4,     2 },
                    Package() { "PSTATE",   1,            3,     2 },
                    Package() { "PSTATE",   2,            2,     2 },
                    Package() { "PSTATE",   3,            1,     2 },
                    Package() { "PSTATE",   4,            0,     2 },
                },

                Package()
                {
                    "PSTATE_SET",
                    3,
                    "INTERNAL1_CORE_CLOCK_CONTROL",
                    "*",
                    "CORE_CLOCK",
                    10,
                    3,
                    0,

                    Package() { "PSTATE",   0,    412500000,     0 },
                    Package() { "PSTATE",   1,    330000000,     1 },
                    Package() { "PSTATE",   2,    300000000,     1 },
                    Package() { "PSTATE",   3,    275000000,     2 },
                    Package() { "PSTATE",   4,    200000000,     2 },
                    Package() { "PSTATE",   5,    171428571,     3 },
                    Package() { "PSTATE",   6,    150000000,     3 },
                    Package() { "PSTATE",   7,    100000000,     3 },
                    Package() { "PSTATE",   8,     85714286,     3 },
                    Package() { "PSTATE",   9,            0,     3 },
                },

                Package()
                {
                    "PSTATE_SET",
                    4,
                    "INTERNAL1_EBI_BANDWIDTH",
                    "*",
                    "BANDWIDTH",
                    42,
                    33,
                    0,

                    Package() { "PSTATE",   0,   10100000000,     1 },
                    Package() { "PSTATE",   1,   9700000000,     1 },
                    Package() { "PSTATE",   2,   9300000000,     1 },
                    Package() { "PSTATE",   3,   8900000000,     1 },
                    Package() { "PSTATE",   4,   8500000000,     1 },
                    Package() { "PSTATE",   5,   8100000000,     1 },
                    Package() { "PSTATE",   6,   7700000000,     1 },
                    Package() { "PSTATE",   7,   7300000000,     1 },
                    Package() { "PSTATE",   8,   6900000000,     1 },
                    Package() { "PSTATE",   9,   6500000000,     1 },
                    Package() { "PSTATE",  10,   6100000000,     1 },
                    Package() { "PSTATE",  11,   5700000000,     1 },
                    Package() { "PSTATE",  12,   5300000000,     2 },
                    Package() { "PSTATE",  13,   4900000000,     2 },
                    Package() { "PSTATE",  14,   4500000000,     2 },
                    Package() { "PSTATE",  15,   4100000000,     2 },
                    Package() { "PSTATE",  16,   3700000000,     2 },
                    Package() { "PSTATE",  17,   3300000000,     2 },
                    Package() { "PSTATE",  18,   2900000000,     2 },
                    Package() { "PSTATE",  19,   2500000000,     2 },
                    Package() { "PSTATE",  20,   2400000000,     2 },
                    Package() { "PSTATE",  21,   2300000000,     2 },
                    Package() { "PSTATE",  22,   2200000000,     2 },
                    Package() { "PSTATE",  23,   2100000000,     2 },
                    Package() { "PSTATE",  24,   2000000000,     2 },
                    Package() { "PSTATE",  25,   1900000000,     2 },
                    Package() { "PSTATE",  26,   1800000000,     2 },
                    Package() { "PSTATE",  27,   1700000000,     2 },
                    Package() { "PSTATE",  28,   1600000000,     2 },
                    Package() { "PSTATE",  29,   1500000000,     2 },
                    Package() { "PSTATE",  30,   1400000000,     2 },
                    Package() { "PSTATE",  31,   1300000000,     2 },
                    Package() { "PSTATE",  32,   1200000000,     2 },
                    Package() { "PSTATE",  33,   1100000000,     2 },
                    Package() { "PSTATE",  34,   1000000000,     2 },
                    Package() { "PSTATE",  35,    900000000,     2 },
                    Package() { "PSTATE",  36,    800000000,     2 },
                    Package() { "PSTATE",  37,    700000000,     2 },
                    Package() { "PSTATE",  38,    600000000,     2 },
                    Package() { "PSTATE",  39,    500000000,     2 },
                    Package() { "PSTATE",  40,    400000000,     2 },
                    Package() { "PSTATE",  41,            0,     2 },
                },

                Package()
                {
                    "PROVIDERS",
                    1,
                    Package()
                    {
                        9,
                    },
                },
            },

            Package()
            {
                "COMPONENT",
                1,
                Buffer()
                {
                    0xB5, 0xF1, 0xBD, 0x30, 0xF7, 0x28, 0x0C, 0x4C,
                    0xAC, 0x47, 0x27, 0x3D, 0xD1, 0x40, 0x1E, 0x11
                },

                "GRAPHICS_POWER_STATES",
                "HW_BLOCK_GRAPHICS",

                Package()
                {
                    "ENGINE",
                    "GRAPHICS",
                },

                2,
                4,

                Package() { "FSTATE",  0,    "ALL_ON",          0,           0,       2  },
                Package() { "FSTATE",  1,   "PWR_OFF",     100000,           0,       1  },

                Package()
                {
                    "PSTATE_SET",
                    0,
                    "GRAPHICS_RESET",
                    "*",
                    "RESET",
                    2,
                    0,
                    0,

                    Package() { "PSTATE",   0,            1,     2 },
                    Package() { "PSTATE",   1,            0,     2 },
                },

                Package()
                {
                    "PSTATE_SET",
                    1,
                    "GRAPHICS_FOOTSWITCH_OVERRIDE",
                    "*",
                    "FOOTSWITCH_OVERRIDE",
                    2,
                    1,
                    0,

                    Package() { "PSTATE",   0,            1,     2 },
                    Package() { "PSTATE",   1,            0,     2 },
                },

                Package()
                {
                    "PSTATE_SET",
                    2,
                },

                Package()
                {
                    "PSTATE_SET",
                    3,
                },

            },

            Package()
            {
                "COMPONENT",
                2,
                Buffer()
                {
                    0xDD, 0x2A, 0xCA, 0x07, 0x87, 0xDF, 0xE1, 0x49,
                    0x85, 0x83, 0x08, 0x68, 0x7D, 0xC8, 0x1C, 0x8E
                },

                "MDPBLT_POWER_STATES",
                "HW_BLOCK_MDP",

                Package()
                {
                    "ENGINE",
                    "MDPBLT",
                },

                3,
                4,

                Package() { "FSTATE",  0,    "ALL_ON",          0,           0,       3  },
                Package() { "FSTATE",  1,   "CLK_OFF",      10000,           0,       2  },
                Package() { "FSTATE",  2,   "PWR_OFF",     100000,           0,       1  },

                Package()
                {
                    "PSTATE_SET",
                    0,
                    "MDPBLT_RESET",
                    "*",
                    "RESET",
                    1,
                    0,
                    0,

                    Package() { "PSTATE",   0,            1,     2 },
                },

                Package()
                {
                    "PSTATE_SET",
                    1,
                    "MDPBLT_FOOTSWITCH_OVERRIDE",
                    "*",
                    "FOOTSWITCH_OVERRIDE",
                    2,
                    0xFFFFFFFF,
                    0,

                    Package() { "PSTATE",   0,            1,     2 },
                    Package() { "PSTATE",   1,            0,     2 },
                },

                Package()
                {
                    "PSTATE_SET",
                    2,
                    "MDPBLT_CORE_CLOCK_CONTROL",
                    "*",
                    "CORE_CLOCK",
                    10,
                    6,
                    0,

                    Package() { "PSTATE",   0,    412500000,     0,    Package() { "GPU", 100, } },
                    Package() { "PSTATE",   1,    330000000,     1,    Package() { "GPU",  75, } },
                    Package() { "PSTATE",   2,    300000000,     1,    Package() { "GPU",  75, } },
                    Package() { "PSTATE",   3,    275000000,     2,    Package() { "GPU",  50, } },
                    Package() { "PSTATE",   4,    200000000,     2,    Package() { "GPU",  50, } },
                    Package() { "PSTATE",   5,    171428571,     3,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",   6,    150000000,     3,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",   7,    100000000,     3,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",   8,     85714286,     3,    Package() { "GPU",   0, } },
                    Package() { "PSTATE",   9,            0,     3,    Package() { "GPU",   0, } },
                },

                Package()
                {
                    "PSTATE_SET",
                    3,
                    "MDPBLT_AXI_BANDWIDTH_CONTROL",
                    "*",
                    "BANDWIDTH",
                    42,
                    0xFFFFFFFF,
                    0,

                    Package() { "PSTATE",   0,   10100000000,     1,    Package() { "GPU", 100, } },
                    Package() { "PSTATE",   1,   9700000000,     1,    Package() { "GPU",  75, } },
                    Package() { "PSTATE",   2,   9300000000,     1,    Package() { "GPU",  75, } },
                    Package() { "PSTATE",   3,   8900000000,     1,    Package() { "GPU",  75, } },
                    Package() { "PSTATE",   4,   8500000000,     1,    Package() { "GPU",  75, } },
                    Package() { "PSTATE",   5,   8100000000,     1,    Package() { "GPU",  75, } },
                    Package() { "PSTATE",   6,   7700000000,     1,    Package() { "GPU",  75, } },
                    Package() { "PSTATE",   7,   7300000000,     1,    Package() { "GPU",  75, } },
                    Package() { "PSTATE",   8,   6900000000,     1,    Package() { "GPU",  50, } },
                    Package() { "PSTATE",   9,   6500000000,     1,    Package() { "GPU",  50, } },
                    Package() { "PSTATE",  10,   6100000000,     1,    Package() { "GPU",  50, } },
                    Package() { "PSTATE",  11,   5700000000,     1,    Package() { "GPU",  50, } },
                    Package() { "PSTATE",  12,   5300000000,     2,    Package() { "GPU",  50, } },
                    Package() { "PSTATE",  13,   4900000000,     2,    Package() { "GPU",  50, } },
                    Package() { "PSTATE",  14,   4500000000,     2,    Package() { "GPU",  50, } },
                    Package() { "PSTATE",  15,   4100000000,     2,    Package() { "GPU",  50, } },
                    Package() { "PSTATE",  16,   3700000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  17,   3300000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  18,   2900000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  19,   2500000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  20,   2400000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  21,   2300000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  22,   2200000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  23,   2100000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  24,   2000000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  25,   1900000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  26,   1800000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  27,   1700000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  28,   1600000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  29,   1500000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  30,   1400000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  31,   1300000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  32,   1200000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  33,   1100000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  34,   1000000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  35,    900000000,     2,    Package() { "GPU",   0, } },
                    Package() { "PSTATE",  36,    800000000,     2,    Package() { "GPU",   0, } },
                    Package() { "PSTATE",  37,    700000000,     2,    Package() { "GPU",   0, } },
                    Package() { "PSTATE",  38,    600000000,     2,    Package() { "GPU",   0, } },
                    Package() { "PSTATE",  39,    500000000,     2,    Package() { "GPU",   0, } },
                    Package() { "PSTATE",  40,    400000000,     2,    Package() { "GPU",   0, } },
                    Package() { "PSTATE",  41,            0,     2,    Package() { "GPU",   0, } },
                },

            },

            Package()
            {
                "COMPONENT",
                3,
                Buffer()
                {
                    0xF5, 0xFB, 0x5F, 0x4D, 0x91, 0xD7, 0xCD, 0x41,
                    0x89, 0xCB, 0x01, 0x54, 0x12, 0x9B, 0xA6, 0x07
                },

                "ROTATOR_POWER_STATES",
                "HW_BLOCK_MDP",

                Package()
                {
                    "ENGINE",
                    "ROTATOR",
                },

                3,
                4,

                Package() { "FSTATE",  0,    "ALL_ON",          0,           0,       3  },
                Package() { "FSTATE",  1,   "CLK_OFF",      10000,           0,       2  },
                Package() { "FSTATE",  2,   "PWR_OFF",     100000,           0,       1  },

                Package()
                {
                    "PSTATE_SET",
                    0,
                    "ROTATOR_RESET",
                    "*",
                    "RESET",
                    1,
                    0,
                    0,

                    Package() { "PSTATE",   0,            1,     2 },
                },

                Package()
                {
                    "PSTATE_SET",
                    1,
                    "ROTATOR_FOOTSWITCH_OVERRIDE",
                    "*",
                    "FOOTSWITCH_OVERRIDE",
                    2,
                    0xFFFFFFFF,
                    0,

                    Package() { "PSTATE",   0,            1,     2 },
                    Package() { "PSTATE",   1,            0,     2 },
                },

                Package()
                {
                    "PSTATE_SET",
                    2,
                    "ROTATOR_CORE_CLOCK_CONTROL",
                    "*",
                    "CORE_CLOCK",
                    5,
                    3,
                    0,

                    Package() { "PSTATE",   0,    412500000,     0,    Package() { "GPU", 100, } },
                    Package() { "PSTATE",   1,    330000000,     1,    Package() { "GPU",  75, } },
                    Package() { "PSTATE",   2,    275000000,     2,    Package() { "GPU",  50, } },
                    Package() { "PSTATE",   3,    171428571,     3,    Package() { "GPU",   0, } },
                    Package() { "PSTATE",   4,            0,     3,    Package() { "GPU",   0, } },
                },

                Package()
                {
                    "PSTATE_SET",
                    3,
                    "ROTATOR_AXI_BANDWIDTH_CONTROL",
                    "*",
                    "BANDWIDTH",
                    42,
                    0xFFFFFFFF,
                    0,

                    Package() { "PSTATE",   0,   10100000000,     1,    Package() { "GPU", 100, } },
                    Package() { "PSTATE",   1,   9700000000,     1,    Package() { "GPU",  75, } },
                    Package() { "PSTATE",   2,   9300000000,     1,    Package() { "GPU",  75, } },
                    Package() { "PSTATE",   3,   8900000000,     1,    Package() { "GPU",  75, } },
                    Package() { "PSTATE",   4,   8500000000,     1,    Package() { "GPU",  75, } },
                    Package() { "PSTATE",   5,   8100000000,     1,    Package() { "GPU",  75, } },
                    Package() { "PSTATE",   6,   7700000000,     1,    Package() { "GPU",  75, } },
                    Package() { "PSTATE",   7,   7300000000,     1,    Package() { "GPU",  75, } },
                    Package() { "PSTATE",   8,   6900000000,     1,    Package() { "GPU",  50, } },
                    Package() { "PSTATE",   9,   6500000000,     1,    Package() { "GPU",  50, } },
                    Package() { "PSTATE",  10,   6100000000,     1,    Package() { "GPU",  50, } },
                    Package() { "PSTATE",  11,   5700000000,     1,    Package() { "GPU",  50, } },
                    Package() { "PSTATE",  12,   5300000000,     2,    Package() { "GPU",  50, } },
                    Package() { "PSTATE",  13,   4900000000,     2,    Package() { "GPU",  50, } },
                    Package() { "PSTATE",  14,   4500000000,     2,    Package() { "GPU",  50, } },
                    Package() { "PSTATE",  15,   4100000000,     2,    Package() { "GPU",  50, } },
                    Package() { "PSTATE",  16,   3700000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  17,   3300000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  18,   2900000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  19,   2500000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  20,   2400000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  21,   2300000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  22,   2200000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  23,   2100000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  24,   2000000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  25,   1900000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  26,   1800000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  27,   1700000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  28,   1600000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  29,   1500000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  30,   1400000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  31,   1300000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  32,   1200000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  33,   1100000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  34,   1000000000,     2,    Package() { "GPU",  25, } },
                    Package() { "PSTATE",  35,    900000000,     2,    Package() { "GPU",   0, } },
                    Package() { "PSTATE",  36,    800000000,     2,    Package() { "GPU",   0, } },
                    Package() { "PSTATE",  37,    700000000,     2,    Package() { "GPU",   0, } },
                    Package() { "PSTATE",  38,    600000000,     2,    Package() { "GPU",   0, } },
                    Package() { "PSTATE",  39,    500000000,     2,    Package() { "GPU",   0, } },
                    Package() { "PSTATE",  40,    400000000,     2,    Package() { "GPU",   0, } },
                    Package() { "PSTATE",  41,            0,     2,    Package() { "GPU",   0, } },
                },

            },

            Package()
            {
                "COMPONENT",
                4,
                Buffer()
                {
                    0x1A, 0xBB, 0xE1, 0xD0, 0x3D, 0x70, 0xE8, 0x4B,
                    0xB4, 0x50, 0x64, 0xA4, 0xFB, 0xFC, 0xA6, 0xA8
                },

                "VIDEO_POWER_STATES",
                "HW_BLOCK_VIDEO",

                Package()
                {
                    "ENGINE",
                    "VIDEO",
                },

                3,
                4,

                Package() { "FSTATE",  0,    "ALL_ON",          0,           0,       3  },
                Package() { "FSTATE",  1,   "CLK_OFF",      10000,           0,       2  },
                Package() { "FSTATE",  2,   "PWR_OFF",     100000,           0,       1  },

                Package()
                {
                    "PSTATE_SET",
                    0,
                    "VIDEO_RESET",
                    "*",
                    "RESET",
                    2,
                    0,
                    0,

                    Package() { "PSTATE",   0,            1,     2 },
                    Package() { "PSTATE",   1,            0,     2 },
                },

                Package()
                {
                    "PSTATE_SET",
                    1,
                    "VIDEO_FOOTSWITCH_OVERRIDE",
                    "*",
                    "FOOTSWITCH_OVERRIDE",
                    2,
                    1,
                    0,

                    Package() { "PSTATE",   0,            1,     2 },
                    Package() { "PSTATE",   1,            0,     2 },
                },

                Package()
                {
                    "PSTATE_SET",
                    2,
                    "VIDEO_CORE_CLOCK_CONTROL",
                    "*",
                    "CORE_CLOCK",
                    6,
                    4,
                    0,

                    Package() { "PSTATE",   0,    533000000,     0 },
                    Package() { "PSTATE",   1,    444000000,     1 },
                    Package() { "PSTATE",   2,    355000000,     2 },
                    Package() { "PSTATE",   3,    269000000,     2 },
                    Package() { "PSTATE",   4,    200000000,     2 },
                    Package() { "PSTATE",   5,            0,     3 },
                },

                Package()
                {
                    "PSTATE_SET",
                    3,
                    "VIDEO_AXI_PORT_BW",
                    "*",
                    "BANDWIDTH",
                    61,
                    58,
                    0,

                    Package() { "PSTATE",   0,   12000000000,     0 },
                    Package() { "PSTATE",   1,   11800000000,     0 },
                    Package() { "PSTATE",   2,   11600000000,     0 },
                    Package() { "PSTATE",   3,   11400000000,     0 },
                    Package() { "PSTATE",   4,   11200000000,     0 },
                    Package() { "PSTATE",   5,   11000000000,     0 },
                    Package() { "PSTATE",   6,   10800000000,     0 },
                    Package() { "PSTATE",   7,   10600000000,     0 },
                    Package() { "PSTATE",   8,   10400000000,     0 },
                    Package() { "PSTATE",   9,   10200000000,     0 },
                    Package() { "PSTATE",  10,   10000000000,     0 },
                    Package() { "PSTATE",  11,   9800000000,     0 },
                    Package() { "PSTATE",  12,   9600000000,     0 },
                    Package() { "PSTATE",  13,   9400000000,     0 },
                    Package() { "PSTATE",  14,   9200000000,     0 },
                    Package() { "PSTATE",  15,   9000000000,     0 },
                    Package() { "PSTATE",  16,   8800000000,     0 },
                    Package() { "PSTATE",  17,   8600000000,     0 },
                    Package() { "PSTATE",  18,   8400000000,     0 },
                    Package() { "PSTATE",  19,   8200000000,     0 },
                    Package() { "PSTATE",  20,   8000000000,     0 },
                    Package() { "PSTATE",  21,   7800000000,     0 },
                    Package() { "PSTATE",  22,   7600000000,     0 },
                    Package() { "PSTATE",  23,   7400000000,     0 },
                    Package() { "PSTATE",  24,   7200000000,     0 },
                    Package() { "PSTATE",  25,   7000000000,     0 },
                    Package() { "PSTATE",  26,   6800000000,     0 },
                    Package() { "PSTATE",  27,   6600000000,     0 },
                    Package() { "PSTATE",  28,   6400000000,     0 },
                    Package() { "PSTATE",  29,   6200000000,     0 },
                    Package() { "PSTATE",  30,   6000000000,     0 },
                    Package() { "PSTATE",  31,   5800000000,     0 },
                    Package() { "PSTATE",  32,   5600000000,     0 },
                    Package() { "PSTATE",  33,   5400000000,     0 },
                    Package() { "PSTATE",  34,   5200000000,     0 },
                    Package() { "PSTATE",  35,   5000000000,     0 },
                    Package() { "PSTATE",  36,   4800000000,     0 },
                    Package() { "PSTATE",  37,   4600000000,     0 },
                    Package() { "PSTATE",  38,   4400000000,     0 },
                    Package() { "PSTATE",  39,   4200000000,     0 },
                    Package() { "PSTATE",  40,   4000000000,     0 },
                    Package() { "PSTATE",  41,   3800000000,     0 },
                    Package() { "PSTATE",  42,   3600000000,     0 },
                    Package() { "PSTATE",  43,   3400000000,     0 },
                    Package() { "PSTATE",  44,   3200000000,     0 },
                    Package() { "PSTATE",  45,   3000000000,     0 },
                    Package() { "PSTATE",  46,   2800000000,     0 },
                    Package() { "PSTATE",  47,   2600000000,     0 },
                    Package() { "PSTATE",  48,   2400000000,     0 },
                    Package() { "PSTATE",  49,   2200000000,     0 },
                    Package() { "PSTATE",  50,   2000000000,     0 },
                    Package() { "PSTATE",  51,   1800000000,     0 },
                    Package() { "PSTATE",  52,   1600000000,     0 },
                    Package() { "PSTATE",  53,   1400000000,     0 },
                    Package() { "PSTATE",  54,   1200000000,     0 },
                    Package() { "PSTATE",  55,   1000000000,     0 },
                    Package() { "PSTATE",  56,    800000000,     1 },
                    Package() { "PSTATE",  57,    600000000,     1 },
                    Package() { "PSTATE",  58,    400000000,     2 },
                    Package() { "PSTATE",  59,    200000000,     2 },
                    Package() { "PSTATE",  60,            0,     2 },
                },

            },

            Package()
            {
                "COMPONENT",
                5,
                Buffer()
                {
                    0xFA, 0x73, 0x4D, 0xCC, 0xC2, 0xC3, 0x7E, 0x4C,
                    0xA2, 0x17, 0xD4, 0x68, 0xF4, 0x61, 0x1B, 0xBD
                },

                "CRYPTO_POWER_STATES",
                "HW_BLOCK_NONE",

                Package()
                {
                    "ENGINE",
                    "CRYPTO",
                },

                2,
                3,

                Package() { "FSTATE",  0,    "ALL_ON",          0,           0,       3  },
                Package() { "FSTATE",  1,   "PWR_OFF",     100000,           0,       1  },

                Package()
                {
                    "PSTATE_SET",
                    0,
                    "CRYPTO_RESET",
                    "*",
                    "RESET",
                    2,
                    0,
                    0,

                    Package() { "PSTATE",   0,            1,     2 },
                    Package() { "PSTATE",   1,            0,     2 },
                },

                Package()
                {
                    "PSTATE_SET",
                    1,
                    "CRYPTO_FOOTSWITCH_OVERRIDE",
                    "*",
                    "FOOTSWITCH_OVERRIDE",
                    2,
                    1,
                    0,

                    Package() { "PSTATE",   0,            1,     2 },
                    Package() { "PSTATE",   1,            0,     2 },
                },

                Package()
                {
                    "PSTATE_SET",
                    2,
                    "CRYPTO_CORE_CLOCK_CONTROL",
                    "*",
                    "CORE_CLOCK",
                    1,
                    0,
                    0,

                    Package() { "PSTATE",   0,            0,     0 },
                },

            },

            Package()
            {
                "COMPONENT",
                6,
                Buffer()
                {
                    0x96, 0x50, 0xBE, 0xE6, 0xEC, 0x55, 0x91, 0x48,
                    0x88, 0x4B, 0x07, 0x60, 0xBF, 0xC5, 0x33, 0xB6
                },

                "VIDEO_ENCODER_POWER_STATES",
                "HW_BLOCK_VIDEO",

                Package()
                {
                    "ENGINE",
                    "VIDEO_ENCODER",
                },

                3,
                4,

                Package() { "FSTATE",  0,    "ALL_ON",          0,           0,       3  },
                Package() { "FSTATE",  1,   "CLK_OFF",      10000,           0,       2  },
                Package() { "FSTATE",  2,   "PWR_OFF",     100000,           0,       1  },

                Package()
                {
                    "PSTATE_SET",
                    0,
                    "VIDEO_ENCODER_RESET",
                    "*",
                    "RESET",
                    2,
                    0,
                    0,

                    Package() { "PSTATE",   0,            1,     2 },
                    Package() { "PSTATE",   1,            0,     2 },
                },

                Package()
                {
                    "PSTATE_SET",
                    1,
                    "VIDEO_ENCODER_FOOTSWITCH_OVERRIDE",
                    "*",
                    "FOOTSWITCH_OVERRIDE",
                    2,
                    1,
                    0,

                    Package() { "PSTATE",   0,            1,     2 },
                    Package() { "PSTATE",   1,            0,     2 },
                },

                Package()
                {
                    "PSTATE_SET",
                    2,
                    "VIDEO_ENCODER_CORE_CLOCK_CONTROL",
                    "*",
                    "CORE_CLOCK",
                    6,
                    4,
                    0,

                    Package() { "PSTATE",   0,    533000000,     0 },
                    Package() { "PSTATE",   1,    444000000,     1 },
                    Package() { "PSTATE",   2,    355000000,     2 },
                    Package() { "PSTATE",   3,    269000000,     2 },
                    Package() { "PSTATE",   4,    200000000,     2 },
                    Package() { "PSTATE",   5,            0,     3 },
                },

                Package()
                {
                    "PSTATE_SET",
                    3,
                    "VIDEO_ENCODER_AXI_PORT_BW",
                    "*",
                    "BANDWIDTH",
                    61,
                    58,
                    0,

                    Package() { "PSTATE",   0,   12000000000,     0 },
                    Package() { "PSTATE",   1,   11800000000,     0 },
                    Package() { "PSTATE",   2,   11600000000,     0 },
                    Package() { "PSTATE",   3,   11400000000,     0 },
                    Package() { "PSTATE",   4,   11200000000,     0 },
                    Package() { "PSTATE",   5,   11000000000,     0 },
                    Package() { "PSTATE",   6,   10800000000,     0 },
                    Package() { "PSTATE",   7,   10600000000,     0 },
                    Package() { "PSTATE",   8,   10400000000,     0 },
                    Package() { "PSTATE",   9,   10200000000,     0 },
                    Package() { "PSTATE",  10,   10000000000,     0 },
                    Package() { "PSTATE",  11,   9800000000,     0 },
                    Package() { "PSTATE",  12,   9600000000,     0 },
                    Package() { "PSTATE",  13,   9400000000,     0 },
                    Package() { "PSTATE",  14,   9200000000,     0 },
                    Package() { "PSTATE",  15,   9000000000,     0 },
                    Package() { "PSTATE",  16,   8800000000,     0 },
                    Package() { "PSTATE",  17,   8600000000,     0 },
                    Package() { "PSTATE",  18,   8400000000,     0 },
                    Package() { "PSTATE",  19,   8200000000,     0 },
                    Package() { "PSTATE",  20,   8000000000,     0 },
                    Package() { "PSTATE",  21,   7800000000,     0 },
                    Package() { "PSTATE",  22,   7600000000,     0 },
                    Package() { "PSTATE",  23,   7400000000,     0 },
                    Package() { "PSTATE",  24,   7200000000,     0 },
                    Package() { "PSTATE",  25,   7000000000,     0 },
                    Package() { "PSTATE",  26,   6800000000,     0 },
                    Package() { "PSTATE",  27,   6600000000,     0 },
                    Package() { "PSTATE",  28,   6400000000,     0 },
                    Package() { "PSTATE",  29,   6200000000,     0 },
                    Package() { "PSTATE",  30,   6000000000,     0 },
                    Package() { "PSTATE",  31,   5800000000,     0 },
                    Package() { "PSTATE",  32,   5600000000,     0 },
                    Package() { "PSTATE",  33,   5400000000,     0 },
                    Package() { "PSTATE",  34,   5200000000,     0 },
                    Package() { "PSTATE",  35,   5000000000,     0 },
                    Package() { "PSTATE",  36,   4800000000,     0 },
                    Package() { "PSTATE",  37,   4600000000,     0 },
                    Package() { "PSTATE",  38,   4400000000,     0 },
                    Package() { "PSTATE",  39,   4200000000,     0 },
                    Package() { "PSTATE",  40,   4000000000,     0 },
                    Package() { "PSTATE",  41,   3800000000,     0 },
                    Package() { "PSTATE",  42,   3600000000,     0 },
                    Package() { "PSTATE",  43,   3400000000,     0 },
                    Package() { "PSTATE",  44,   3200000000,     0 },
                    Package() { "PSTATE",  45,   3000000000,     0 },
                    Package() { "PSTATE",  46,   2800000000,     0 },
                    Package() { "PSTATE",  47,   2600000000,     0 },
                    Package() { "PSTATE",  48,   2400000000,     0 },
                    Package() { "PSTATE",  49,   2200000000,     0 },
                    Package() { "PSTATE",  50,   2000000000,     0 },
                    Package() { "PSTATE",  51,   1800000000,     0 },
                    Package() { "PSTATE",  52,   1600000000,     0 },
                    Package() { "PSTATE",  53,   1400000000,     0 },
                    Package() { "PSTATE",  54,   1200000000,     0 },
                    Package() { "PSTATE",  55,   1000000000,     0 },
                    Package() { "PSTATE",  56,    800000000,     1 },
                    Package() { "PSTATE",  57,    600000000,     1 },
                    Package() { "PSTATE",  58,    400000000,     2 },
                    Package() { "PSTATE",  59,    200000000,     2 },
                    Package() { "PSTATE",  60,            0,     2 },
                },

                Package()
                {
                    "PROVIDERS",
                    1,
                    Package()
                    {
                        4,
                    },
                },
            },

            Package()
            {
                "COMPONENT",
                7,
                Buffer()
                {
                    0x28, 0xE6, 0x2B, 0xC4, 0xBC, 0xD6, 0x55, 0x47,
                    0xBF, 0xD5, 0x5A, 0xF7, 0x76, 0x79, 0x72, 0x28
                },

                "SECDISPLAY_POWER_STATES",
                "HW_BLOCK_MDP",

                Package()
                {
                    "DISPLAY",
                    "INTERNAL2",
                },

                2,
                5,

                Package() { "FSTATE",  0,    "ALL_ON",          0,           0,       2  },
                Package() { "FSTATE",  1,   "PWR_OFF",          1,           1,       1  },

                Package()
                {
                    "PSTATE_SET",
                    0,
                    "INTERNAL2_RESET",
                    "*",
                    "RESET",
                    1,
                    0,
                    0,

                    Package() { "PSTATE",   0,            1,     2 },
                },

                Package()
                {
                    "PSTATE_SET",
                    1,
                    "INTERNAL2_FOOTSWITCH_OVERRIDE",
                    "*",
                    "FOOTSWITCH_OVERRIDE",
                    2,
                    0xFFFFFFFF,
                    0,

                    Package() { "PSTATE",   0,            1,     2 },
                    Package() { "PSTATE",   1,            0,     2 },
                },

                Package()
                {
                    "PSTATE_SET",
                    2,
                    "INTERNAL2_SCAN_CONTROL",
                    "*",
                    "DISPLAY_SOURCE_SCAN_CTRL",
                    5,
                    0,
                    0,

                    Package() { "PSTATE",   0,            4,     2 },
                    Package() { "PSTATE",   1,            3,     2 },
                    Package() { "PSTATE",   2,            2,     2 },
                    Package() { "PSTATE",   3,            1,     2 },
                    Package() { "PSTATE",   4,            0,     2 },
                },

                Package()
                {
                    "PSTATE_SET",
                    3,
                    "INTERNAL2_CORE_CLOCK_CONTROL",
                    "*",
                    "CORE_CLOCK",
                    10,
                    3,
                    0,

                    Package() { "PSTATE",   0,    412500000,     0 },
                    Package() { "PSTATE",   1,    330000000,     1 },
                    Package() { "PSTATE",   2,    300000000,     1 },
                    Package() { "PSTATE",   3,    275000000,     2 },
                    Package() { "PSTATE",   4,    200000000,     2 },
                    Package() { "PSTATE",   5,    171428571,     3 },
                    Package() { "PSTATE",   6,    150000000,     3 },
                    Package() { "PSTATE",   7,    100000000,     3 },
                    Package() { "PSTATE",   8,     85714286,     3 },
                    Package() { "PSTATE",   9,            0,     3 },
                },

                Package()
                {
                    "PSTATE_SET",
                    4,
                    "INTERNAL2_EBI_BANDWIDTH",
                    "*",
                    "BANDWIDTH",
                    42,
                    33,
                    0,

                    Package() { "PSTATE",   0,   10100000000,     1 },
                    Package() { "PSTATE",   1,   9700000000,     1 },
                    Package() { "PSTATE",   2,   9300000000,     1 },
                    Package() { "PSTATE",   3,   8900000000,     1 },
                    Package() { "PSTATE",   4,   8500000000,     1 },
                    Package() { "PSTATE",   5,   8100000000,     1 },
                    Package() { "PSTATE",   6,   7700000000,     1 },
                    Package() { "PSTATE",   7,   7300000000,     1 },
                    Package() { "PSTATE",   8,   6900000000,     1 },
                    Package() { "PSTATE",   9,   6500000000,     1 },
                    Package() { "PSTATE",  10,   6100000000,     1 },
                    Package() { "PSTATE",  11,   5700000000,     1 },
                    Package() { "PSTATE",  12,   5300000000,     2 },
                    Package() { "PSTATE",  13,   4900000000,     2 },
                    Package() { "PSTATE",  14,   4500000000,     2 },
                    Package() { "PSTATE",  15,   4100000000,     2 },
                    Package() { "PSTATE",  16,   3700000000,     2 },
                    Package() { "PSTATE",  17,   3300000000,     2 },
                    Package() { "PSTATE",  18,   2900000000,     2 },
                    Package() { "PSTATE",  19,   2500000000,     2 },
                    Package() { "PSTATE",  20,   2400000000,     2 },
                    Package() { "PSTATE",  21,   2300000000,     2 },
                    Package() { "PSTATE",  22,   2200000000,     2 },
                    Package() { "PSTATE",  23,   2100000000,     2 },
                    Package() { "PSTATE",  24,   2000000000,     2 },
                    Package() { "PSTATE",  25,   1900000000,     2 },
                    Package() { "PSTATE",  26,   1800000000,     2 },
                    Package() { "PSTATE",  27,   1700000000,     2 },
                    Package() { "PSTATE",  28,   1600000000,     2 },
                    Package() { "PSTATE",  29,   1500000000,     2 },
                    Package() { "PSTATE",  30,   1400000000,     2 },
                    Package() { "PSTATE",  31,   1300000000,     2 },
                    Package() { "PSTATE",  32,   1200000000,     2 },
                    Package() { "PSTATE",  33,   1100000000,     2 },
                    Package() { "PSTATE",  34,   1000000000,     2 },
                    Package() { "PSTATE",  35,    900000000,     2 },
                    Package() { "PSTATE",  36,    800000000,     2 },
                    Package() { "PSTATE",  37,    700000000,     2 },
                    Package() { "PSTATE",  38,    600000000,     2 },
                    Package() { "PSTATE",  39,    500000000,     2 },
                    Package() { "PSTATE",  40,    400000000,     2 },
                    Package() { "PSTATE",  41,            0,     2 },
                },

            },

            Package()
            {
                "COMPONENT",
                8,
                Buffer()
                {
                    0x77, 0x48, 0x13, 0x1A, 0x15, 0xA1, 0xB8, 0x49,
                    0xBD, 0xA1, 0x38, 0x2B, 0x78, 0xBB, 0xA6, 0x2D
                },

                "HDMI_POWER_STATES",
                "HW_BLOCK_MDP",

                Package()
                {
                    "DISPLAY",
                    "EXTERNAL1",
                },

                2,
                4,

                Package() { "FSTATE",  0,    "ALL_ON",          0,           0,       2  },
                Package() { "FSTATE",  1,   "PWR_OFF",          1,           1,       1  },

                Package()
                {
                    "PSTATE_SET",
                    0,
                    "EXTERNAL1_RESET",
                    "*",
                    "RESET",
                    1,
                    0,
                    0,

                    Package() { "PSTATE",   0,            1,     2 },
                },

                Package()
                {
                    "PSTATE_SET",
                    1,
                    "EXTERNAL1_FOOTSWITCH_OVERRIDE",
                    "*",
                    "FOOTSWITCH_OVERRIDE",
                    2,
                    0xFFFFFFFF,
                    0,

                    Package() { "PSTATE",   0,            1,     2 },
                    Package() { "PSTATE",   1,            0,     2 },
                },

                Package()
                {
                    "PSTATE_SET",
                    2,
                    "EXTERNAL1_CORE_CLOCK_CONTROL",
                    "*",
                    "CORE_CLOCK",
                    10,
                    3,
                    0,

                    Package() { "PSTATE",   0,    412500000,     0 },
                    Package() { "PSTATE",   1,    330000000,     1 },
                    Package() { "PSTATE",   2,    300000000,     1 },
                    Package() { "PSTATE",   3,    275000000,     2 },
                    Package() { "PSTATE",   4,    200000000,     2 },
                    Package() { "PSTATE",   5,    171428571,     3 },
                    Package() { "PSTATE",   6,    150000000,     3 },
                    Package() { "PSTATE",   7,    100000000,     3 },
                    Package() { "PSTATE",   8,     85714286,     3 },
                    Package() { "PSTATE",   9,            0,     3 },
                },

                Package()
                {
                    "PSTATE_SET",
                    3,
                    "EXTERNAL1_EBI_BANDWIDTH",
                    "*",
                    "BANDWIDTH",
                    42,
                    33,
                    0,

                    Package() { "PSTATE",   0,   10100000000,     1 },
                    Package() { "PSTATE",   1,   9700000000,     1 },
                    Package() { "PSTATE",   2,   9300000000,     1 },
                    Package() { "PSTATE",   3,   8900000000,     1 },
                    Package() { "PSTATE",   4,   8500000000,     1 },
                    Package() { "PSTATE",   5,   8100000000,     1 },
                    Package() { "PSTATE",   6,   7700000000,     1 },
                    Package() { "PSTATE",   7,   7300000000,     1 },
                    Package() { "PSTATE",   8,   6900000000,     1 },
                    Package() { "PSTATE",   9,   6500000000,     1 },
                    Package() { "PSTATE",  10,   6100000000,     1 },
                    Package() { "PSTATE",  11,   5700000000,     1 },
                    Package() { "PSTATE",  12,   5300000000,     2 },
                    Package() { "PSTATE",  13,   4900000000,     2 },
                    Package() { "PSTATE",  14,   4500000000,     2 },
                    Package() { "PSTATE",  15,   4100000000,     2 },
                    Package() { "PSTATE",  16,   3700000000,     2 },
                    Package() { "PSTATE",  17,   3300000000,     2 },
                    Package() { "PSTATE",  18,   2900000000,     2 },
                    Package() { "PSTATE",  19,   2500000000,     2 },
                    Package() { "PSTATE",  20,   2400000000,     2 },
                    Package() { "PSTATE",  21,   2300000000,     2 },
                    Package() { "PSTATE",  22,   2200000000,     2 },
                    Package() { "PSTATE",  23,   2100000000,     2 },
                    Package() { "PSTATE",  24,   2000000000,     2 },
                    Package() { "PSTATE",  25,   1900000000,     2 },
                    Package() { "PSTATE",  26,   1800000000,     2 },
                    Package() { "PSTATE",  27,   1700000000,     2 },
                    Package() { "PSTATE",  28,   1600000000,     2 },
                    Package() { "PSTATE",  29,   1500000000,     2 },
                    Package() { "PSTATE",  30,   1400000000,     2 },
                    Package() { "PSTATE",  31,   1300000000,     2 },
                    Package() { "PSTATE",  32,   1200000000,     2 },
                    Package() { "PSTATE",  33,   1100000000,     2 },
                    Package() { "PSTATE",  34,   1000000000,     2 },
                    Package() { "PSTATE",  35,    900000000,     2 },
                    Package() { "PSTATE",  36,    800000000,     2 },
                    Package() { "PSTATE",  37,    700000000,     2 },
                    Package() { "PSTATE",  38,    600000000,     2 },
                    Package() { "PSTATE",  39,    500000000,     2 },
                    Package() { "PSTATE",  40,    400000000,     2 },
                    Package() { "PSTATE",  41,            0,     2 },
                },

                Package()
                {
                    "PROVIDERS",
                    1,
                    Package()
                    {
                        9,
                    },
                },
            },

            Package()
            {
                "COMPONENT",
                9,
                Buffer()
                {
                    0x49, 0xF0, 0xEF, 0x2F, 0xC7, 0xF0, 0xFD, 0x46,
                    0xA9, 0xD8, 0x6C, 0xF7, 0x0E, 0x83, 0xEC, 0x9B
                },

                "HDMI_HOTPLUG_DETECT",
                "HW_BLOCK_NONE",

                Package()
                {
                    "UNMANAGED",
                },

                2,
                0,

                Package() { "FSTATE",  0,    "ALL_ON",          0,           0,       2  },
                Package() { "FSTATE",  1,   "PWR_OFF",          1,           1,       1  },

            },

            Package()
            {
                "COMPONENT",
                10,
                Buffer()
                {
                    0xDF, 0x0B, 0xD4, 0x8D, 0xBD, 0x6F, 0xED, 0x45,
                    0x85, 0x38, 0x71, 0x1D, 0x43, 0x4B, 0x6B, 0xA1
                },

                "ALWAYS_ACTIVE_WP",
                "HW_BLOCK_NONE",

                Package()
                {
                    "UNMANAGED",
                },

                1,
                0,

                Package() { "FSTATE",  0,    "ALL_ON",          0,           0,       1  },

            },
        })

        Name (P001,

            Package()
            {
                "PSTATE_SET",
                2,
                "GRAPHICS_FREQ_CONTROL",
                "*",
                "CORE_CLOCK",
                7,
                3,
                2,

                Package() { "PSTATE",   0,    650000000,     0,    Package() { "GPU", 100, } },
                Package() { "PSTATE",   1,    504000000,     1,    Package() { "GPU",  78, } },
                Package() { "PSTATE",   2,    403000000,     1,    Package() { "GPU",  62, } },
                Package() { "PSTATE",   3,    332000000,     2,    Package() { "GPU",  51, } },
                Package() { "PSTATE",   4,    251000000,     3,    Package() { "GPU",  38, } },
                Package() { "PSTATE",   5,    171000000,     4,    Package() { "GPU",   0, } },
                Package() { "PSTATE",   6,            0,     5,    Package() { "GPU",   0, } },
            }
        )

        Name (P002,

            Package()
            {
                "PSTATE_SET",
                2,
                "GRAPHICS_FREQ_CONTROL",
                "*",
                "CORE_CLOCK",
                8,
                4,
                2,

                Package() { "PSTATE",   0,    670000000,     1,    Package() { "GPU", 100, } },
                Package() { "PSTATE",   1,    596000000,     2,    Package() { "GPU",  89, } },
                Package() { "PSTATE",   2,    515000000,     3,    Package() { "GPU",  77, } },
                Package() { "PSTATE",   3,    414000000,     4,    Package() { "GPU",  61, } },
                Package() { "PSTATE",   4,    342000000,     5,    Package() { "GPU",  51, } },
                Package() { "PSTATE",   5,    257000000,     6,    Package() { "GPU",  39, } },
                Package() { "PSTATE",   6,    180000000,     7,    Package() { "GPU",   0, } },
                Package() { "PSTATE",   7,            0,     8,    Package() { "GPU",   0, } },
            }
        )

        Name (P003,

            Package()
            {
                "PSTATE_SET",
                3,
                "GRAPHICS_BW_CONTROL",
                "*",
                "BANDWIDTH",
                13,
                5,
                1,

                Package() { "PSTATE",   0,   14438400000,     0,    Package() { "GPU", 100, } },
                Package() { "PSTATE",   1,   12441600000,     1,    Package() { "GPU",  85, } },
                Package() { "PSTATE",   2,   10368000000,     1,    Package() { "GPU",  74, } },
                Package() { "PSTATE",   3,   8140800000,     1,    Package() { "GPU",  62, } },
                Package() { "PSTATE",   4,   6144000000,     1,    Package() { "GPU",  54, } },
                Package() { "PSTATE",   5,   5452800000,     2,    Package() { "GPU",  47, } },
                Package() { "PSTATE",   6,   4377600000,     2,    Package() { "GPU",  38, } },
                Package() { "PSTATE",   7,   3302400000,     2,    Package() { "GPU",  32, } },
                Package() { "PSTATE",   8,   2400000000,     2,    Package() { "GPU",  28, } },
                Package() { "PSTATE",   9,   1600000000,     3,    Package() { "GPU",  24, } },
                Package() { "PSTATE",  10,   1200000000,     3,    Package() { "GPU",  20, } },
                Package() { "PSTATE",  11,    800000000,     3,    Package() { "GPU",  15, } },
                Package() { "PSTATE",  12,            0,     3,    Package() { "GPU",   0, } },
            }
        )

        Name (P004,

            Package()
            {
                "PSTATE_SET",
                3,
                "GRAPHICS_BW_CONTROL",
                "*",
                "BANDWIDTH",
                13,
                5,
                1,

                Package() { "PSTATE",   0,   14438400000,     0,    Package() { "GPU", 100, } },
                Package() { "PSTATE",   1,   12441600000,     1,    Package() { "GPU",  85, } },
                Package() { "PSTATE",   2,   10368000000,     1,    Package() { "GPU",  74, } },
                Package() { "PSTATE",   3,   8140800000,     1,    Package() { "GPU",  62, } },
                Package() { "PSTATE",   4,   6144000000,     1,    Package() { "GPU",  54, } },
                Package() { "PSTATE",   5,   5452800000,     2,    Package() { "GPU",  47, } },
                Package() { "PSTATE",   6,   4377600000,     2,    Package() { "GPU",  38, } },
                Package() { "PSTATE",   7,   3302400000,     2,    Package() { "GPU",  32, } },
                Package() { "PSTATE",   8,   2400000000,     2,    Package() { "GPU",  28, } },
                Package() { "PSTATE",   9,   1600000000,     3,    Package() { "GPU",  24, } },
                Package() { "PSTATE",  10,   1200000000,     3,    Package() { "GPU",  20, } },
                Package() { "PSTATE",  11,    800000000,     3,    Package() { "GPU",  15, } },
                Package() { "PSTATE",  12,            0,     3,    Package() { "GPU",   0, } },
            }
        )

        If (LLess(\_SB.SIDV,0x00020000))
        {

            Store(P001, Index(DeRefOf(Index(RBUF, 4)), 12))
        }
        Else
        {

            Store(P002, Index(DeRefOf(Index(RBUF, 4)), 12))
        }

        If (LLess(\_SB.SIDV,0x00020000))
        {

            Store(P003, Index(DeRefOf(Index(RBUF, 4)), 13))
        }
        Else
        {

            Store(P004, Index(DeRefOf(Index(RBUF, 4)), 13))
        }

        Return (RBUF)
    }

    Include("display.asl")

    Include("display2.asl")

    Include("displayext.asl")

    NAME(_DOD, Package()
    {
        0x00024321,
    })

    Device (AVS0)
    {

        Name(_ADR, 0x00024321)

        Method (_CRS, 0x0, NotSerialized)
        {
            Name (RBUF, ResourceTemplate ()
            {
            })
            Return (RBUF)
        }

        Name (_DEP, Package(0x2)
        {
             \_SB_.MMU1,
             \_SB_.VFE0
        })
    }

    Method (CHDV)
    {
        Name (CHIF, Package()
        {
            1,
            Package()
            {
                "CHILDDEV",
                0,
                0x24321,
                "QCOM_AVStream_8998",
                0,
                "Qualcomm Camera AVStream Mini Driver",

                Package()
                {
                    "COMPATIBLEIDS",
                    2,
                    "VEN_QCOM&DEV__AVSTREAM",
                    "QCOM_AVSTREAM",
                },
            },
        })
        Return (CHIF)
    }

    Method (REGR)
    {
        Name (RBUF, Package()
        {
            Package()
            {
                "ForceMaxPerf",
                0,
            },
            Package()
            {
                "ForceStablePowerSettings",
                0,
            },
            Package()
            {
                "ForceActive",
                0,
            },
            Package()
            {
                "PreventPowerCollapse",
                0,
            },
            Package()
            {
                "DisableThermalMitigation",
                0,
            },
            Package()
            {
                "DisableTzMDSSRestore",
                1,
            },
            Package()
            {
                "UseLowPTForGfxPerProcess",
                1,
            },
            Package()
            {
                "DisableCDI",
                0,
            },
            Package()
            {
                "GPU64bAddrEnabled",
                1,
            },
            Package()
            {
                "MaxPreemptionOffsets",
                128,
            },
            Package()
            {
                "MaxRequiredDmaQueueEntry",
                8,
            },
            Package()
            {
                "SupportsSecureInAperture",
                1,
            },
            Package()
            {
                "ZeroFlagSupportInPTE",
                1,
            },
            Package()
            {
                "SecureCarveoutSize",
                79691776,
            },
            Package()
            {
                "SupportsCacheCoherency",
                1,
            },
            Package()
            {
                "GRAPHICS",
                Package()
                {
                    "DCVS",
                    Package()
                    {
                        "Enable",
                        1,
                    },
                    Package()
                    {
                        "IncreaseFilterBw",
                        131072,
                    },
                    Package()
                    {
                        "DecreaseFilterBw",
                        13107,
                    },
                    Package()
                    {
                        "TargetBusyPct",
                        85,
                    },
                    Package()
                    {
                        "SampleRate",
                        60,
                    },
                    Package()
                    {
                        "TargetBusyPctOffscreen",
                        75,
                    },
                    Package()
                    {
                        "SampleRateOffscreen",
                        20,
                    },
                    Package()
                    {
                        "GpuResetValue",
                        290000000,
                    },
                    Package()
                    {
                        "BusResetValue",
                        2300,
                    },
                },
                Package()
                {
                    "A5x",
                    Package()
                    {
                        "DisableSpCollapse",
                        0,
                    },
                    Package()
                    {
                        "DisableRbCcuCollapse",
                        0,
                    },
                    Package()
                    {
                        "DisableDCS",
                        0,
                    },
                    Package()
                    {
                        "DisableICG",
                        0,
                    },
                    Package()
                    {
                        "DisableGpmuCG",
                        0,
                    },
                    Package()
                    {
                        "EnableFallbackToDisableSecureMode",
                        0,
                    },
                },
            },
            Package()
            {
                "VIDEO",
                Package()
                {
                    "ForceActive",
                    0,
                },
                Package()
                {
                    "PreventPowerCollapse",
                    0,
                },
            },
            Package()
            {
                "VIDEO_ENCODER",
                Package()
                {
                    "ForceActive",
                    0,
                },
                Package()
                {
                    "PreventPowerCollapse",
                    0,
                },
            },
            Package()
            {
                "DISPLAY",
                Package()
                {
                    "DisableMiracast",
                    1,
                },
                Package()
                {
                    "EnableOEMDriverDependency",
                    0,
                },
                Package()
                {
                    "EnableBridgeDriverDependency",
                    0,
                },
                Package()
                {
                    "DisableRotator",
                    0,
                },
                Package()
                {
                    "DisableMDPBLT",
                    1,
                },
            },
        })

        Return (RBUF)
    }
}
