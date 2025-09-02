

Scope(\_SB.PEP0)
{
    Method(QDMD){
        Return(QDSC)
    }

    Name(QDSC,
    Package()
    {
        Package()
        {
            "DEVICE",
            "\\_SB.QDSS",
            Package()
            {
                "COMPONENT",
                0x0,
                Package()
                {
                    "FSTATE",
                    0x0,
                },
                Package()
                {
                    "FSTATE",
                    0x1,
                    Package() {"PSTATE_ADJUST", Package() {0, 0},},
                },
                Package()
                {
                    "PSTATE_SET",
                    0x0,

                    Package()
                    {
                        "PSTATE",
                        0x0,
                        package() {"REQUIRED_RESOURCE", package() {1, "/clk/qdss", 0},},
                    },

                    Package()
                    {
                        "PSTATE",
                        0x1,
                        package() {"REQUIRED_RESOURCE", package() {1, "/clk/qdss", 1},},
                    },

                    Package()
                    {
                        "PSTATE",
                        0x2,
                        package() {"REQUIRED_RESOURCE", package() {1, "/clk/qdss", 2},},
                    },

                    Package()
                    {
                        "PSTATE",
                        0x3,
                        package() {"REQUIRED_RESOURCE", package() {1, "/clk/qdss", 3},},
                    },
                },
                Package()
                {
                    "PSTATE_SET",
                    0x1,

                    package()
                    {
                        "PSTATE",
                        0x0,
                        package() {"TLMMPORT", package() {0x98018, 0x0001, 0x0001},},
                        package() {"TLMMPORT", package() {0x99000, 0x016d, 0x016d},},

                        package() {"TLMMPORT", package() {0x16000, 0x01CC, 0x01CC},},
                        package() {"TLMMPORT", package() {0x1E000, 0x01CC, 0x01CC},},
                        package() {"TLMMPORT", package() {0x0D000, 0x01CC, 0x01CC},},
                        package() {"TLMMPORT", package() {0x0E000, 0x01CC, 0x01CC},},
                        package() {"TLMMPORT", package() {0x0F000, 0x01C8, 0x01C8},},
                        package() {"TLMMPORT", package() {0x10000, 0x01C8, 0x01C8},},
                        package() {"TLMMPORT", package() {0x11000, 0x01C8, 0x01C8},},
                        package() {"TLMMPORT", package() {0x12000, 0x01CC, 0x01CC},},
                        package() {"TLMMPORT", package() {0x13000, 0x01CC, 0x01CC},},
                        package() {"TLMMPORT", package() {0x14000, 0x01C8, 0x01C8},},
                        package() {"TLMMPORT", package() {0x15000, 0x01CC, 0x01CC},},
                        package() {"TLMMPORT", package() {0x17000, 0x01CC, 0x01CC},},
                        package() {"TLMMPORT", package() {0x18000, 0x01D4, 0x01D4},},
                        package() {"TLMMPORT", package() {0x19000, 0x01D4, 0x01D4},},
                        package() {"TLMMPORT", package() {0x1A000, 0x01C8, 0x01C8},},
                        package() {"TLMMPORT", package() {0x1B000, 0x01C8, 0x01C8},},
                        package() {"TLMMPORT", package() {0x1C000, 0x01C8, 0x01C8},},
                        package() {"TLMMPORT", package() {0x1D000, 0x01CC, 0x01CC},},

                        package() {"TLMMPORT", package() {0x7C000, 0x01C8, 0x01C8},},
                        package() {"TLMMPORT", package() {0x7B000, 0x01C8, 0x01C8},},
                        package() {"TLMMPORT", package() {0x75000, 0x01C8, 0x01C8},},
                        package() {"TLMMPORT", package() {0x76000, 0x01CC, 0x01CC},},
                        package() {"TLMMPORT", package() {0x77000, 0x01C8, 0x01C8},},
                        package() {"TLMMPORT", package() {0x78000, 0x01C8, 0x01C8},},
                        package() {"TLMMPORT", package() {0x79000, 0x01C8, 0x01C8},},
                        package() {"TLMMPORT", package() {0x7A000, 0x01C8, 0x01C8},},
                        package() {"TLMMPORT", package() {0x29000, 0x01D4, 0x01D4},},
                        package() {"TLMMPORT", package() {0x2A000, 0x01D4, 0x01D4},},
                        package() {"TLMMPORT", package() {0x4B000, 0x01CC, 0x01CC},},
                        package() {"TLMMPORT", package() {0x4C000, 0x01CC, 0x01CC},},
                        package() {"TLMMPORT", package() {0x4D000, 0x01CC, 0x01CC},},
                        package() {"TLMMPORT", package() {0x4F000, 0x01CC, 0x01CC},},
                        package() {"TLMMPORT", package() {0x50000, 0x01CC, 0x01CC},},
                        package() {"TLMMPORT", package() {0x5D000, 0x01D0, 0x01D0},},
                        package() {"TLMMPORT", package() {0x2B000, 0x01D4, 0x01D4},},
                        package() {"TLMMPORT", package() {0x2C000, 0x01D4, 0x01D4},},
                    },

                    package()
                    {
                        "PSTATE",
                        0x1,
                        package() {"TLMMPORT", package() {0x98018, 0x0001, 0x0},},
                        package() {"TLMMPORT", package() {0x99000, 0x016d, 0x0},},

                        package() {"TLMMPORT", package() {0x16000, 0x01CC, 0x0},},
                        package() {"TLMMPORT", package() {0x1E000, 0x01CC, 0x0},},
                        package() {"TLMMPORT", package() {0x0D000, 0x01CC, 0x0},},
                        package() {"TLMMPORT", package() {0x0E000, 0x01CC, 0x0},},
                        package() {"TLMMPORT", package() {0x0F000, 0x01C8, 0x0},},
                        package() {"TLMMPORT", package() {0x10000, 0x01C8, 0x0},},
                        package() {"TLMMPORT", package() {0x11000, 0x01C8, 0x0},},
                        package() {"TLMMPORT", package() {0x12000, 0x01CC, 0x0},},
                        package() {"TLMMPORT", package() {0x13000, 0x01CC, 0x0},},
                        package() {"TLMMPORT", package() {0x14000, 0x01C8, 0x0},},
                        package() {"TLMMPORT", package() {0x15000, 0x01CC, 0x0},},
                        package() {"TLMMPORT", package() {0x17000, 0x01CC, 0x0},},
                        package() {"TLMMPORT", package() {0x18000, 0x01D4, 0x0},},
                        package() {"TLMMPORT", package() {0x19000, 0x01D4, 0x0},},
                        package() {"TLMMPORT", package() {0x1A000, 0x01C8, 0x0},},
                        package() {"TLMMPORT", package() {0x1B000, 0x01C8, 0x0},},
                        package() {"TLMMPORT", package() {0x1C000, 0x01C8, 0x0},},
                        package() {"TLMMPORT", package() {0x1D000, 0x01CC, 0x0},},

                        package() {"TLMMPORT", package() {0x7C000, 0x01C8, 0x0},},
                        package() {"TLMMPORT", package() {0x7B000, 0x01C8, 0x0},},
                        package() {"TLMMPORT", package() {0x75000, 0x01C8, 0x0},},
                        package() {"TLMMPORT", package() {0x76000, 0x01CC, 0x0},},
                        package() {"TLMMPORT", package() {0x77000, 0x01C8, 0x0},},
                        package() {"TLMMPORT", package() {0x78000, 0x01C8, 0x0},},
                        package() {"TLMMPORT", package() {0x79000, 0x01C8, 0x0},},
                        package() {"TLMMPORT", package() {0x7A000, 0x01C8, 0x0},},
                        package() {"TLMMPORT", package() {0x29000, 0x01D4, 0x0},},
                        package() {"TLMMPORT", package() {0x2A000, 0x01D4, 0x0},},
                        package() {"TLMMPORT", package() {0x4B000, 0x01CC, 0x0},},
                        package() {"TLMMPORT", package() {0x4C000, 0x01CC, 0x0},},
                        package() {"TLMMPORT", package() {0x4D000, 0x01CC, 0x0},},
                        package() {"TLMMPORT", package() {0x4F000, 0x01CC, 0x0},},
                        package() {"TLMMPORT", package() {0x50000, 0x01CC, 0x0},},
                        package() {"TLMMPORT", package() {0x5D000, 0x01D0, 0x0},},
                        package() {"TLMMPORT", package() {0x2B000, 0x01D4, 0x0},},
                        package() {"TLMMPORT", package() {0x2C000, 0x01D4, 0x0},},
                    },

                    package()
                    {
                        "PSTATE",
                        0x2,
                        package() {"TLMMPORT", package() {0x99000, 0x016d, 0x016d},},
                        package() {"TLMMPORT", package() {0x98018, 0x0001, 0x0001},},
                        package()
                        {
                            "PMICVREGVOTE",
                            package()
                            {
                                "PPP_RESOURCE_ID_LDO21_A",
                                1,
                                2960000,
                                800000,
                                1,
                                0,
                                1,
                                0,
                                0,
                                0,
                            },
                        },
                        package()
                        {
                            "PMICVREGVOTE",
                            package()
                            {
                                "PPP_RESOURCE_ID_LDO13_A",
                                1,
                                2960000,
                                22000,
                                1,
                                0,
                                1,
                                0,
                                0,
                                0,
                            },
                        },
                    },

                    package()
                    {
                        "PSTATE",
                        0x3,
                        package() {"TLMMPORT", package() {0x99000, 0x016d, 0x0},},
                        package() {"TLMMPORT", package() {0x98018, 0x0001, 0x0},},
                        package()
                        {
                            "PMICVREGVOTE",
                            package()
                            {
                                "PPP_RESOURCE_ID_LDO21_A",
                                1,
                                0,
                                0,
                                0,
                                0,
                                0,
                                0,
                                0,
                                0,
                            },
                        },
                        package()
                        {
                            "PMICVREGVOTE",
                            package()
                            {
                                "PPP_RESOURCE_ID_LDO13_A",
                                1,
                                0,
                                0,
                                0,
                                0,
                                0,
                                0,
                                0,
                                0,
                            },
                        },
                    },
                },

                Package()
                {
                    "PSTATE_SET",
                    0x2,

                    package()
                    {
                        "PSTATE",
                        0x0,
                        package() {"REQUIRED_RESOURCE", package() {1, "/clk/qdss", 1},},
                    },

                    package()
                    {
                        "PSTATE",
                        0x1,
                        package() {"REQUIRED_RESOURCE", package() {1, "/clk/qdss", 0},},
                    },
                },

                Package()
                {
                    "PSTATE_SET",
                    0x3,

                    package()
                    {
                        "PSTATE",
                        0x0,
                        package() {"TLMMPORT", package() {0x31000, 0x07FF, 0x01D4},},
                    },
                },
            },
        },
    })
}
