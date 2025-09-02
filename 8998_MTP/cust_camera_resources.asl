

Scope(\_SB_.PEP0)
{

    Method(CPMD)
    {
        Return(CPCC)
    }

    Method(CPMX)
    {
        Return (CPXC)
    }

    Name(CPCC, Package()
    {

        Package()
        {
            "DEVICE",
            "\\_SB.JPGE",
            Package()
            {
                "COMPONENT",
                0x0,
                Package()
                {
                    "FSTATE",
                    0x0,

                    Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},
                    Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              40000    }},

                    Package(){ "FOOTSWITCH", Package(){ "VDD_CAMSS_TOP",          1}},

                    package() { "CLOCK",  package() { "mmss_camss_jpeg0_clk",             9,     18 } },
                    package() { "CLOCK",  package() { "mmss_camss_jpeg0_clk",             9,     20 } },
                    package() { "CLOCK",  package() { "mmss_camss_jpeg_axi_clk",          9,     18 } },
                    package() { "CLOCK",  package() { "mmss_camss_jpeg_axi_clk",          9,     20 } },

                    Package() { "PSTATE_ADJUST",     package() { 1, 2 }},

                    package() { "CLOCK", package() { "mmss_camss_ahb_clk",           1,         0, 1,}},
                    package() { "CLOCK", package() { "mmss_camss_top_ahb_clk",       1,         0, 1,}},
                    package() { "CLOCK", package() { "mmss_camss_jpeg0_clk",         1,         0, 1,}},
                    package() { "CLOCK", package() { "mmss_camss_jpeg_ahb_clk",      1,         0, 1,}},
                    package() { "CLOCK", package() { "mmss_camss_jpeg_axi_clk",      1,         0, 1,}},

                    package() { "PSTATE_ADJUST", Package () { 0, 2 }},

                },

                Package()
                {
                    "FSTATE",
                    0x1,
                    package() { "CLOCK", package() { "mmss_camss_ahb_clk",       2,} },
                    package() { "CLOCK", package() { "mmss_camss_top_ahb_clk",   2,} },
                    package() { "CLOCK", package() { "mmss_camss_jpeg0_clk",     2,} },
                    package() { "CLOCK", package() { "mmss_camss_jpeg_ahb_clk",  2,} },
                    package() { "CLOCK", package() { "mmss_camss_jpeg_axi_clk",  2,} },

                    package() { "PSTATE_ADJUST",     package() { 1, 21 }},

                    package() { "CLOCK",  package() { "mmss_camss_jpeg_axi_clk",          9,     21 } },
                    package() { "CLOCK",  package() { "mmss_camss_jpeg_axi_clk",          9,     19 } },
                    package() { "CLOCK",  package() { "mmss_camss_jpeg0_clk",             9,     21 } },
                    package() { "CLOCK",  package() { "mmss_camss_jpeg0_clk",             9,     19 } },

                    Package(){ "FOOTSWITCH", Package(){ "VDD_CAMSS_TOP",          2}},
                    Package() { "REQUIRED_RESOURCE", Package() { 1, "/clk/mmnoc_ahb", 0}},
                    Package() { "REQUIRED_RESOURCE", Package() { 1, "/clk/mmnoc_axi", 0}},
                },

                Package()
                {
                    "PSTATE_SET",
                    0,

                    Package()
                    {
                        "PSTATE",
                        0,
                        Package(){ "CLOCK", Package(){ "mmss_camss_jpeg0_clk",                   3,       480000000,       3,     }},
                    },

                    Package()
                    {
                        "PSTATE",
                        1,
                        Package(){ "CLOCK", Package(){ "mmss_camss_jpeg0_clk",                   3,       320000000,       3,     }},
                    },

                    Package()
                    {
                        "PSTATE",
                        2,
                        Package(){ "CLOCK", Package(){ "mmss_camss_jpeg0_clk",                   3,       150000000,       3,     }},
                    },

                    Package()
                    {
                        "PSTATE",
                        3,
                        Package(){ "CLOCK", Package(){ "mmss_camss_jpeg0_clk",                   3,        75000000,       3,     }},
                    },
                },

                Package()
                {
                    "PSTATE_SET",
                    1,
                    Package()
                    {
                        "PSTATE",
                        0,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     4000000000,   4000000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        1,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     3500000000,   3500000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        2,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     3300000000,   3300000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        3,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     3100000000,   3100000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        4,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     2900000000,   2900000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        5,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     2700000000,   2700000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        6,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     2500000000,   2500000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        7,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     2300000000,   2300000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        8,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     2100000000,   2100000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        9,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     1900000000,   1900000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        10,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     1700000000,   1700000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        11,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     1500000000,   1500000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        12,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     1300000000,   1300000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        13,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     1100000000,  1100000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        14,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     900000000,   900000000} },
                    },
                    Package()
                    {
                        "PSTATE",
                        15,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     700000000,   700000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        16,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     500000000,   500000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        17,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     400000000,   400000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        18,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     300000000,   300000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        19,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     200000000,   200000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        20,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     100000000,   100000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        21,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     0,   0 } },
                    },
                },
            },

            Package()
            {
                "COMPONENT",
                0x1,
                Package()
                {
                    "FSTATE",
                    0x0,

                    Package(){ "FOOTSWITCH", Package(){ "VDD_CAMSS_TOP",          1}},

                    package() { "CLOCK",  package() { "mmss_camss_jpeg0_clk",          9,     18 } },
                    package() { "CLOCK",  package() { "mmss_camss_jpeg0_clk",          9,     20 } },

                    Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},
                    Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              40000    }},

                    Package() { "PSTATE_ADJUST",     package() { 1, 2 }},

                    package() { "CLOCK", package() { "mmss_camss_ahb_clk",           1, 0, 1,} },
                    package() { "CLOCK", package() { "mmss_camss_top_ahb_clk",       1, 0, 1, }},
                    package() { "CLOCK", package() { "mmss_camss_jpeg0_clk",         1, 0, 1, }},
                    package() { "CLOCK", package() { "mmss_camss_jpeg_ahb_clk",      1, 0, 1, }},
                    package() { "CLOCK", package() { "mmss_camss_jpeg_axi_clk",      1, 0, 1,}},

                    package() { "PSTATE_ADJUST", Package () { 0, 2 }},
                },

                Package()
                {
                    "FSTATE",
                    0x1,
                    package() { "CLOCK", package() { "mmss_camss_ahb_clk",       2,}     },
                    package() { "CLOCK", package() { "mmss_camss_top_ahb_clk",   2,}     },
                    package() { "CLOCK", package() { "mmss_camss_jpeg0_clk",     2,}     },
                    package() { "CLOCK", package() { "mmss_camss_jpeg_ahb_clk",  2,}     },
                    package() { "CLOCK", package() { "mmss_camss_jpeg_axi_clk",  2,}     },

                    package() { "PSTATE_ADJUST",     package() { 1, 3 }},

                    package() { "CLOCK",  package() { "mmss_camss_jpeg0_clk",         9,     21 } },
                    package() { "CLOCK",  package() { "mmss_camss_jpeg0_clk",         9,     19 } },

                    Package(){ "FOOTSWITCH", Package(){ "VDD_CAMSS_TOP",          2}},
                    Package() { "REQUIRED_RESOURCE", Package() { 1, "/clk/mmnoc_ahb", 0}},
                    Package() { "REQUIRED_RESOURCE", Package() { 1, "/clk/mmnoc_axi", 0}},
                },

                Package()
                {
                    "PSTATE_SET",
                    0,

                    Package()
                    {
                        "PSTATE",
                        0,
                        Package(){ "CLOCK", Package(){ "mmss_camss_jpeg0_clk",                3,       480000000,       3,     }},
                    },

                    Package()
                    {
                        "PSTATE",
                        1,
                        Package(){ "CLOCK", Package(){ "mmss_camss_jpeg0_clk",                3,       320000000,       3,     }},
                    },

                    Package()
                    {
                        "PSTATE",
                        2,
                        Package(){ "CLOCK", Package(){ "mmss_camss_jpeg0_clk",                3,        75000000,       3,     }},
                    },
                },

                Package()
                {
                    "PSTATE_SET",
                    1,

                    Package()
                    {
                        "PSTATE",
                        0,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_JPEG",          "ICBID_SLAVE_EBI1",     930000000, 930000000 } },
                    },

                    Package()
                    {
                        "PSTATE",
                        1,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_JPEG",          "ICBID_SLAVE_EBI1",     640000000, 640000000 } },
                    },

                    Package()
                    {
                        "PSTATE",
                        2,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_JPEG",          "ICBID_SLAVE_EBI1",     128000000, 128000000 } },
                    },

                    Package()
                    {
                        "PSTATE",
                        3,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_JPEG",          "ICBID_SLAVE_EBI1",     000000000, 000000000 } },
                    },
                },
            },
        },

        Package()
        {
            "DEVICE",
            "\\_SB.CAMP",
            Package()
            {
                "COMPONENT",
                0x0,
                Package()
                {
                    "FSTATE",
                    0x0,

                    Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},
                    Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              40000    }},
                    Package(){ "FOOTSWITCH", Package(){ "VDD_CAMSS_TOP",          1}},

                    package(){ "CLOCK", package(){ "mmss_camss_ahb_clk",        1,         0,              1,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_top_ahb_clk",    1,         0,              1,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_cci_ahb_clk",    1,         0,              1,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_cci_clk",     1,     0, 1,}},
                    Package(){"PSTATE_ADJUST", Package () { 0, 0 }},

                    package(){ "TLMMGPIO",  package(){     17,      1,     1,      1,     3,     0,},    },
                    package(){ "TLMMGPIO",  package(){     18,      1,     1,      1,     3,     0,},    },
                    package(){ "TLMMGPIO",  package(){     19,      1,     1,      1,     3,     0,},    },
                    package(){ "TLMMGPIO",  package(){     20,      1,     1,      1,     3,     0,},    },

                    package(){ "TLMMGPIO",  package(){     13,      1,     1,      1,     0,     2,},    },

                    package(){ "TLMMGPIO",  package(){     14,      1,     1,      1,     0,     2,},    },

                },
                Package()
                {
                    "FSTATE",
                    0x1,

                    package(){ "TLMMGPIO",  package(){     14,      0,     0,      0,     1,     0,},    },

                    package(){ "TLMMGPIO",  package(){     13,      0,     0,      0,     1,     0,},    },

                    package(){ "TLMMGPIO",  package(){     20,      0,     0,      0,     1,     0,},    },
                    package(){ "TLMMGPIO",  package(){     19,      0,     0,      0,     1,     0,},    },
                    package(){ "TLMMGPIO",  package(){     18,      0,     0,      0,     1,     0,},    },
                    package(){ "TLMMGPIO",  package(){     17,      0,     0,      0,     1,     0,},    },

                    package(){ "CLOCK", package(){ "mmss_camss_cci_ahb_clk",  2,      }},
                    package(){ "CLOCK", package(){ "mmss_camss_cci_clk",      2,      }},
                    package(){ "CLOCK", package(){ "mmss_camss_ahb_clk",      2,      }},
                    package(){ "CLOCK", package(){ "mmss_camss_top_ahb_clk",  2,      }},

                    Package() { "REQUIRED_RESOURCE", Package() { 1, "/clk/mmnoc_ahb", 0}},
                    Package() { "REQUIRED_RESOURCE", Package() { 1, "/clk/mmnoc_axi", 0}},
                    Package(){ "FOOTSWITCH", Package(){ "VDD_CAMSS_TOP",            2}},

                },

                Package()
                {
                        "PSTATE_SET",
                        0,

                        Package()
                        {
                            "PSTATE",
                            0,
                            package(){ "CLOCK", package(){ "mmss_camss_cci_clk", 3, 19200000, 3, }},
                        },

                        Package()
                        {
                            "PSTATE",
                            1,
                            package(){ "CLOCK", package(){ "mmss_camss_cci_clk", 3, 37200000, 3, }},
                        },
                },
            },
        },

        Package()
        {
            "DEVICE",
            "\\_SB.MPCS",

            Package()
            {
                "COMPONENT",
                0x0,

                Package()
                {
                    "FSTATE",
                    0x0,

                    package() { "CLOCK",  package() { "mmss_camss_csi_vfe0_clk",     9,      18 } },
                    package() { "CLOCK",  package() { "mmss_camss_csi_vfe0_clk",     9,      20 } },
                    package() { "CLOCK",  package() { "mmss_camss_csi_vfe1_clk",     9,      18 } },
                    package() { "CLOCK",  package() { "mmss_camss_csi_vfe1_clk",     9,      20 } },

                    package() { "CLOCK", package() { "mmss_camss_csi0_clk",            8,      256000000,      1,  }},
                    package() { "CLOCK", package() { "mmss_camss_cphy_csid0_clk",      8,      256000000,      1,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi0pix_clk",         1,      0,              1,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi0rdi_clk",         1,      0,              1,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi0_ahb_clk",        1,      0,              1,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",        1,      0,              1,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",        1,      0,              1,  }},
                },

                Package()
                {
                    "FSTATE",
                    0x1,

                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",        2,      0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",        2,      0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi0_ahb_clk",        2,      0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi0rdi_clk",         2,      0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi0pix_clk",         2,      0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_cphy_csid0_clk",      12,     0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi0_clk",            12,     0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",      9,      21 } },
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",      9,      19 } },
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",      9,      21 } },
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",      9,      19 } },
                },

            },

            Package()
            {
                "COMPONENT",
                0x1,

                Package()
                {
                    "FSTATE",
                    0x0,
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",      9,      18 } },
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",      9,      20 } },
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",      9,      18 } },
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",      9,      20 } },
                    package() { "CLOCK", package() { "mmss_camss_csi1_clk",          8,      256000000,      1,  }},
                    package() { "CLOCK", package() { "mmss_camss_cphy_csid1_clk",    8,      256000000,      1,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi1pix_clk",       1,      0,              1,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi1rdi_clk",       1,      0,              1,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi1_ahb_clk",      1,      0,              1,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",      1,      0,              1,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",      1,      0,              1,  }},
                },

                Package()
                {
                    "FSTATE",
                    0x1,

                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",        2,      0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",        2,      0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi1_ahb_clk",        2,      0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi1rdi_clk",         2,      0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi1pix_clk",         2,      0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_cphy_csid1_clk",      12,      0,             0,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi1_clk",            12,      0,             0,  }},

                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",        9,      21 } },
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",        9,      19 } },
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",        9,      21 } },
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",        9,      19 } },
                },
            },

            Package()
            {
                "COMPONENT",
                0x2,

                Package()
                {
                    "FSTATE",
                    0x0,
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",      9,      18 } },
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",      9,      20 } },
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",      9,      18 } },
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",      9,      20 } },

                    package() { "CLOCK", package() { "mmss_camss_csi2_clk",          8,      256000000,      1,  }},
                    package() { "CLOCK", package() { "mmss_camss_cphy_csid2_clk",    8,      256000000,      1,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi2pix_clk",       1,      0,              1,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi2rdi_clk",       1,      0,              1,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi2_ahb_clk",      1,      0,              1,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",      1,      0,              1,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",      1,      0,              1,  }},
                },

                Package()
                {
                    "FSTATE",
                    0x1,

                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",        2,      0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",        2,      0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi2_ahb_clk",        2,      0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi2rdi_clk",         2,      0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi2pix_clk",         2,      0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_cphy_csid2_clk",      12,      0,             0,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi2_clk",            12,      0,             0,  }},

                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",        9,      21 } },
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",        9,      19 } },
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",        9,      21 } },
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",        9,      19 } },
                },
            },

            Package()
            {
                "COMPONENT",
                0x3,

                Package()
                {
                    "FSTATE",
                    0x0,

                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",      9,      18 } },
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",      9,      20 } },
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",      9,      18 } },
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",      9,      20 } },

                    package() { "CLOCK", package() { "mmss_camss_csi3_clk",          8,      256000000,      1,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi3pix_clk",       1,      0,              1,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi3rdi_clk",       1,      0,              1,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi3_ahb_clk",      1,      0,              1,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",      1,      0,              1,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",      1,      0,              1,  }},
                },

                Package()
                {
                    "FSTATE",
                    0x1,

                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",        2,      0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",        2,      0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi3_ahb_clk",        2,      0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi3rdi_clk",         2,      0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi3pix_clk",         2,      0,              0,  }},
                    package() { "CLOCK", package() { "mmss_camss_csi3_clk",            12,      0,             0,  }},

                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",        9,      21 } },
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe0_clk",        9,      19 } },
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",        9,      21 } },
                    package() { "CLOCK", package() { "mmss_camss_csi_vfe1_clk",        9,      19 } },
                },
            },

            Package()
            {
                "COMPONENT",
                0x4,

                Package()
                {
                    "FSTATE",
                    0x0,

                    package(){ "CLOCK", package(){ "mmss_camss_csi0phytimer_clk",    8,      200000000,      1,  }},
                    package(){ "CLOCK", package(){ "mmss_camss_csiphy0_clk",         8,      200000000,      1,  }},
                },

                Package()
                {
                    "FSTATE",
                    0x1,
                    package(){ "CLOCK", package(){ "mmss_camss_csiphy0_clk",         12,      0,         0,  }},
                    package(){ "CLOCK", package(){ "mmss_camss_csi0phytimer_clk",    12,      0,         0,  }},
                },
            },

            Package()
            {
                "COMPONENT",
                0x5,

                Package()
                {
                    "FSTATE",
                    0x0,

                    package(){ "CLOCK", package(){ "mmss_camss_csi1phytimer_clk",    8,      200000000,      1,  }},
                    package(){ "CLOCK", package(){ "mmss_camss_csiphy1_clk",         8,      200000000,      1,  }},

                },

                Package()
                {
                    "FSTATE",
                    0x1,

                    package(){ "CLOCK", package(){ "mmss_camss_csiphy1_clk",         12,      0,              0,  }},
                    package(){ "CLOCK", package(){ "mmss_camss_csi1phytimer_clk",    12,      0,              0,  }},
                },
            },

            Package()
            {
                "COMPONENT",
                0x6,

                Package()
                {
                    "FSTATE",
                    0x0,

                    package(){ "CLOCK", package(){ "mmss_camss_csi2phytimer_clk",    8,      200000000,      1,  }},
                    package(){ "CLOCK", package(){ "mmss_camss_csiphy2_clk",         8,      256000000,      1,  }},
                },

                Package()
                {
                    "FSTATE",
                    0x1,

                    package(){ "CLOCK", package(){ "mmss_camss_csiphy2_clk",         12,      0,         0,  }},
                    package(){ "CLOCK", package(){ "mmss_camss_csi2phytimer_clk",    12,      0,         0,  }},
                },
            },
        },

        Package()
        {
            "DEVICE",
            "\\_SB.VFE0",
            Package()
            {
                "COMPONENT",
                0x0,
                Package()
                {
                    "FSTATE",
                    0x0,

                    Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},
                    Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              40000    }},
                    Package(){ "FOOTSWITCH", Package() { "VDD_CAMSS_VFE0",  1    }},

                    Package(){"PSTATE_ADJUST", Package () { 1, 3 }},

                    package(){ "CLOCK", package(){ "mmss_camss_ahb_clk",            1,          0,              1,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_top_ahb_clk",        1,          0,              1,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_vfe_vbif_ahb_clk",   1,          0,              1,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_vfe_vbif_axi_clk",   1,          0,              1,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_vfe0_clk",           1,          0,              1,     }},
                    package(){ "PSTATE_ADJUST", package () { 0, 5 }},
                    package(){ "CLOCK", package(){ "mmss_camss_vfe0_ahb_clk",       1,          0,              1,     }},
                },
                Package()
                {
                    "FSTATE",
                    0x1,
                    package(){ "CLOCK", package(){ "mmss_camss_vfe0_ahb_clk",       2,          0,       0,     }},
                    package(){ "PSTATE_ADJUST", package () { 0, 8 }},
                    package(){ "CLOCK", package(){ "mmss_camss_vfe0_clk",           2,          0,       0,     }},
                    Package(){"PSTATE_ADJUST", Package () { 1, 21 }},
                    package(){ "CLOCK", package(){ "mmss_camss_vfe_vbif_axi_clk",   2,          0,       0,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_vfe_vbif_ahb_clk",   2,          0,       0,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_top_ahb_clk",        2,          0,       0,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_ahb_clk",            2,          0,       0,     }},

                    Package(){ "FOOTSWITCH", Package(){ "VDD_CAMSS_VFE0",             2    }},

                    Package() { "REQUIRED_RESOURCE", Package() { 1, "/clk/mmnoc_ahb", 0}},
                    Package() { "REQUIRED_RESOURCE", Package() { 1, "/clk/mmnoc_axi", 0}},
                },
                Package()
                {
                    "PSTATE_SET",
                    0,
                    Package()
                    {
                        "PSTATE",
                        0,
                        Package(){ "CLOCK", Package(){ "mmss_camss_vfe0_clk",              3,       600000000,       3,     }},
                    },
                    Package()
                    {
                        "PSTATE",
                        1,
                        Package(){ "CLOCK", Package(){ "mmss_camss_vfe0_clk",              3,       576000000,       3,     }},
                    },
                    Package()
                    {
                        "PSTATE",
                        2,
                        Package(){ "CLOCK", Package(){ "mmss_camss_vfe0_clk",              3,       480000000,       3,     }},
                    },
                    Package()
                    {
                        "PSTATE",
                        3,
                        Package(){ "CLOCK", Package(){ "mmss_camss_vfe0_clk",              3,       404000000,       3,     }},
                    },
                    Package()
                    {
                        "PSTATE",
                        4,
                        Package(){ "CLOCK", Package(){ "mmss_camss_vfe0_clk",              3,       384000000,       3,     }},
                    },
                    Package()
                    {
                        "PSTATE",
                        5,
                        Package(){ "CLOCK", Package(){ "mmss_camss_vfe0_clk",              3,       320000000,       3,     }},
                    },
                    Package()
                    {
                        "PSTATE",
                        6,
                        Package(){ "CLOCK", Package(){ "mmss_camss_vfe0_clk",              3,       300000000,       3,     }},
                    },
                    Package()
                    {
                        "PSTATE",
                        7,
                        Package(){ "CLOCK", Package(){ "mmss_camss_vfe0_clk",              3,       200000000,       3,     }},
                    },
		    Package()
                    {
                        "PSTATE",
                        8,
                        Package(){ "CLOCK", Package(){ "mmss_camss_vfe0_clk",              3,       0,               3,     }},
                    },
                },
                Package()
                {
                    "PSTATE_SET",
                    1,
                    Package()
                    {
                        "PSTATE",
                        0,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     4000000000,   4000000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        1,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     3500000000,   3500000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        2,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     3300000000,   3300000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        3,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     3100000000,   3100000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        4,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     2900000000,   2900000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        5,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     2700000000,   2700000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        6,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     2500000000,   2500000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        7,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     2300000000,   2300000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        8,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     2100000000,   2100000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        9,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     1900000000,   1900000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        10,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     1700000000,   1700000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        11,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     1500000000,   1500000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        12,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     1300000000,   1300000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        13,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     1100000000,  1100000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        14,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     900000000,   900000000} },
                    },
                    Package()
                    {
                        "PSTATE",
                        15,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     700000000,   700000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        16,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     500000000,   500000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        17,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     400000000,   400000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        18,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     300000000,   300000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        19,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     200000000,   200000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        20,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     100000000,   100000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        21,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     0,              0      } },
                    },
                },
            },
            Package()
            {
                "COMPONENT",
                0x1,
                Package()
                {
                    "FSTATE",
                    0x0,
                    Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},
                    Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              40000    }},
                    Package(){ "FOOTSWITCH", Package() { "VDD_CAMSS_VFE1",        1    }},

                    Package(){"PSTATE_ADJUST", Package () { 1, 3 }},

                    package(){ "CLOCK", package(){ "mmss_camss_vfe_vbif_ahb_clk",   1,          0,              1, }},
                    package(){ "CLOCK", package(){ "mmss_camss_vfe_vbif_axi_clk",   1,          0,              1, }},
                    package(){ "CLOCK", package(){ "mmss_camss_ahb_clk",            1,          0,              1,  }},
                    package(){ "CLOCK", package(){ "mmss_camss_top_ahb_clk",        1,          0,              1,  }},
                    package(){ "CLOCK", package(){ "mmss_camss_vfe1_clk",           1,          0,              1,  }},
                    package(){ "PSTATE_ADJUST", package () { 0, 5 }},
                    package(){ "CLOCK", package(){ "mmss_camss_vfe1_ahb_clk",       1,          0,              1,  }},

                },
                Package()
                {
                    "FSTATE",
                    0x1,
                    package(){ "CLOCK", package(){ "mmss_camss_vfe1_ahb_clk",              2,       0,       0,     }},
		    package(){ "PSTATE_ADJUST", package () { 0, 8 }},
                    package(){ "CLOCK", package(){ "mmss_camss_vfe1_clk",                  2,       0,       0,     }},
                    package(){"PSTATE_ADJUST", package () { 1, 21 }},
                    package(){ "CLOCK", package(){ "mmss_camss_top_ahb_clk",               2,       0,       0,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_ahb_clk",                   2,       0,       0,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_vfe_vbif_axi_clk",          2,       0,       0,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_vfe_vbif_ahb_clk",          2,       0,       0,     }},

                    Package(){ "FOOTSWITCH", Package(){ "VDD_CAMSS_VFE1",             2    }},
                    Package() { "REQUIRED_RESOURCE", Package() { 1, "/clk/mmnoc_ahb", 0}},
                    Package() { "REQUIRED_RESOURCE", Package() { 1, "/clk/mmnoc_axi", 0}},
                },
                Package()
                {
                    "PSTATE_SET",
                    0,
                    Package()
                    {
                        "PSTATE",
                        0,
                        Package(){ "CLOCK", Package(){ "mmss_camss_vfe1_clk",              3,       600000000,       3,     }},
                    },
                    Package()
                    {
                        "PSTATE",
                        1,
                        Package(){ "CLOCK", Package(){ "mmss_camss_vfe1_clk",              3,       576000000,       3,     }},
                    },
                    Package()
                    {
                        "PSTATE",
                        2,
                        Package(){ "CLOCK", Package(){ "mmss_camss_vfe1_clk",              3,       480000000,       3,     }},
                    },
                    Package()
                    {
                        "PSTATE",
                        3,
                        Package(){ "CLOCK", Package(){ "mmss_camss_vfe1_clk",              3,       404000000,       3,     }},
                    },
                    Package()
                    {
                        "PSTATE",
                        4,
                        Package(){ "CLOCK", Package(){ "mmss_camss_vfe1_clk",              3,       384000000,       3,     }},
                    },
                    Package()
                    {
                        "PSTATE",
                        5,
                        Package(){ "CLOCK", Package(){ "mmss_camss_vfe1_clk",              3,       320000000,       3,     }},
                    },
                    Package()
                    {
                        "PSTATE",
                        6,
                        Package(){ "CLOCK", Package(){ "mmss_camss_vfe1_clk",              3,       300000000,       3,     }},
                    },
                    Package()
                    {
                        "PSTATE",
                        7,
                        Package(){ "CLOCK", Package(){ "mmss_camss_vfe1_clk",              3,       200000000,       3,     }},
                    },
		    Package()
                    {
                        "PSTATE",
                        8,
                        Package(){ "CLOCK", Package(){ "mmss_camss_vfe1_clk",              3,       		0,       3,     }},
                    },
                },
                Package()
                {
                    "PSTATE_SET",
                    1,
                    Package()
                    {
                        "PSTATE",
                        0,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     4000000000,   4000000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        1,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     3500000000,   3500000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        2,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     3300000000,   3300000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        3,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     3100000000,   3100000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        4,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     2900000000,   2900000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        5,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     2700000000,   2700000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        6,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     2500000000,   2500000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        7,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     2300000000,   2300000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        8,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     2100000000,   2100000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        9,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     1900000000,   1900000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        10,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     1700000000,   1700000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        11,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     1500000000,   1500000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        12,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     1300000000,   1300000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        13,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     1100000000,  1100000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        14,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     900000000,   900000000} },
                    },
                    Package()
                    {
                        "PSTATE",
                        15,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     700000000,   700000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        16,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     500000000,   500000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        17,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     400000000,   400000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        18,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     300000000,   300000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        19,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     200000000,   200000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        20,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     100000000,   100000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        21,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     0,   0 } },
                    },
                },
            },
            Package()
            {
                "COMPONENT",
                0x2,
                Package()
                {
                    "FSTATE",
                    0x0,

                    Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},
                    Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              40000    }},
                    Package(){ "FOOTSWITCH", Package(){ "VDD_CAMSS_CPP",          1}},

                    package() { "CLOCK",  package() { "mmss_camss_cpp_clk",             9,     18 } },
                    package() { "CLOCK",  package() { "mmss_camss_cpp_clk",             9,     20 } },
                    package() { "CLOCK",  package() { "mmss_camss_cpp_axi_clk",         9,     18 } },
                    package() { "CLOCK",  package() { "mmss_camss_cpp_axi_clk",         9,     20 } },
                    package() { "CLOCK",  package() { "mmss_camss_micro_ahb_clk",       9,     18 } },
                    package() { "CLOCK",  package() { "mmss_camss_micro_ahb_clk",       9,     20 } },

                    package() { "PSTATE_ADJUST",    package() { 1, 4 }},

                    package(){ "CLOCK", package(){ "mmss_camss_ahb_clk",                1,          0,                1,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_top_ahb_clk",            1,          0,                1,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_cpp_clk",                1,          0,                1,     }},

                    Package(){"PSTATE_ADJUST", Package () { 0, 2 }},
                    package(){ "CLOCK", package(){ "mmss_camss_cpp_ahb_clk",            1,          0,                1,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_cpp_vbif_ahb_clk",       1,          0,                1,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_cpp_axi_clk",            1,          0,                1,     }},

                    package(){ "CLOCK", package(){ "mmss_camss_micro_ahb_clk",          10,         0,                1,     }},

                    package(){ "CLOCK", package(){ "mmss_camss_micro_ahb_clk",          11,         0,                1,     }},

                    package(){ "CLOCK", package(){ "mmss_camss_micro_ahb_clk",          1,          0,                1,     }},
                },
                Package()
                {
                    "FSTATE",
                    0x1,
                    package(){ "CLOCK", package(){ "mmss_camss_micro_ahb_clk",          2,         0,                0,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_cpp_axi_clk",            2,         0,                0,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_cpp_vbif_ahb_clk",       2,         0,                0,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_cpp_ahb_clk",            2,         0,                0,     }},
                    Package(){"PSTATE_ADJUST", Package () { 0, 7 }},
                    package(){ "CLOCK", package(){ "mmss_camss_cpp_clk",                2,         0,                0,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_top_ahb_clk",            2,         0,                0,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_ahb_clk",                2,         0,                0,     }},

                    Package(){"PSTATE_ADJUST", Package () { 1, 21 }},

                    package() { "CLOCK",  package() { "mmss_camss_micro_ahb_clk",        9,     21 } },
                    package() { "CLOCK",  package() { "mmss_camss_micro_ahb_clk",        9,     19 } },
                    package() { "CLOCK",  package() { "mmss_camss_cpp_axi_clk",          9,     21 } },
                    package() { "CLOCK",  package() { "mmss_camss_cpp_axi_clk",          9,     19 } },
                    package() { "CLOCK",  package() { "mmss_camss_cpp_clk",              9,     21 } },
                    package() { "CLOCK",  package() { "mmss_camss_cpp_clk",              9,     19 } },

                    Package(){ "FOOTSWITCH", Package(){ "VDD_CAMSS_CPP",           2    }},
                    Package() { "REQUIRED_RESOURCE", Package() { 1, "/clk/mmnoc_ahb", 0}},
                    Package() { "REQUIRED_RESOURCE", Package() { 1, "/clk/mmnoc_axi", 0}},
                },
                Package()
                {
                    "PSTATE_SET",
                    0,
                    Package()
                    {
                        "PSTATE",
                        0,
                        Package(){ "CLOCK", Package(){ "mmss_camss_cpp_clk",            3,       600000000,       3,     }},
                    },
                    Package()
                    {
                        "PSTATE",
                        1,
                        Package(){ "CLOCK", Package(){ "mmss_camss_cpp_clk",            3,       576000000,       3,     }},
                    },
                    Package()
                    {
                        "PSTATE",
                        2,
                        Package(){ "CLOCK", Package(){ "mmss_camss_cpp_clk",            3,       480000000,       3,     }},
                    },
                    Package()
                    {
                        "PSTATE",
                        3,
                        Package(){ "CLOCK", Package(){ "mmss_camss_cpp_clk",            3,       404000000,       3,     }},
                    },
                    Package()
                    {
                        "PSTATE",
                        4,
                        Package(){ "CLOCK", Package(){ "mmss_camss_cpp_clk",            3,       384000000,       3,     }},
                    },
                    Package()
                    {
                        "PSTATE",
                        5,
                        Package(){ "CLOCK", Package(){ "mmss_camss_cpp_clk",            3,       200000000,       3,     }},
                    },
                    Package()
                    {
                        "PSTATE",
                        6,
                        Package(){ "CLOCK", Package(){ "mmss_camss_cpp_clk",            3,       100000000,       3,     }},
                    },
		    Package()
                    {
                        "PSTATE",
                        7,
                        Package(){ "CLOCK", Package(){ "mmss_camss_cpp_clk",            3,       0,               3,     }},
                    },
               },
                Package()
                {
                    "PSTATE_SET",
                    1,
                    Package()
                    {
                        "PSTATE",
                        0,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     4000000000,   4000000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        1,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     3500000000,   3500000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        2,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     3300000000,   3300000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        3,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     3100000000,   3100000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        4,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     2900000000,   2900000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        5,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     2700000000,   2700000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        6,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     2500000000,   2500000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        7,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     2300000000,   2300000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        8,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     2100000000,   2100000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        9,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     1900000000,   1900000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        10,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     1700000000,   1700000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        11,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     1500000000,   1500000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        12,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     1300000000,   1300000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        13,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     1100000000,  1100000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        14,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     900000000,   900000000} },
                    },
                    Package()
                    {
                        "PSTATE",
                        15,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     700000000,   700000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        16,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     500000000,   500000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        17,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     400000000,   400000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        18,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     300000000,   300000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        19,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     200000000,   200000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        20,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     100000000,   100000000 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        21,
                        Package() { "BUSARB", Package() { 3,    "ICBID_MASTER_VFE",          "ICBID_SLAVE_EBI1",     0,   0 } },
                    },
                },
               Package()
               {
                   "PSTATE_SET",
                   2,
                   Package()
                   {
                       "PSTATE",
                       0,
                       package() { "REQUIRED_RESOURCE", package() { 1, "/clk/mmnoc_ahb", 80000 }},
                   },
                   Package()
                   {
                       "PSTATE",
                       1,
                       package() { "REQUIRED_RESOURCE", package() { 1, "/clk/mmnoc_ahb", 40000 }},
                   },
               },

           },
            Package()
            {
                "COMPONENT",
                0x3,
                Package()
                {
                    "FSTATE",
                    0x0,
                    Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},
                    Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              40000    }},
                    Package(){ "FOOTSWITCH", Package()  { "VDD_CAMSS_TOP",           1    }},

                    Package(){ "CLOCK", package(){ "mmss_fd_ahb_clk",                       1,          0,                1,     }},

                    Package(){ "CLOCK", package(){ "mmss_fd_core_uar_clk",                  1,          0,                1,     }},
                    Package(){ "CLOCK", Package(){ "mmss_fd_core_clk",                      8,       400000000,           3,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_cpp_axi_clk",                1,          0,                1,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_top_ahb_clk",                1,          0,                1,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_ahb_clk",                    1,          0,                1,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_cpp_ahb_clk",                1,          0,                1,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_cpp_vbif_ahb_clk",           1,          0,                1,     }},
                },
                Package()
                {
                    "FSTATE",
                    0x1,
                    Package(){ "CLOCK", package(){ "mmss_fd_core_clk",                     12,          0,                3,     }},
                    Package(){ "CLOCK", package(){ "mmss_fd_core_uar_clk",                  2,          0,                0,     }},

                    Package(){ "CLOCK", package(){ "mmss_fd_ahb_clk",                       2,          0,                0,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_cpp_ahb_clk",                2,          0,                0,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_cpp_vbif_ahb_clk",           2,          0,                0,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_top_ahb_clk",                2,          0,                0,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_ahb_clk",                    2,          0,                0,     }},
                    package(){ "CLOCK", package(){ "mmss_camss_cpp_axi_clk",                2,          0,                0,     }},

                    Package(){ "FOOTSWITCH", Package()  { "VDD_CAMSS_TOP",  2 }},
                    Package() { "REQUIRED_RESOURCE", Package() { 1, "/clk/mmnoc_ahb", 0}},
                    Package() { "REQUIRED_RESOURCE", Package() { 1, "/clk/mmnoc_axi", 0}},
                },
           },
        },
    })

    Name(CPXC,
    Package ()
    {

        Package()
        {
            "DEVICE",
            "\\_SB.CAMS",
            Package()
            {
                "DSTATE",
                0x0,

                Package()
                {
                    "PMICGPIO",
                    package()
                    {
                            "IOCTL_PM_GPIO_CONFIG_DIGITAL_OUTPUT",
                            0,
                            19,
                            0,
                            1,
                            1,
                            3,
                            0,
                    },
                },

                Package()
                {
                    "TLMMGPIO",
                    package()
                    {
                        29,
                        1,
                        0,
                        1,
                        0,
                        3,
                    },
                },

                package()
                {
                    "PMICVREGVOTE",
                    package()
                    {
                        "PPP_RESOURCE_ID_LVS1_A",
                        4,
                        1800000,
                        2500,
                        1,
                        0,
                    },
                },

                package()
                {
                    "TLMMGPIO",
                    package()
                    {
                        27,
                        1,
                        0,
                        1,
                        0,
                        3,
                    },
                },

                package()
                {
                    "DELAY",
                    package()
                    {
                        10,
                    }
                },

                package(){ "CLOCK", package(){ "mmss_camss_mclk0_clk",                8,         24000000,       3,     }},
                package(){ "CLOCK", package(){ "mmss_camss_ispif_ahb_clk",            1,         0,              1,     }},

            },

            Package()
            {
                "DSTATE",
                0x3,
                package(){ "CLOCK", package(){ "mmss_camss_ispif_ahb_clk",            2,         0,              0,     }},
                package(){ "CLOCK", package(){ "mmss_camss_mclk0_clk",               12,         0,              3,     }},

                package()
                {
                    "TLMMGPIO",
                    package()
                    {
                        27,
                        0,
                        0,
                        1,
                        0,
                        3,
                    },
                },

                package()
                {
                    "PMICVREGVOTE",
                    package()
                    {
                        "PPP_RESOURCE_ID_LVS1_A",
                        4,
                        0,
                        0,
                        0,
                        0,
                    },
                },

                package()
                {
                    "TLMMGPIO",
                    package()
                    {
                        29,
                        0,
                        0,
                        1,
                        0,
                        3,
                    },
                },

                package()
                {
                    "PMICGPIO",
                    package()
                    {
                        "IOCTL_PM_GPIO_CONFIG_DIGITAL_OUTPUT",
                        0,
                        19,
                        0,
                        1,
                        0,
                        3,
                        0,
                    },
                },
            },
        },

        Package()
        {
            "DEVICE",
            "\\_SB.CAMF",
            Package()
            {
                "DSTATE",
                0x0,

                package()
                {
                    "PMICGPIO",
                    package()
                    {
                            "IOCTL_PM_GPIO_CONFIG_DIGITAL_OUTPUT",
                            0,
                            8,
                            0,
                            1,
                            1,
                            3,
                            0,
                    },
                },

                Package()
                {
                    "PMICVREGVOTE",
                    package()
                    {
                        "PPP_RESOURCE_ID_LVS1_A",
                        4,
                        1800000,
                        3000,
                        1,
                        0,
                    },
                },
                Package()
                {

                    "PMICVREGVOTE",
                    Package()
                    {
                        "PPP_RESOURCE_ID_LDO22_A",
                        1,
                        2800000,
                        60000,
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
                    "DELAY",
                    package()
                    {
                        10,
                    }
                },

                package(){ "CLOCK", package(){ "mmss_camss_mclk1_clk",                8,         24000000,       3,     }},
                package(){ "CLOCK", package(){ "mmss_camss_ispif_ahb_clk",            1,         0,              1,     }},
            },

            Package()
            {
                "DSTATE",
                0x3,
                package(){ "CLOCK", package(){ "mmss_camss_ispif_ahb_clk",            2,         0,              0,     }},
                package(){ "CLOCK", package(){ "mmss_camss_mclk1_clk",               12,         0,              3,     }},

                Package()
                {
                    "PMICVREGVOTE",
                    Package()
                    {
                            "PPP_RESOURCE_ID_LDO22_A",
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
                        "PPP_RESOURCE_ID_LVS1_A",
                        4,
                        0,
                        0,
                        0,
                        0,
                    },
                },

                package()
                {
                    "PMICGPIO",
                    package()
                    {
                        "IOCTL_PM_GPIO_CONFIG_DIGITAL_OUTPUT",
                        0,
                        8,
                        0,
                        1,
                        0,
                        3,
                        0,
                    },
                },

            },
        }
    })
}
