

Scope(\_SB_.PEP0)
{

    Method (GPMD)
    {
        Name (LIST, Package()
        {
            "METHOD_LIST",

            "DM0G",
            "DM1G",
            "DM2G",
            "DM3G",
            "DM4G",
            "DM5G",
            "DM6G",
            "DM7G",
            "DM8G",
            "DM9G",
            "DMKG",
        })

        Return (LIST)
    }

    Method (G0MD)
    {
        Name (GPCC, Package()
        {
            Package()
            {
                "DEVICE",
                "\\_SB.GPU0",

                Package()
                {
                    "COMPONENT",
                    0,

                    Package()
                    {
                        "FSTATE",
                        0,
                    },

                    Package()
                    {
                        "FSTATE",
                        1,

                        Package()
                        {
                            "ENTER",

                            Package() { "PSTATE_SAVE" },
                            Package() { "PSTATE_ADJUST", Package() { 3, 9 }},
                            Package() { "PSTATE_ADJUST", Package() { 4, 41 }},
                            Package() { "PSTATE_ADJUST", Package() { 2, 4 }},

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          2    }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",                  0    }},

                            Package()
                            {
                                "PMICVREGVOTE",
                                Package()
                                {
                                    "PPP_RESOURCE_ID_LDO1_A",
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

                            Package()
                            {
                                "PMICVREGVOTE",
                                Package()
                                {
                                    "PPP_RESOURCE_ID_LDO2_A",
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

                            Package()
                            {
                                "PMICVREGVOTE",
                                Package()
                                {
                                    "PPP_RESOURCE_ID_LDO14_A",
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

                            Package()
                            {
                                "PMICWLED",
                                Package()
                                {
                                    "IOCTL_PM_WLED_MODULE_ENABLE",
                                    1,
                                    0,
                                },
                            },

                            Package()
                            {
                                "TLMMGPIO",
                                Package()
                                {
                                     10,
                                      1,
                                      0,
                                      0,
                                      1,
                                      0,
                                },
                            },

                            Package()
                            {
                                "TLMMGPIO",
                                Package()
                                {
                                     91,
                                      0,
                                      0,
                                      0,
                                      1,
                                      0,
                                },
                            },
                        },

                        Package()
                        {
                            "EXIT",

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          1    }},

                            Package() { "PSTATE_RESTORE" },

                            Package()
                            {
                                "PMICVREGVOTE",
                                Package()
                                {
                                    "PPP_RESOURCE_ID_LDO1_A",
                                    1,
                                    880000,
                                    36700,
                                    1,
                                    0,
                                    1,
                                    0,
                                    0,
                                    0,
                                },
                            },

                            Package()
                            {
                                "PMICVREGVOTE",
                                Package()
                                {
                                    "PPP_RESOURCE_ID_LDO2_A",
                                    1,
                                    1200000,
                                    6280,
                                    1,
                                    0,
                                    1,
                                    0,
                                    0,
                                    0,
                                },
                            },

                            Package()
                            {
                                "PMICVREGVOTE",
                                Package()
                                {
                                    "PPP_RESOURCE_ID_LDO14_A",
                                    1,
                                    1800000,
                                    320000,
                                    1,
                                    0,
                                    1,
                                    0,
                                    0,
                                    0,
                                },
                            },

                            Package()
                            {
                                "PMICWLED",
                                Package()
                                {
                                    "IOCTL_PM_WLED_MODULE_ENABLE",
                                    1,
                                    1,
                                },
                            },

                            Package()
                            {
                                "TLMMGPIO",
                                Package()
                                {
                                     10,
                                      1,
                                      1,
                                      0,
                                      0,
                                      0,
                                },
                            },

                            Package()
                            {
                                "TLMMGPIO",
                                Package()
                                {
                                     91,
                                      0,
                                      0,
                                      1,
                                      0,
                                      0,
                                },
                            },
                        },
                    },

                    Package() { "INIT_FSTATE", 1 },
                    Package() { "PRELOAD_FSTATE", 0 },
                    Package() { "ABANDON_FSTATE", 0 },

                    Package()
                    {
                        "PSTATE_SET",
                        0,

                        Package()
                        {
                            "PSTATE",
                            0,
                        },

                        Package() { "PRELOAD_PSTATE", 0 },
                        Package() { "PREPARE_PSTATE", 0 },
                        Package() { "ABANDON_PSTATE", 0 },
                    },

                    Package()
                    {
                        "PSTATE_SET",
                        1,

                        Package()
                        {
                            "PSTATE",
                            0,

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          1    }},
                        },

                        Package()
                        {
                            "PSTATE",
                            1,

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          2    }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",                  0    }},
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

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              19200    }},

                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk",    1   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk",    1   }},
                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_axi_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_vsync_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk0_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc0_clk",        1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_intf_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk1_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc1_clk",        1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_intf_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_extpclk_clk",     1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_dp_ahb_clk", 1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_clk",        1   }},
                        },

                        Package()
                        {
                            "PSTATE",
                            1,

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              19200    }},

                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk",    1   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk",    1   }},
                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_axi_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_vsync_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk0_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc0_clk",        1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_intf_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk1_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc1_clk",        1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_intf_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_extpclk_clk",     2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_dp_ahb_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_clk",        2   }},
                        },

                        Package()
                        {
                            "PSTATE",
                            2,

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              19200    }},

                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk",    1   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk",    1   }},
                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_axi_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_vsync_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk0_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc0_clk",        1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_intf_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk1_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc1_clk",        2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_intf_clk",  2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_extpclk_clk",     2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_dp_ahb_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_clk",        2   }},
                        },

                        Package()
                        {
                            "PSTATE",
                            3,

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              19200    }},

                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk",    1   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk",    1   }},
                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_axi_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_vsync_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk0_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc0_clk",        2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_intf_clk",  2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk1_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc1_clk",        1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_intf_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_extpclk_clk",     2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_dp_ahb_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_clk",        2   }},
                        },

                        Package()
                        {
                            "PSTATE",
                            4,

                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",         2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",         2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_axi_clk",         2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",         2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_vsync_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk0_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc0_clk",        2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_intf_clk",  2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk1_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc1_clk",        2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_intf_clk",  2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_extpclk_clk",     2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_dp_ahb_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_clk",        2   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk",    2   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk",    2   }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",                  0    }},
                        },

                        Package() { "PRELOAD_PSTATE", 0 },
                        Package() { "PREPARE_PSTATE", 0 },
                        Package() { "ABANDON_PSTATE", 0 },
                    },

                    Package()
                    {
                        "PSTATE_SET",
                        3,

                        Package()
                        {
                            "PSTATE",
                            0,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       412500000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  300000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            1,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       330000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  300000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            2,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       300000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  300000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            3,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       275000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  150000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            4,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       200000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  150000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            5,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       171428571,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",   75000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            6,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       150000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",   75000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            7,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       100000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",   75000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            8,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,        85714286,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",   75000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            9,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,               0,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",          0,          0 }},
                        },

                        Package() { "PRELOAD_PSTATE", 3 },
                        Package() { "PREPARE_PSTATE", 3 },
                        Package() { "ABANDON_PSTATE", 3 },
                    },

                    Package()
                    {
                        "PSTATE_SET",
                        4,

                        Package() { "PSTATE",   0,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       10100000000, 10100000000 }},
                        },
                        Package() { "PSTATE",   1,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       9700000000, 9700000000 }},
                        },
                        Package() { "PSTATE",   2,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       9300000000, 9300000000 }},
                        },
                        Package() { "PSTATE",   3,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       8900000000, 8900000000 }},
                        },
                        Package() { "PSTATE",   4,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       8500000000, 8500000000 }},
                        },
                        Package() { "PSTATE",   5,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       8100000000, 8100000000 }},
                        },
                        Package() { "PSTATE",   6,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       7700000000, 7700000000 }},
                        },
                        Package() { "PSTATE",   7,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       7300000000, 7300000000 }},
                        },
                        Package() { "PSTATE",   8,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       6900000000, 6900000000 }},
                        },
                        Package() { "PSTATE",   9,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       6500000000, 6500000000 }},
                        },
                        Package() { "PSTATE",  10,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       6100000000, 6100000000 }},
                        },
                        Package() { "PSTATE",  11,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       5700000000, 5700000000 }},
                        },

                        Package() { "PSTATE",  12,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       5300000000, 5300000000 }},
                        },
                        Package() { "PSTATE",  13,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       4900000000, 4900000000 }},
                        },
                        Package() { "PSTATE",  14,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       4500000000, 4500000000 }},
                        },
                        Package() { "PSTATE",  15,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       4100000000, 4100000000 }},
                        },
                        Package() { "PSTATE",  16,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       3700000000, 3700000000 }},
                        },
                        Package() { "PSTATE",  17,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       3300000000, 3300000000 }},
                        },
                        Package() { "PSTATE",  18,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2900000000, 2900000000 }},
                        },
                        Package() { "PSTATE",  19,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2500000000, 2500000000 }},
                        },
                        Package() { "PSTATE",  20,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2400000000, 2400000000 }},
                        },
                        Package() { "PSTATE",  21,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2300000000, 2300000000 }},
                        },
                        Package() { "PSTATE",  22,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2200000000, 2200000000 }},
                        },
                        Package() { "PSTATE",  23,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2100000000, 2100000000 }},
                        },
                        Package() { "PSTATE",  24,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2000000000, 2000000000 }},
                        },
                        Package() { "PSTATE",  25,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1900000000, 1900000000 }},
                        },
                        Package() { "PSTATE",  26,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1800000000, 1800000000 }},
                        },
                        Package() { "PSTATE",  27,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1700000000, 1700000000 }},
                        },
                        Package() { "PSTATE",  28,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1600000000, 1600000000 }},
                        },
                        Package() { "PSTATE",  29,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1500000000, 1500000000 }},
                        },
                        Package() { "PSTATE",  30,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1400000000, 1400000000 }},
                        },
                        Package() { "PSTATE",  31,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1300000000, 1300000000 }},
                        },
                        Package() { "PSTATE",  32,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1200000000, 1200000000 }},
                        },
                        Package() { "PSTATE",  33,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1100000000, 1100000000 }},
                        },
                        Package() { "PSTATE",  34,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1000000000, 1000000000 }},
                        },
                        Package() { "PSTATE",  35,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        900000000,  900000000 }},
                        },
                        Package() { "PSTATE",  36,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        800000000,  800000000 }},
                        },
                        Package() { "PSTATE",  37,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        700000000,  700000000 }},
                        },
                        Package() { "PSTATE",  38,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        600000000,  600000000 }},
                        },
                        Package() { "PSTATE",  39,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        500000000,  500000000 }},
                        },
                        Package() { "PSTATE",  40,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        400000000,  400000000 }},
                        },
                        Package() { "PSTATE",  41,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",                0,          0 }},
                        },

                        Package() { "PRELOAD_PSTATE", 33 },
                        Package() { "PREPARE_PSTATE", 33 },
                        Package() { "ABANDON_PSTATE", 33 },
                    },
                },
            },
        })

        Return (GPCC)
    }

    Method (G1MD)
    {
        Name (GPCC, Package()
        {
            Package()
            {
                "DEVICE",
                "\\_SB.GPU0",

                Package()
                {
                    "COMPONENT",
                    1,

                    Package()
                    {
                        "FSTATE",
                        0,
                    },

                    Package()
                    {
                        "FSTATE",
                        1,

                        Package()
                        {
                            "ENTER",

                            Package() { "CLOCK", Package() { "gpucc_gfx3d_clk",       9,        21   }},
                            Package() { "CLOCK", Package() { "gpucc_gfx3d_clk",       9,        19   }},

                            Package() { "CLOCK", Package() { "gpucc_rbbmtimer_clk",   2   }},
                            Package() { "CLOCK", Package() { "gpucc_gfx3d_clk",       2   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_GFX3D_CFG",           0,          0 }},

                            Package() { "PSTATE_SAVE" },
                            Package() { "PSTATE_ADJUST", Package() { 3, 12 }},
                            Package() { "PSTATE_ADJUST" },

                            Package() { "FOOTSWITCH", Package() { "VDD_GPU_GX",        2    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_GPU_CX",        2    }},

                            Package() { "CLOCK", Package() { "gcc_bimc_gfx_clk",      2   }},
                            Package() { "CLOCK", Package() { "gcc_gpu_bimc_gfx_clk",  2   }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                        0    }},

                            Package() { "CLOCK", Package() { "gcc_gpu_cfg_ahb_clk",   2   }},
                        },

                        Package()
                        {
                            "EXIT",

                            Package() { "CLOCK", Package() { "gcc_gpu_cfg_ahb_clk",   1   }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                        1    }},

                            Package() { "CLOCK", Package() { "gcc_gpu_bimc_gfx_clk",  1   }},
                            Package() { "CLOCK", Package() { "gcc_bimc_gfx_clk",      1   }},

                            Package() { "FOOTSWITCH", Package() { "VDD_GPU_CX",        1    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_GPU_GX",        1    }},

                            Package() { "PSTATE_RESTORE" },

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_GFX3D_CFG",   150000000,          0 }},

                            Package() { "CLOCK", Package() { "gpucc_gfx3d_clk",       1   }},
                            Package() { "CLOCK", Package() { "gpucc_rbbmtimer_clk",   1   }},

                            Package() { "CLOCK", Package() { "gpucc_gfx3d_clk",       9,        18   }},
                            Package() { "CLOCK", Package() { "gpucc_gfx3d_clk",       9,        20   }},
                        },
                    },

                    Package() { "INIT_FSTATE", 1 },
                    Package() { "PRELOAD_FSTATE", 1 },
                    Package() { "ABANDON_FSTATE", 1 },

                    Package()
                    {
                        "PSTATE_SET",
                        0,

                        Package()
                        {
                            "PSTATE",
                            0,
                        },

                        Package()
                        {
                            "PSTATE",
                            1,

                            Package() { "CLOCK", Package() { "gpucc_gfx3d_clk",      10   }},
                            Package() { "CLOCK", Package() { "gpucc_gpu_cx_bcr",     10   }},

                            Package()
                            {
                                "DELAY",
                                Package()
                                {
                                    1,
                                }
                            },

                            Package() { "CLOCK", Package() { "gpucc_gpu_cx_bcr",     11   }},
                            Package() { "CLOCK", Package() { "gpucc_gfx3d_clk",      11   }},
                        },

                        Package() { "PRELOAD_PSTATE", 0 },
                        Package() { "PREPARE_PSTATE", 0 },
                        Package() { "ABANDON_PSTATE", 0 },
                    },

                    Package()
                    {
                        "PSTATE_SET",
                        1,

                        Package()
                        {
                            "PSTATE",
                            0,

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                        1    }},

                            Package() { "CLOCK", Package() { "gpucc_gfx3d_clk",       9,        18   }},
                            Package() { "CLOCK", Package() { "gpucc_gfx3d_clk",       9,        20   }},

                            Package() { "FOOTSWITCH", Package() { "VDD_GPU_CX",        1    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_GPU_GX",        1    }},
                        },

                        Package()
                        {
                            "PSTATE",
                            1,
                        },

                        Package() { "PRELOAD_PSTATE", 1 },
                        Package() { "PREPARE_PSTATE", 1 },
                        Package() { "ABANDON_PSTATE", 1 },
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
            },
        })

        Name (P001,
            Package() { "PSTATE_ADJUST", Package() { 2, 6 }}
        )

        Name (P002,
            Package() { "PSTATE_ADJUST", Package() { 2, 7 }}
        )

        Name (P003,

            Package()
            {
                "PSTATE_SET",
                2,

                Package() { "PSTATE",   0,
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/cnoc",                   73000    }},
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                   648000    }},
                },

                Package() { "PSTATE",   1,
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/cnoc",                   73000    }},
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                   502000    }},
                },
                Package() { "PSTATE",   2,
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/cnoc",                   73000    }},
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                   401000    }},
                },

                Package() { "PSTATE",   3,
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/cnoc",                   35500    }},
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                   330000    }},
                },

                Package() { "PSTATE",   4,
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/cnoc",                   35500    }},
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                   249000    }},
                },

                Package() { "PSTATE",   5,
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/cnoc",                   35500    }},
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                   169000    }},
                },

                Package() { "PSTATE",   6,
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/cnoc",                       0    }},
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                        0    }},
                },

                Package() { "PREPARE_PSTATE", 3 },
                Package() { "ABANDON_PSTATE", 3 },
            }
        )

        Name (P004,

            Package()
            {
                "PSTATE_SET",
                2,

                Package() { "PSTATE",   0,
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/cnoc",                   73000    }},
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                   668000    }},
                },

                Package() { "PSTATE",   1,
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/cnoc",                   73000    }},
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                   594000    }},
                },

                Package() { "PSTATE",   2,
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/cnoc",                   73000    }},
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                   513000    }},
                },

                Package() { "PSTATE",   3,
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/cnoc",                   35500    }},
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                   412000    }},
                },

                Package() { "PSTATE",   4,
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/cnoc",                   35500    }},
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                   340000    }},
                },

                Package() { "PSTATE",   5,
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/cnoc",                   35500    }},
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                   255000    }},
                },

                Package() { "PSTATE",   6,
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/cnoc",                   35500    }},
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                   178000    }},
                },

                Package() { "PSTATE",   7,
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/cnoc",                       0    }},
                                           Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                        0    }},
                },

                Package() { "PREPARE_PSTATE", 4 },
                Package() { "ABANDON_PSTATE", 4 },
            }
        )

        Name (P005,

            Package()
            {
                "PSTATE_SET",
                3,

                Package() { "PSTATE",   0,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       14422400000,          0 }},
                },

                Package() { "PSTATE",   1,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       12425600000,          0 }},
                },
                Package() { "PSTATE",   2,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       10352000000,          0 }},
                },
                Package() { "PSTATE",   3,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       8124800000,          0 }},
                },
                Package() { "PSTATE",   4,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       6128000000,          0 }},
                },

                Package() { "PSTATE",   5,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       5436800000,          0 }},
                },
                Package() { "PSTATE",   6,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       4361600000,          0 }},
                },
                Package() { "PSTATE",   7,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       3286400000,          0 }},
                },
                Package() { "PSTATE",   8,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       2384000000,          0 }},
                },

                Package() { "PSTATE",   9,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       1584000000,          0 }},
                },
                Package() { "PSTATE",  10,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       1184000000,          0 }},
                },
                Package() { "PSTATE",  11,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",        784000000,          0 }},
                },
                Package() { "PSTATE",  12,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",                0,          0 }},
                },

                Package() { "PREPARE_PSTATE", 5 },
                Package() { "ABANDON_PSTATE", 5 },
            }
        )

        Name (P006,

            Package()
            {
                "PSTATE_SET",
                3,

                Package() { "PSTATE",   0,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       14422400000,          0 }},
                },

                Package() { "PSTATE",   1,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       12425600000,          0 }},
                },
                Package() { "PSTATE",   2,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       10352000000,          0 }},
                },
                Package() { "PSTATE",   3,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       8124800000,          0 }},
                },
                Package() { "PSTATE",   4,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       6128000000,          0 }},
                },

                Package() { "PSTATE",   5,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       5436800000,          0 }},
                },
                Package() { "PSTATE",   6,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       4361600000,          0 }},
                },
                Package() { "PSTATE",   7,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       3286400000,          0 }},
                },
                Package() { "PSTATE",   8,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       2384000000,          0 }},
                },

                Package() { "PSTATE",   9,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       1584000000,          0 }},
                },
                Package() { "PSTATE",  10,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",       1184000000,          0 }},
                },
                Package() { "PSTATE",  11,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",        784000000,          0 }},
                },
                Package() { "PSTATE",  12,
                                           Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_GFX3D",       "ICBID_SLAVE_EBI1",                0,          0 }},
                },

                Package() { "PREPARE_PSTATE", 5 },
                Package() { "ABANDON_PSTATE", 5 },
            }
        )

        If (LLess(\_SB.SIDV,0x00020000))
        {

            Store(P001, Index(DeRefOf(Index(DeRefOf(Index(DeRefOf(Index(DeRefOf(Index(GPCC, 0)), 2)), 3)), 2)), 8))
        }
        Else
        {

            Store(P002, Index(DeRefOf(Index(DeRefOf(Index(DeRefOf(Index(DeRefOf(Index(GPCC, 0)), 2)), 3)), 2)), 8))
        }

        If (LLess(\_SB.SIDV,0x00020000))
        {

            Store(P003, Index(DeRefOf(Index(DeRefOf(Index(GPCC, 0)), 2)), 9))
        }
        Else
        {

            Store(P004, Index(DeRefOf(Index(DeRefOf(Index(GPCC, 0)), 2)), 9))
        }

        If (LLess(\_SB.SIDV,0x00020000))
        {

            Store(P005, Index(DeRefOf(Index(DeRefOf(Index(GPCC, 0)), 2)), 10))
        }
        Else
        {

            Store(P006, Index(DeRefOf(Index(DeRefOf(Index(GPCC, 0)), 2)), 10))
        }

        Return (GPCC)
    }

    Method (G2MD)
    {
        Name (GPCC, Package()
        {
            Package()
            {
                "DEVICE",
                "\\_SB.GPU0",

                Package()
                {
                    "COMPONENT",
                    2,

                    Package()
                    {
                        "FSTATE",
                        0,
                    },

                    Package()
                    {
                        "FSTATE",
                        1,

                        Package()
                        {
                            "ENTER",

                            Package() { "PSTATE_SAVE" },
                            Package() { "PSTATE_ADJUST", Package() { 2, 9 }},
                            Package() { "PSTATE_ADJUST", Package() { 3, 41 }},

                            Package() { "CLOCK", Package() { "mmss_mdss_vsync_clk",    2   }},
                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_axi_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk", 2   }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",                  0    }},
                        },

                        Package()
                        {
                            "EXIT",

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              19200    }},

                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk", 1   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk", 1   }},
                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_axi_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_vsync_clk",    1   }},

                            Package() { "PSTATE_RESTORE" },
                        },
                    },

                    Package()
                    {
                        "FSTATE",
                        2,

                        Package()
                        {
                            "ENTER",

                            Package() { "PSTATE_SAVE" },
                            Package() { "PSTATE_ADJUST", Package() { 2, 9 }},
                            Package() { "PSTATE_ADJUST", Package() { 3, 41 }},

                            Package() { "CLOCK", Package() { "mmss_mdss_vsync_clk",    2   }},
                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_axi_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk", 2   }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",                  0    }},

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          2    }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",                  0    }},
                        },

                        Package()
                        {
                            "EXIT",

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          1    }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              19200    }},

                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk", 1   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk", 1   }},
                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_axi_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_vsync_clk",    1   }},

                            Package() { "PSTATE_RESTORE" },
                        },
                    },

                    Package() { "INIT_FSTATE", 0 },
                    Package() { "PRELOAD_FSTATE", 2 },
                    Package() { "ABANDON_FSTATE", 2 },

                    Package()
                    {
                        "PSTATE_SET",
                        0,

                        Package()
                        {
                            "PSTATE",
                            0,
                        },

                        Package() { "PRELOAD_PSTATE", 0 },
                        Package() { "PREPARE_PSTATE", 0 },
                        Package() { "ABANDON_PSTATE", 0 },
                    },

                    Package()
                    {
                        "PSTATE_SET",
                        1,

                        Package()
                        {
                            "PSTATE",
                            0,

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          1    }},
                        },

                        Package()
                        {
                            "PSTATE",
                            1,

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          2    }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",                  0    }},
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

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       412500000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  300000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            1,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       330000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  300000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            2,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       300000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  300000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            3,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       275000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  150000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            4,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       200000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  150000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            5,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       171428571,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",   75000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            6,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       150000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",   75000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            7,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       100000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",   75000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            8,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,        85714286,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",   75000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            9,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,               0,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",          0,          0 }},
                        },

                        Package() { "PRELOAD_PSTATE", 6 },
                        Package() { "PREPARE_PSTATE", 6 },
                        Package() { "ABANDON_PSTATE", 6 },
                    },

                    Package()
                    {
                        "PSTATE_SET",
                        3,

                        Package() { "PSTATE",   0,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       10100000000, 10100000000 }},
                        },
                        Package() { "PSTATE",   1,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       9700000000, 9700000000 }},
                        },
                        Package() { "PSTATE",   2,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       9300000000, 9300000000 }},
                        },
                        Package() { "PSTATE",   3,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       8900000000, 8900000000 }},
                        },
                        Package() { "PSTATE",   4,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       8500000000, 8500000000 }},
                        },
                        Package() { "PSTATE",   5,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       8100000000, 8100000000 }},
                        },
                        Package() { "PSTATE",   6,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       7700000000, 7700000000 }},
                        },
                        Package() { "PSTATE",   7,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       7300000000, 7300000000 }},
                        },
                        Package() { "PSTATE",   8,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       6900000000, 6900000000 }},
                        },
                        Package() { "PSTATE",   9,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       6500000000, 6500000000 }},
                        },
                        Package() { "PSTATE",  10,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       6100000000, 6100000000 }},
                        },
                        Package() { "PSTATE",  11,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       5700000000, 5700000000 }},
                        },

                        Package() { "PSTATE",  12,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       5300000000, 5300000000 }},
                        },
                        Package() { "PSTATE",  13,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       4900000000, 4900000000 }},
                        },
                        Package() { "PSTATE",  14,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       4500000000, 4500000000 }},
                        },
                        Package() { "PSTATE",  15,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       4100000000, 4100000000 }},
                        },
                        Package() { "PSTATE",  16,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       3700000000, 3700000000 }},
                        },
                        Package() { "PSTATE",  17,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       3300000000, 3300000000 }},
                        },
                        Package() { "PSTATE",  18,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2900000000, 2900000000 }},
                        },
                        Package() { "PSTATE",  19,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2500000000, 2500000000 }},
                        },
                        Package() { "PSTATE",  20,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2400000000, 2400000000 }},
                        },
                        Package() { "PSTATE",  21,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2300000000, 2300000000 }},
                        },
                        Package() { "PSTATE",  22,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2200000000, 2200000000 }},
                        },
                        Package() { "PSTATE",  23,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2100000000, 2100000000 }},
                        },
                        Package() { "PSTATE",  24,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2000000000, 2000000000 }},
                        },
                        Package() { "PSTATE",  25,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1900000000, 1900000000 }},
                        },
                        Package() { "PSTATE",  26,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1800000000, 1800000000 }},
                        },
                        Package() { "PSTATE",  27,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1700000000, 1700000000 }},
                        },
                        Package() { "PSTATE",  28,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1600000000, 1600000000 }},
                        },
                        Package() { "PSTATE",  29,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1500000000, 1500000000 }},
                        },
                        Package() { "PSTATE",  30,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1400000000, 1400000000 }},
                        },
                        Package() { "PSTATE",  31,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1300000000, 1300000000 }},
                        },
                        Package() { "PSTATE",  32,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1200000000, 1200000000 }},
                        },
                        Package() { "PSTATE",  33,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1100000000, 1100000000 }},
                        },
                        Package() { "PSTATE",  34,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1000000000, 1000000000 }},
                        },
                        Package() { "PSTATE",  35,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        900000000,  900000000 }},
                        },
                        Package() { "PSTATE",  36,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        800000000,  800000000 }},
                        },
                        Package() { "PSTATE",  37,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        700000000,  700000000 }},
                        },
                        Package() { "PSTATE",  38,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        600000000,  600000000 }},
                        },
                        Package() { "PSTATE",  39,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        500000000,  500000000 }},
                        },
                        Package() { "PSTATE",  40,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        400000000,  400000000 }},
                        },
                        Package() { "PSTATE",  41,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",                0,          0 }},
                        },
                    },
                },
            },
        })

        Return (GPCC)
    }

    Method (G3MD)
    {
        Name (GPCC, Package()
        {
            Package()
            {
                "DEVICE",
                "\\_SB.GPU0",

                Package()
                {
                    "COMPONENT",
                    3,

                    Package()
                    {
                        "FSTATE",
                        0,
                    },

                    Package()
                    {
                        "FSTATE",
                        1,

                        Package()
                        {
                            "ENTER",

                            Package() { "PSTATE_SAVE" },
                            Package() { "PSTATE_ADJUST", Package() { 2, 4 }},
                            Package() { "PSTATE_ADJUST", Package() { 3, 41 }},

                            Package() { "CLOCK", Package() { "mmss_mdss_vsync_clk",    2   }},
                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_axi_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_rot_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk", 2   }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",                  0    }},
                        },

                        Package()
                        {
                            "EXIT",

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              19200    }},

                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk", 1   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk", 1   }},
                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_axi_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_rot_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_vsync_clk",    1   }},

                            Package() { "PSTATE_RESTORE" },
                            Package() { "PSTATE_ADJUST", Package() { 2, 3 }},
                        },
                    },

                    Package()
                    {
                        "FSTATE",
                        2,

                        Package()
                        {
                            "ENTER",

                            Package() { "PSTATE_SAVE" },
                            Package() { "PSTATE_ADJUST", Package() { 2, 4 }},
                            Package() { "PSTATE_ADJUST", Package() { 3, 41 }},

                            Package() { "CLOCK", Package() { "mmss_mdss_vsync_clk",    2   }},
                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_axi_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_rot_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk", 2   }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",                  0    }},

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          2    }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",                  0    }},
                        },

                        Package()
                        {
                            "EXIT",

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          1    }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              19200    }},

                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk", 1   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk", 1   }},
                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_axi_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_rot_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_vsync_clk",    1   }},

                            Package() { "PSTATE_RESTORE" },
                            Package() { "PSTATE_ADJUST", Package() { 2, 3 }},
                        },
                    },

                    Package() { "INIT_FSTATE", 0 },
                    Package() { "PRELOAD_FSTATE", 2 },
                    Package() { "ABANDON_FSTATE", 2 },

                    Package()
                    {
                        "PSTATE_SET",
                        0,

                        Package()
                        {
                            "PSTATE",
                            0,
                        },

                        Package() { "PRELOAD_PSTATE", 0 },
                        Package() { "PREPARE_PSTATE", 0 },
                        Package() { "ABANDON_PSTATE", 0 },
                    },

                    Package()
                    {
                        "PSTATE_SET",
                        1,

                        Package()
                        {
                            "PSTATE",
                            0,

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          1    }},
                        },

                        Package()
                        {
                            "PSTATE",
                            1,

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          2    }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",                  0    }},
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

                            Package() { "CLOCK", Package() { "mmss_mdss_rot_clk",     3,       412500000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  300000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            1,

                            Package() { "CLOCK", Package() { "mmss_mdss_rot_clk",     3,       330000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  300000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            2,

                            Package() { "CLOCK", Package() { "mmss_mdss_rot_clk",     3,       275000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  150000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            3,

                            Package() { "CLOCK", Package() { "mmss_mdss_rot_clk",     3,       171428571,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",   75000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            4,

                            Package() { "CLOCK", Package() { "mmss_mdss_rot_clk",     3,               0,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",          0,          0 }},
                        },

                        Package() { "PRELOAD_PSTATE", 3 },
                        Package() { "PREPARE_PSTATE", 3 },
                        Package() { "ABANDON_PSTATE", 3 },
                    },

                    Package()
                    {
                        "PSTATE_SET",
                        3,

                        Package() { "PSTATE",   0,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       10100000000, 10100000000 }},
                        },
                        Package() { "PSTATE",   1,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       9700000000, 9700000000 }},
                        },
                        Package() { "PSTATE",   2,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       9300000000, 9300000000 }},
                        },
                        Package() { "PSTATE",   3,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       8900000000, 8900000000 }},
                        },
                        Package() { "PSTATE",   4,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       8500000000, 8500000000 }},
                        },
                        Package() { "PSTATE",   5,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       8100000000, 8100000000 }},
                        },
                        Package() { "PSTATE",   6,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       7700000000, 7700000000 }},
                        },
                        Package() { "PSTATE",   7,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       7300000000, 7300000000 }},
                        },
                        Package() { "PSTATE",   8,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       6900000000, 6900000000 }},
                        },
                        Package() { "PSTATE",   9,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       6500000000, 6500000000 }},
                        },
                        Package() { "PSTATE",  10,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       6100000000, 6100000000 }},
                        },
                        Package() { "PSTATE",  11,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       5700000000, 5700000000 }},
                        },

                        Package() { "PSTATE",  12,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       5300000000, 5300000000 }},
                        },
                        Package() { "PSTATE",  13,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       4900000000, 4900000000 }},
                        },
                        Package() { "PSTATE",  14,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       4500000000, 4500000000 }},
                        },
                        Package() { "PSTATE",  15,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       4100000000, 4100000000 }},
                        },
                        Package() { "PSTATE",  16,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       3700000000, 3700000000 }},
                        },
                        Package() { "PSTATE",  17,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       3300000000, 3300000000 }},
                        },
                        Package() { "PSTATE",  18,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2900000000, 2900000000 }},
                        },
                        Package() { "PSTATE",  19,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2500000000, 2500000000 }},
                        },
                        Package() { "PSTATE",  20,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2400000000, 2400000000 }},
                        },
                        Package() { "PSTATE",  21,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2300000000, 2300000000 }},
                        },
                        Package() { "PSTATE",  22,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2200000000, 2200000000 }},
                        },
                        Package() { "PSTATE",  23,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2100000000, 2100000000 }},
                        },
                        Package() { "PSTATE",  24,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2000000000, 2000000000 }},
                        },
                        Package() { "PSTATE",  25,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1900000000, 1900000000 }},
                        },
                        Package() { "PSTATE",  26,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1800000000, 1800000000 }},
                        },
                        Package() { "PSTATE",  27,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1700000000, 1700000000 }},
                        },
                        Package() { "PSTATE",  28,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1600000000, 1600000000 }},
                        },
                        Package() { "PSTATE",  29,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1500000000, 1500000000 }},
                        },
                        Package() { "PSTATE",  30,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1400000000, 1400000000 }},
                        },
                        Package() { "PSTATE",  31,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1300000000, 1300000000 }},
                        },
                        Package() { "PSTATE",  32,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1200000000, 1200000000 }},
                        },
                        Package() { "PSTATE",  33,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1100000000, 1100000000 }},
                        },
                        Package() { "PSTATE",  34,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1000000000, 1000000000 }},
                        },
                        Package() { "PSTATE",  35,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        900000000,  900000000 }},
                        },
                        Package() { "PSTATE",  36,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        800000000,  800000000 }},
                        },
                        Package() { "PSTATE",  37,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        700000000,  700000000 }},
                        },
                        Package() { "PSTATE",  38,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        600000000,  600000000 }},
                        },
                        Package() { "PSTATE",  39,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        500000000,  500000000 }},
                        },
                        Package() { "PSTATE",  40,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        400000000,  400000000 }},
                        },
                        Package() { "PSTATE",  41,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",                0,          0 }},
                        },
                    },
                },
            },
        })

        Return (GPCC)
    }

    Method (G4MD)
    {
        Name (GPCC, Package()
        {
            Package()
            {
                "DEVICE",
                "\\_SB.GPU0",

                Package()
                {
                    "COMPONENT",
                    4,

                    Package()
                    {
                        "FSTATE",
                        0,
                    },

                    Package()
                    {
                        "FSTATE",
                        1,

                        Package()
                        {
                            "ENTER",

                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     2   }},
                            Package() { "CLOCK", Package() { "mmss_video_maxi_clk",     2   }},
                            Package() { "CLOCK", Package() { "mmss_video_axi_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_video_ahb_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_ahb_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_maxi_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk",  2   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk",  2   }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",                  0    }},
                        },

                        Package()
                        {
                            "EXIT",

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              19200    }},

                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_maxi_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_ahb_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_video_ahb_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_video_axi_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_video_maxi_clk",     1   }},
                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     1   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 1   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 1   }},
                        },
                    },

                    Package()
                    {
                        "FSTATE",
                        2,

                        Package()
                        {
                            "ENTER",

                            Package() { "PSTATE_SAVE" },
                            Package() { "PSTATE_ADJUST", Package() { 2, 5 }},
                            Package() { "PSTATE_ADJUST", Package() { 3, 60 }},

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     9,        19   }},
                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     9,        21   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 9,        19   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 9,        21   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 9,        19   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 9,        21   }},

                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     2   }},
                            Package() { "CLOCK", Package() { "mmss_video_maxi_clk",     2   }},
                            Package() { "CLOCK", Package() { "mmss_video_axi_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_video_ahb_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_ahb_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_maxi_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk",  2   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk",  2   }},

                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE0", 4    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE0", 2    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE1", 4    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE1", 2    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_TOP",      2    }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",                  0    }},
                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",                  0    }},
                        },

                        Package()
                        {
                            "EXIT",

                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_TOP",      1    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE0", 1    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE0", 3    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE1", 1    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE1", 3    }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},
                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              19200    }},
                            Package() { "PSTATE_ADJUST", Package() { 0, 0 }},

                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_maxi_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_ahb_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_video_ahb_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_video_axi_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_video_maxi_clk",     1   }},
                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     1   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 1   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 1   }},

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     9,        18   }},
                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     9,        20   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 9,        18   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 9,        20   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 9,        18   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 9,        20   }},

                            Package() { "PSTATE_RESTORE" },
                        },
                    },

                    Package() { "INIT_FSTATE", 0 },
                    Package() { "PRELOAD_FSTATE", 2 },
                    Package() { "ABANDON_FSTATE", 2 },

                    Package()
                    {
                        "PSTATE_SET",
                        0,

                        Package()
                        {
                            "PSTATE",
                            0,
                        },

                        Package()
                        {
                            "PSTATE",
                            1,

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     9,        19   }},
                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     9,        21   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 9,        19   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 9,        21   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 9,        19   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 9,        21   }},

                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk",10   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk",10   }},
                            Package() { "CLOCK", Package() { "mmss_video_core_clk",    10   }},
                            Package() { "CLOCK", Package() { "mmss_video_maxi_clk",    10   }},
                            Package() { "CLOCK", Package() { "mmss_video_axi_clk",     10   }},
                            Package() { "CLOCK", Package() { "mmss_video_ahb_clk",     10   }},

                            Package()
                            {
                                "DELAY",
                                Package()
                                {
                                    1,
                                }
                            },

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",    11   }},
                            Package() { "CLOCK", Package() { "mmss_video_axi_clk",     11   }},
                            Package() { "CLOCK", Package() { "mmss_video_ahb_clk",     11   }},
                            Package() { "CLOCK", Package() { "mmss_video_maxi_clk",    11   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk",11   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk",11   }},

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     9,        18   }},
                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     9,        20   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 9,        18   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 9,        20   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 9,        18   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 9,        20   }},
                        },

                        Package() { "PRELOAD_PSTATE", 1 },
                        Package() { "PREPARE_PSTATE", 0 },
                        Package() { "ABANDON_PSTATE", 1 },
                    },

                    Package()
                    {
                        "PSTATE_SET",
                        1,

                        Package()
                        {
                            "PSTATE",
                            0,

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},
                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              19200    }},

                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_TOP",      1    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE0", 1    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE0", 3    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE1", 1    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE1", 3    }},
                        },

                        Package()
                        {
                            "PSTATE",
                            1,

                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_TOP",      2    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE0", 4    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE0", 2    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE1", 4    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE1", 2    }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",                  0    }},
                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",                  0    }},
                        },

                        Package() { "PRELOAD_PSTATE", 1 },
                        Package() { "PREPARE_PSTATE", 1 },
                        Package() { "ABANDON_PSTATE", 1 },
                    },

                    Package()
                    {
                        "PSTATE_SET",
                        2,

                        Package()
                        {
                            "PSTATE",
                            0,

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     3,       533000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 3,       533000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 3,       533000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_maxi_clk",      3,       406000000,       3   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_VENUS_CFG",   300000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            1,

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     3,       444000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 3,       444000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 3,       444000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_maxi_clk",      3,       323000000,       3   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_VENUS_CFG",   300000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            2,

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     3,       355000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 3,       355000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 3,       355000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_maxi_clk",      3,       171000000,       3   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_VENUS_CFG",   150000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            3,

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     3,       269000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 3,       269000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 3,       269000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_maxi_clk",      3,       171000000,       3   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_VENUS_CFG",   150000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            4,

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     3,       200000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 3,       200000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 3,       200000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_maxi_clk",      3,        75000000,       3   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_VENUS_CFG",    75000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            5,

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     3,               0,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 3,               0,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 3,               0,       3   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_maxi_clk",      3,               0,       3   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_VENUS_CFG",           0,          0 }},
                        },

                        Package() { "PRELOAD_PSTATE", 4 },
                        Package() { "PREPARE_PSTATE", 4 },
                        Package() { "ABANDON_PSTATE", 4 },
                    },

                    Package()
                    {
                        "PSTATE_SET",
                        3,

                        Package() { "PSTATE",   0,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       12000000000, 12000000000 }},
                        },
                        Package() { "PSTATE",   1,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       11800000000, 11800000000 }},
                        },
                        Package() { "PSTATE",   2,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       11600000000, 11600000000 }},
                        },
                        Package() { "PSTATE",   3,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       11400000000, 11400000000 }},
                        },
                        Package() { "PSTATE",   4,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       11200000000, 11200000000 }},
                        },
                        Package() { "PSTATE",   5,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       11000000000, 11000000000 }},
                        },
                        Package() { "PSTATE",   6,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       10800000000, 10800000000 }},
                        },
                        Package() { "PSTATE",   7,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       10600000000, 10600000000 }},
                        },
                        Package() { "PSTATE",   8,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       10400000000, 10400000000 }},
                        },
                        Package() { "PSTATE",   9,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       10200000000, 10200000000 }},
                        },
                        Package() { "PSTATE",  10,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       10000000000, 10000000000 }},
                        },
                        Package() { "PSTATE",  11,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       9800000000, 9800000000 }},
                        },
                        Package() { "PSTATE",  12,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       9600000000, 9600000000 }},
                        },
                        Package() { "PSTATE",  13,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       9400000000, 9400000000 }},
                        },
                        Package() { "PSTATE",  14,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       9200000000, 9200000000 }},
                        },
                        Package() { "PSTATE",  15,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       9000000000, 9000000000 }},
                        },
                        Package() { "PSTATE",  16,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       8800000000, 8800000000 }},
                        },
                        Package() { "PSTATE",  17,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       8600000000, 8600000000 }},
                        },
                        Package() { "PSTATE",  18,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       8400000000, 8400000000 }},
                        },
                        Package() { "PSTATE",  19,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       8200000000, 8200000000 }},
                        },
                        Package() { "PSTATE",  20,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       8000000000, 8000000000 }},
                        },
                        Package() { "PSTATE",  21,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       7800000000, 7800000000 }},
                        },
                        Package() { "PSTATE",  22,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       7600000000, 7600000000 }},
                        },
                        Package() { "PSTATE",  23,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       7400000000, 7400000000 }},
                        },
                        Package() { "PSTATE",  24,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       7200000000, 7200000000 }},
                        },
                        Package() { "PSTATE",  25,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       7000000000, 7000000000 }},
                        },
                        Package() { "PSTATE",  26,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       6800000000, 6800000000 }},
                        },
                        Package() { "PSTATE",  27,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       6600000000, 6600000000 }},
                        },
                        Package() { "PSTATE",  28,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       6400000000, 6400000000 }},
                        },
                        Package() { "PSTATE",  29,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       6200000000, 6200000000 }},
                        },
                        Package() { "PSTATE",  30,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       6000000000, 6000000000 }},
                        },
                        Package() { "PSTATE",  31,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       5800000000, 5800000000 }},
                        },
                        Package() { "PSTATE",  32,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       5600000000, 5600000000 }},
                        },
                        Package() { "PSTATE",  33,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       5400000000, 5400000000 }},
                        },
                        Package() { "PSTATE",  34,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       5200000000, 5200000000 }},
                        },
                        Package() { "PSTATE",  35,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       5000000000, 5000000000 }},
                        },
                        Package() { "PSTATE",  36,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       4800000000, 4800000000 }},
                        },
                        Package() { "PSTATE",  37,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       4600000000, 4600000000 }},
                        },
                        Package() { "PSTATE",  38,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       4400000000, 4400000000 }},
                        },
                        Package() { "PSTATE",  39,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       4200000000, 4200000000 }},
                        },
                        Package() { "PSTATE",  40,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       4000000000, 4000000000 }},
                        },
                        Package() { "PSTATE",  41,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       3800000000, 3800000000 }},
                        },
                        Package() { "PSTATE",  42,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       3600000000, 3600000000 }},
                        },
                        Package() { "PSTATE",  43,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       3400000000, 3400000000 }},
                        },
                        Package() { "PSTATE",  44,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       3200000000, 3200000000 }},
                        },
                        Package() { "PSTATE",  45,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       3000000000, 3000000000 }},
                        },
                        Package() { "PSTATE",  46,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       2800000000, 2800000000 }},
                        },
                        Package() { "PSTATE",  47,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       2600000000, 2600000000 }},
                        },
                        Package() { "PSTATE",  48,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       2400000000, 2400000000 }},
                        },
                        Package() { "PSTATE",  49,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       2200000000, 2200000000 }},
                        },
                        Package() { "PSTATE",  50,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       2000000000, 2000000000 }},
                        },
                        Package() { "PSTATE",  51,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       1800000000, 1800000000 }},
                        },
                        Package() { "PSTATE",  52,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       1600000000, 1600000000 }},
                        },
                        Package() { "PSTATE",  53,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       1400000000, 1400000000 }},
                        },
                        Package() { "PSTATE",  54,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       1200000000, 1200000000 }},
                        },
                        Package() { "PSTATE",  55,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       1000000000, 1000000000 }},
                        },

                        Package() { "PSTATE",  56,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",        800000000,  800000000 }},
                        },
                        Package() { "PSTATE",  57,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",        600000000,  600000000 }},
                        },

                        Package() { "PSTATE",  58,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",        400000000,  400000000 }},
                        },
                        Package() { "PSTATE",  59,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",        200000000,  200000000 }},
                        },
                        Package() { "PSTATE",  60,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",                0,          0 }},
                        },

                        Package() { "PRELOAD_PSTATE", 58 },
                        Package() { "PREPARE_PSTATE", 58 },
                        Package() { "ABANDON_PSTATE", 58 },
                    },
                },
            },
        })

        Return (GPCC)
    }

    Method (G5MD)
    {
        Name (GPCC, Package()
        {
            Package()
            {
                "DEVICE",
                "\\_SB.GPU0",

                Package()
                {
                    "COMPONENT",
                    5,

                    Package()
                    {
                        "FSTATE",
                        0,
                    },

                    Package()
                    {
                        "FSTATE",
                        1,
                    },

                    Package() { "INIT_FSTATE", 0 },
                    Package() { "PRELOAD_FSTATE", 0 },
                    Package() { "ABANDON_FSTATE", 0 },

                    Package()
                    {
                        "PSTATE_SET",
                        0,

                        Package()
                        {
                            "PSTATE",
                            0,
                        },

                        Package()
                        {
                            "PSTATE",
                            1,
                        },

                        Package() { "PRELOAD_PSTATE", 0 },
                        Package() { "PREPARE_PSTATE", 0 },
                        Package() { "ABANDON_PSTATE", 0 },
                    },

                    Package()
                    {
                        "PSTATE_SET",
                        1,

                        Package()
                        {
                            "PSTATE",
                            0,
                        },

                        Package()
                        {
                            "PSTATE",
                            1,
                        },

                        Package() { "PRELOAD_PSTATE", 0 },
                        Package() { "PREPARE_PSTATE", 1 },
                        Package() { "ABANDON_PSTATE", 0 },
                    },

                    Package()
                    {
                        "PSTATE_SET",
                        2,

                        Package()
                        {
                            "PSTATE",
                            0,
                        },

                        Package() { "PRELOAD_PSTATE", 0 },
                        Package() { "PREPARE_PSTATE", 0 },
                        Package() { "ABANDON_PSTATE", 0 },
                    },
                },
            },
        })

        Return (GPCC)
    }

    Method (G6MD)
    {
        Name (GPCC, Package()
        {
            Package()
            {
                "DEVICE",
                "\\_SB.GPU0",

                Package()
                {
                    "COMPONENT",
                    6,

                    Package()
                    {
                        "FSTATE",
                        0,
                    },

                    Package()
                    {
                        "FSTATE",
                        1,

                        Package()
                        {
                            "ENTER",

                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     2   }},
                            Package() { "CLOCK", Package() { "mmss_video_maxi_clk",     2   }},
                            Package() { "CLOCK", Package() { "mmss_video_axi_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_video_ahb_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_ahb_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_maxi_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk",  2   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk",  2   }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",                  0    }},
                        },

                        Package()
                        {
                            "EXIT",

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              19200    }},

                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_maxi_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_ahb_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_video_ahb_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_video_axi_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_video_maxi_clk",     1   }},
                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     1   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 1   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 1   }},
                        },
                    },

                    Package()
                    {
                        "FSTATE",
                        2,

                        Package()
                        {
                            "ENTER",

                            Package() { "PSTATE_SAVE" },
                            Package() { "PSTATE_ADJUST", Package() { 2, 5 }},
                            Package() { "PSTATE_ADJUST", Package() { 3, 60 }},

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     9,        19   }},
                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     9,        21   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 9,        19   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 9,        21   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 9,        19   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 9,        21   }},

                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     2   }},
                            Package() { "CLOCK", Package() { "mmss_video_maxi_clk",     2   }},
                            Package() { "CLOCK", Package() { "mmss_video_axi_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_video_ahb_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_ahb_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_maxi_clk",      2   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk",  2   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk",  2   }},

                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE0", 4    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE0", 2    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE1", 4    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE1", 2    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_TOP",      2    }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",                  0    }},
                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",                  0    }},
                        },

                        Package()
                        {
                            "EXIT",

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},
                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              19200    }},

                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_TOP",      1    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE0", 1    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE0", 3    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE1", 1    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE1", 3    }},
                            Package() { "PSTATE_ADJUST", Package() { 0, 0 }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},
                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              19200    }},

                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_maxi_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_ahb_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_video_ahb_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_video_axi_clk",      1   }},
                            Package() { "CLOCK", Package() { "mmss_video_maxi_clk",     1   }},
                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     1   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 1   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 1   }},

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     9,        18   }},
                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     9,        20   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 9,        18   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 9,        20   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 9,        18   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 9,        20   }},

                            Package() { "PSTATE_RESTORE" },
                        },
                    },

                    Package() { "INIT_FSTATE", 0 },
                    Package() { "PRELOAD_FSTATE", 2 },
                    Package() { "ABANDON_FSTATE", 2 },

                    Package()
                    {
                        "PSTATE_SET",
                        0,

                        Package()
                        {
                            "PSTATE",
                            0,
                        },

                        Package()
                        {
                            "PSTATE",
                            1,

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     9,        19   }},
                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     9,        21   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 9,        19   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 9,        21   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 9,        19   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 9,        21   }},

                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk",10   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk",10   }},
                            Package() { "CLOCK", Package() { "mmss_video_core_clk",    10   }},
                            Package() { "CLOCK", Package() { "mmss_video_maxi_clk",    10   }},
                            Package() { "CLOCK", Package() { "mmss_video_axi_clk",     10   }},
                            Package() { "CLOCK", Package() { "mmss_video_ahb_clk",     10   }},

                            Package()
                            {
                                "DELAY",
                                Package()
                                {
                                    1,
                                }
                            },

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",    11   }},
                            Package() { "CLOCK", Package() { "mmss_video_axi_clk",     11   }},
                            Package() { "CLOCK", Package() { "mmss_video_ahb_clk",     11   }},
                            Package() { "CLOCK", Package() { "mmss_video_maxi_clk",    11   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk",11   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk",11   }},

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     9,        18   }},
                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     9,        20   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 9,        18   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 9,        20   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 9,        18   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 9,        20   }},
                        },

                        Package() { "PRELOAD_PSTATE", 1 },
                        Package() { "PREPARE_PSTATE", 0 },
                        Package() { "ABANDON_PSTATE", 1 },
                    },

                    Package()
                    {
                        "PSTATE_SET",
                        1,

                        Package()
                        {
                            "PSTATE",
                            0,

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},
                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              19200    }},

                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_TOP",      1    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE0", 1    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE0", 3    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE1", 1    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE1", 3    }},
                        },

                        Package()
                        {
                            "PSTATE",
                            1,

                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_TOP",      2    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE0", 4    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE0", 2    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE1", 4    }},
                            Package() { "FOOTSWITCH", Package() { "VDD_VIDEO_SUBCORE1", 2    }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",                  0    }},
                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",                  0    }},
                        },

                        Package() { "PRELOAD_PSTATE", 1 },
                        Package() { "PREPARE_PSTATE", 1 },
                        Package() { "ABANDON_PSTATE", 1 },
                    },

                    Package()
                    {
                        "PSTATE_SET",
                        2,

                        Package()
                        {
                            "PSTATE",
                            0,

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     3,       533000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 3,       533000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 3,       533000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_maxi_clk",      3,       406000000,       3   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_VENUS_CFG",   300000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            1,

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     3,       444000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 3,       444000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 3,       444000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_maxi_clk",      3,       323000000,       3   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_VENUS_CFG",   300000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            2,

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     3,       355000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 3,       355000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 3,       355000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_maxi_clk",      3,       171000000,       3   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_VENUS_CFG",   150000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            3,

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     3,       269000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 3,       269000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 3,       269000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_maxi_clk",      3,       171000000,       3   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_VENUS_CFG",   150000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            4,

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     3,       200000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 3,       200000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 3,       200000000,       3   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_maxi_clk",      3,        75000000,       3   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_VENUS_CFG",    75000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            5,

                            Package() { "CLOCK", Package() { "mmss_video_core_clk",     3,               0,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore0_clk", 3,               0,       3   }},
                            Package() { "CLOCK", Package() { "mmss_video_subcore1_clk", 3,               0,       3   }},
                            Package() { "CLOCK", Package() { "mmss_vmem_maxi_clk",      3,               0,       3   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_VENUS_CFG",           0,          0 }},
                        },

                        Package() { "PRELOAD_PSTATE", 4 },
                        Package() { "PREPARE_PSTATE", 4 },
                        Package() { "ABANDON_PSTATE", 4 },
                    },

                    Package()
                    {
                        "PSTATE_SET",
                        3,

                        Package() { "PSTATE",   0,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       12000000000,          0 }},
                        },
                        Package() { "PSTATE",   1,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       11800000000,          0 }},
                        },
                        Package() { "PSTATE",   2,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       11600000000,          0 }},
                        },
                        Package() { "PSTATE",   3,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       11400000000,          0 }},
                        },
                        Package() { "PSTATE",   4,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       11200000000,          0 }},
                        },
                        Package() { "PSTATE",   5,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       11000000000,          0 }},
                        },
                        Package() { "PSTATE",   6,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       10800000000,          0 }},
                        },
                        Package() { "PSTATE",   7,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       10600000000,          0 }},
                        },
                        Package() { "PSTATE",   8,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       10400000000,          0 }},
                        },
                        Package() { "PSTATE",   9,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       10200000000,          0 }},
                        },
                        Package() { "PSTATE",  10,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       10000000000,          0 }},
                        },
                        Package() { "PSTATE",  11,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       9800000000,          0 }},
                        },
                        Package() { "PSTATE",  12,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       9600000000,          0 }},
                        },
                        Package() { "PSTATE",  13,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       9400000000,          0 }},
                        },
                        Package() { "PSTATE",  14,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       9200000000,          0 }},
                        },
                        Package() { "PSTATE",  15,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       9000000000,          0 }},
                        },
                        Package() { "PSTATE",  16,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       8800000000,          0 }},
                        },
                        Package() { "PSTATE",  17,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       8600000000,          0 }},
                        },
                        Package() { "PSTATE",  18,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       8400000000,          0 }},
                        },
                        Package() { "PSTATE",  19,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       8200000000,          0 }},
                        },
                        Package() { "PSTATE",  20,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       8000000000,          0 }},
                        },
                        Package() { "PSTATE",  21,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       7800000000,          0 }},
                        },
                        Package() { "PSTATE",  22,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       7600000000,          0 }},
                        },
                        Package() { "PSTATE",  23,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       7400000000,          0 }},
                        },
                        Package() { "PSTATE",  24,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       7200000000,          0 }},
                        },
                        Package() { "PSTATE",  25,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       7000000000,          0 }},
                        },
                        Package() { "PSTATE",  26,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       6800000000,          0 }},
                        },
                        Package() { "PSTATE",  27,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       6600000000,          0 }},
                        },
                        Package() { "PSTATE",  28,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       6400000000,          0 }},
                        },
                        Package() { "PSTATE",  29,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       6200000000,          0 }},
                        },
                        Package() { "PSTATE",  30,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       6000000000,          0 }},
                        },
                        Package() { "PSTATE",  31,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       5800000000,          0 }},
                        },
                        Package() { "PSTATE",  32,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       5600000000,          0 }},
                        },
                        Package() { "PSTATE",  33,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       5400000000,          0 }},
                        },
                        Package() { "PSTATE",  34,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       5200000000,          0 }},
                        },
                        Package() { "PSTATE",  35,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       5000000000,          0 }},
                        },
                        Package() { "PSTATE",  36,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       4800000000,          0 }},
                        },
                        Package() { "PSTATE",  37,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       4600000000,          0 }},
                        },
                        Package() { "PSTATE",  38,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       4400000000,          0 }},
                        },
                        Package() { "PSTATE",  39,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       4200000000,          0 }},
                        },
                        Package() { "PSTATE",  40,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       4000000000,          0 }},
                        },
                        Package() { "PSTATE",  41,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       3800000000,          0 }},
                        },
                        Package() { "PSTATE",  42,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       3600000000,          0 }},
                        },
                        Package() { "PSTATE",  43,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       3400000000,          0 }},
                        },
                        Package() { "PSTATE",  44,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       3200000000,          0 }},
                        },
                        Package() { "PSTATE",  45,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       3000000000,          0 }},
                        },
                        Package() { "PSTATE",  46,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       2800000000,          0 }},
                        },
                        Package() { "PSTATE",  47,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       2600000000,          0 }},
                        },
                        Package() { "PSTATE",  48,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       2400000000,          0 }},
                        },
                        Package() { "PSTATE",  49,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       2200000000,          0 }},
                        },
                        Package() { "PSTATE",  50,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       2000000000,          0 }},
                        },
                        Package() { "PSTATE",  51,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       1800000000,          0 }},
                        },
                        Package() { "PSTATE",  52,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       1600000000,          0 }},
                        },
                        Package() { "PSTATE",  53,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       1400000000,          0 }},
                        },
                        Package() { "PSTATE",  54,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       1200000000,          0 }},
                        },
                        Package() { "PSTATE",  55,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",       1000000000,          0 }},
                        },

                        Package() { "PSTATE",  56,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",        800000000,          0 }},
                        },
                        Package() { "PSTATE",  57,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",        600000000,          0 }},
                        },

                        Package() { "PSTATE",  58,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",        400000000,          0 }},
                        },
                        Package() { "PSTATE",  59,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",        200000000,          0 }},
                        },
                        Package() { "PSTATE",  60,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_VIDEO",       "ICBID_SLAVE_EBI1",                0,          0 }},
                        },

                        Package() { "PRELOAD_PSTATE", 58 },
                        Package() { "PREPARE_PSTATE", 58 },
                        Package() { "ABANDON_PSTATE", 58 },
                    },
                },
            },
        })

        Return (GPCC)
    }

    Method (G7MD)
    {
        Name (GPCC, Package()
        {
            Package()
            {
                "DEVICE",
                "\\_SB.GPU0",

                Package()
                {
                    "COMPONENT",
                    7,

                    Package()
                    {
                        "FSTATE",
                        0,
                    },

                    Package()
                    {
                        "FSTATE",
                        1,

                        Package()
                        {
                            "ENTER",

                            Package() { "PSTATE_SAVE" },
                            Package() { "PSTATE_ADJUST", Package() { 3, 9 }},
                            Package() { "PSTATE_ADJUST", Package() { 4, 41 }},
                            Package() { "PSTATE_ADJUST", Package() { 2, 4 }},

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          2    }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",                  0    }},
                        },

                        Package()
                        {
                            "EXIT",

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          1    }},

                            Package() { "PSTATE_RESTORE" },
                        },
                    },

                    Package() { "INIT_FSTATE", 1 },
                    Package() { "PRELOAD_FSTATE", 0 },
                    Package() { "ABANDON_FSTATE", 0 },

                    Package()
                    {
                        "PSTATE_SET",
                        0,

                        Package()
                        {
                            "PSTATE",
                            0,
                        },

                        Package() { "PRELOAD_PSTATE", 0 },
                        Package() { "PREPARE_PSTATE", 0 },
                        Package() { "ABANDON_PSTATE", 0 },
                    },

                    Package()
                    {
                        "PSTATE_SET",
                        1,

                        Package()
                        {
                            "PSTATE",
                            0,

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          1    }},
                        },

                        Package()
                        {
                            "PSTATE",
                            1,

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          2    }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",                  0    }},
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

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              19200    }},

                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk",    1   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk",    1   }},
                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_axi_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_vsync_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk0_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc0_clk",        1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_intf_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk1_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc1_clk",        1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_intf_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_extpclk_clk",     1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_dp_ahb_clk", 1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_clk",        1   }},
                        },

                        Package()
                        {
                            "PSTATE",
                            1,

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              19200    }},

                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk",    1   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk",    1   }},
                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_axi_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_vsync_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk0_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc0_clk",        1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_intf_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk1_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc1_clk",        1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_intf_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_extpclk_clk",     2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_dp_ahb_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_clk",        2   }},
                        },

                        Package()
                        {
                            "PSTATE",
                            2,

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              19200    }},

                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk",    1   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk",    1   }},
                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_axi_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_vsync_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk0_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc0_clk",        1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_intf_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk1_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc1_clk",        2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_intf_clk",  2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_extpclk_clk",     2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_dp_ahb_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_clk",        2   }},
                        },

                        Package()
                        {
                            "PSTATE",
                            3,

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              19200    }},

                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk",    1   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk",    1   }},
                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_axi_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_vsync_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk0_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc0_clk",        2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_intf_clk",  2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk1_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc1_clk",        1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_intf_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_extpclk_clk",     2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_dp_ahb_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_clk",        2   }},
                        },

                        Package()
                        {
                            "PSTATE",
                            4,

                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",         2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",         2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_axi_clk",         2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",         2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_vsync_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk0_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc0_clk",        2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_intf_clk",  2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk1_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc1_clk",        2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_intf_clk",  2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_extpclk_clk",     2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_dp_ahb_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_clk",        2   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk",    2   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk",    2   }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",                  0    }},
                        },

                        Package() { "PRELOAD_PSTATE", 0 },
                        Package() { "PREPARE_PSTATE", 0 },
                        Package() { "ABANDON_PSTATE", 0 },
                    },

                    Package()
                    {
                        "PSTATE_SET",
                        3,

                        Package()
                        {
                            "PSTATE",
                            0,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       412500000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  300000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            1,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       330000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  300000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            2,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       300000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  300000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            3,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       275000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  150000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            4,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       200000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  150000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            5,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       171428571,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",   75000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            6,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       150000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",   75000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            7,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       100000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",   75000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            8,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,        85714286,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",   75000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            9,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,               0,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",          0,          0 }},
                        },

                        Package() { "PRELOAD_PSTATE", 3 },
                        Package() { "PREPARE_PSTATE", 3 },
                        Package() { "ABANDON_PSTATE", 3 },
                    },

                    Package()
                    {
                        "PSTATE_SET",
                        4,

                        Package() { "PSTATE",   0,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       10100000000, 10100000000 }},
                        },
                        Package() { "PSTATE",   1,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       9700000000, 9700000000 }},
                        },
                        Package() { "PSTATE",   2,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       9300000000, 9300000000 }},
                        },
                        Package() { "PSTATE",   3,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       8900000000, 8900000000 }},
                        },
                        Package() { "PSTATE",   4,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       8500000000, 8500000000 }},
                        },
                        Package() { "PSTATE",   5,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       8100000000, 8100000000 }},
                        },
                        Package() { "PSTATE",   6,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       7700000000, 7700000000 }},
                        },
                        Package() { "PSTATE",   7,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       7300000000, 7300000000 }},
                        },
                        Package() { "PSTATE",   8,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       6900000000, 6900000000 }},
                        },
                        Package() { "PSTATE",   9,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       6500000000, 6500000000 }},
                        },
                        Package() { "PSTATE",  10,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       6100000000, 6100000000 }},
                        },
                        Package() { "PSTATE",  11,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       5700000000, 5700000000 }},
                        },

                        Package() { "PSTATE",  12,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       5300000000, 5300000000 }},
                        },
                        Package() { "PSTATE",  13,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       4900000000, 4900000000 }},
                        },
                        Package() { "PSTATE",  14,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       4500000000, 4500000000 }},
                        },
                        Package() { "PSTATE",  15,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       4100000000, 4100000000 }},
                        },
                        Package() { "PSTATE",  16,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       3700000000, 3700000000 }},
                        },
                        Package() { "PSTATE",  17,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       3300000000, 3300000000 }},
                        },
                        Package() { "PSTATE",  18,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2900000000, 2900000000 }},
                        },
                        Package() { "PSTATE",  19,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2500000000, 2500000000 }},
                        },
                        Package() { "PSTATE",  20,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2400000000, 2400000000 }},
                        },
                        Package() { "PSTATE",  21,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2300000000, 2300000000 }},
                        },
                        Package() { "PSTATE",  22,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2200000000, 2200000000 }},
                        },
                        Package() { "PSTATE",  23,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2100000000, 2100000000 }},
                        },
                        Package() { "PSTATE",  24,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2000000000, 2000000000 }},
                        },
                        Package() { "PSTATE",  25,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1900000000, 1900000000 }},
                        },
                        Package() { "PSTATE",  26,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1800000000, 1800000000 }},
                        },
                        Package() { "PSTATE",  27,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1700000000, 1700000000 }},
                        },
                        Package() { "PSTATE",  28,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1600000000, 1600000000 }},
                        },
                        Package() { "PSTATE",  29,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1500000000, 1500000000 }},
                        },
                        Package() { "PSTATE",  30,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1400000000, 1400000000 }},
                        },
                        Package() { "PSTATE",  31,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1300000000, 1300000000 }},
                        },
                        Package() { "PSTATE",  32,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1200000000, 1200000000 }},
                        },
                        Package() { "PSTATE",  33,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1100000000, 1100000000 }},
                        },
                        Package() { "PSTATE",  34,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1000000000, 1000000000 }},
                        },
                        Package() { "PSTATE",  35,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        900000000,  900000000 }},
                        },
                        Package() { "PSTATE",  36,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        800000000,  800000000 }},
                        },
                        Package() { "PSTATE",  37,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        700000000,  700000000 }},
                        },
                        Package() { "PSTATE",  38,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        600000000,  600000000 }},
                        },
                        Package() { "PSTATE",  39,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        500000000,  500000000 }},
                        },
                        Package() { "PSTATE",  40,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        400000000,  400000000 }},
                        },
                        Package() { "PSTATE",  41,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",                0,          0 }},
                        },

                        Package() { "PRELOAD_PSTATE", 33 },
                        Package() { "PREPARE_PSTATE", 33 },
                        Package() { "ABANDON_PSTATE", 33 },
                    },
                },
            },
        })

        Return (GPCC)
    }

    Method (G8MD)
    {
        Name (GPCC, Package()
        {
            Package()
            {
                "DEVICE",
                "\\_SB.GPU0",

                Package()
                {
                    "COMPONENT",
                    8,

                    Package()
                    {
                        "FSTATE",
                        0,
                    },

                    Package()
                    {
                        "FSTATE",
                        1,

                        Package()
                        {
                            "ENTER",

                            Package()
                            {
                                "TLMMGPIO",
                                Package()
                                {
                                     31,
                                      1,
                                      0,
                                      0,
                                      1,
                                      0,
                                },
                            },

                            Package()
                            {
                                "TLMMGPIO",
                                Package()
                                {
                                     32,
                                      1,
                                      0,
                                      0,
                                      0,
                                      0,
                                },
                            },

                            Package()
                            {
                                "TLMMGPIO",
                                Package()
                                {
                                     33,
                                      1,
                                      0,
                                      0,
                                      1,
                                      0,
                                },
                            },

                            Package()
                            {
                                "TLMMGPIO",
                                Package()
                                {
                                     34,
                                      1,
                                      0,
                                      0,
                                      0,
                                      0,
                                },
                            },

                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",         2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",         2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_axi_clk",         2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",         2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_vsync_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk0_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc0_clk",        2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_intf_clk",  2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk1_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc1_clk",        2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_clk",       2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_intf_clk",  2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_extpclk_clk",     2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_dp_ahb_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_clk",        2   }},

                            Package() { "PSTATE_SAVE" },
                            Package() { "PSTATE_ADJUST", Package() { 2, 9 }},
                            Package() { "PSTATE_ADJUST", Package() { 3, 41 }},

                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk", 2   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk", 2   }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",                  0    }},

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          2    }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",                  0    }},

                            Package()
                            {
                                "PMICVREGVOTE",
                                Package()
                                {
                                    "PPP_RESOURCE_ID_LDO12_A",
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

                            Package()
                            {
                                "PMICVREGVOTE",
                                Package()
                                {
                                    "PPP_RESOURCE_ID_LDO1_A",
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

                            Package()
                            {
                                "PMICVREGVOTE",
                                Package()
                                {
                                    "PPP_RESOURCE_ID_LDO2_A",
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

                            Package()
                            {
                                "PMICVREGVOTE",
                                Package()
                                {
                                    "PPP_RESOURCE_ID_LDO1_A",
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

                        Package()
                        {
                            "EXIT",

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          1    }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              19200    }},

                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_ahb_clk",    1   }},
                            Package() { "CLOCK", Package() { "mmss_bimc_smmu_axi_clk",    1   }},
                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_axi_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",         1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_vsync_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk0_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc0_clk",        1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte0_intf_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_pclk1_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_esc1_clk",        1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_clk",       1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_byte1_intf_clk",  1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_extpclk_clk",     1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_dp_ahb_clk", 1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_hdmi_clk",        1   }},

                            Package() { "PSTATE_RESTORE" },

                            Package()
                            {
                                "TLMMGPIO",
                                Package()
                                {
                                     31,
                                      1,
                                      1,
                                      1,
                                      0,
                                      0,
                                },
                            },

                            Package()
                            {
                                "TLMMGPIO",
                                Package()
                                {
                                     32,
                                      1,
                                      1,
                                      1,
                                      3,
                                      0,
                                },
                            },

                            Package()
                            {
                                "TLMMGPIO",
                                Package()
                                {
                                     33,
                                      1,
                                      1,
                                      1,
                                      3,
                                      0,
                                },
                            },

                            Package()
                            {
                                "TLMMGPIO",
                                Package()
                                {
                                     34,
                                      1,
                                      1,
                                      0,
                                      1,
                                      0,
                                },
                            },

                            Package()
                            {
                                "PMICVREGVOTE",
                                Package()
                                {
                                    "PPP_RESOURCE_ID_LDO12_A",
                                    1,
                                    1800000,
                                    13100,
                                    1,
                                    0,
                                    1,
                                    0,
                                    0,
                                    0,
                                },
                            },

                            Package()
                            {
                                "PMICVREGVOTE",
                                Package()
                                {
                                    "PPP_RESOURCE_ID_LDO1_A",
                                    1,
                                    880000,
                                    34300,
                                    1,
                                    0,
                                    1,
                                    0,
                                    0,
                                    0,
                                },
                            },

                            Package()
                            {
                                "PMICVREGVOTE",
                                Package()
                                {
                                    "PPP_RESOURCE_ID_LDO2_A",
                                    1,
                                    1200000,
                                    14200,
                                    1,
                                    0,
                                    1,
                                    0,
                                    0,
                                    0,
                                },
                            },
                        },
                    },

                    Package() { "INIT_FSTATE", 1 },
                    Package() { "PRELOAD_FSTATE", 0 },
                    Package() { "ABANDON_FSTATE", 0 },

                    Package()
                    {
                        "PSTATE_SET",
                        0,

                        Package()
                        {
                            "PSTATE",
                            0,
                        },

                        Package() { "PRELOAD_PSTATE", 0 },
                        Package() { "PREPARE_PSTATE", 0 },
                        Package() { "ABANDON_PSTATE", 0 },
                    },

                    Package()
                    {
                        "PSTATE_SET",
                        1,

                        Package()
                        {
                            "PSTATE",
                            0,

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          1    }},
                        },

                        Package()
                        {
                            "PSTATE",
                            1,

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          2    }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",                  0    }},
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

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       412500000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  300000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            1,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       330000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  300000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            2,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       300000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  300000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            3,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       275000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  150000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            4,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       200000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",  150000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            5,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       171428571,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",   75000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            6,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       150000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",   75000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            7,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,       100000000,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",   75000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            8,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,        85714286,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",   75000000,          0 }},
                        },

                        Package()
                        {
                            "PSTATE",
                            9,

                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     3,               0,       1   }},

                            Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_APPSS_PROC",  "ICBID_SLAVE_DISPLAY_CFG",          0,          0 }},
                        },

                        Package() { "PRELOAD_PSTATE", 3 },
                        Package() { "PREPARE_PSTATE", 3 },
                        Package() { "ABANDON_PSTATE", 3 },
                    },

                    Package()
                    {
                        "PSTATE_SET",
                        3,

                        Package() { "PSTATE",   0,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       10100000000, 10100000000 }},
                        },
                        Package() { "PSTATE",   1,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       9700000000, 9700000000 }},
                        },
                        Package() { "PSTATE",   2,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       9300000000, 9300000000 }},
                        },
                        Package() { "PSTATE",   3,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       8900000000, 8900000000 }},
                        },
                        Package() { "PSTATE",   4,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       8500000000, 8500000000 }},
                        },
                        Package() { "PSTATE",   5,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       8100000000, 8100000000 }},
                        },
                        Package() { "PSTATE",   6,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       7700000000, 7700000000 }},
                        },
                        Package() { "PSTATE",   7,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       7300000000, 7300000000 }},
                        },
                        Package() { "PSTATE",   8,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       6900000000, 6900000000 }},
                        },
                        Package() { "PSTATE",   9,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       6500000000, 6500000000 }},
                        },
                        Package() { "PSTATE",  10,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       6100000000, 6100000000 }},
                        },
                        Package() { "PSTATE",  11,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       5700000000, 5700000000 }},
                        },

                        Package() { "PSTATE",  12,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       5300000000, 5300000000 }},
                        },
                        Package() { "PSTATE",  13,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       4900000000, 4900000000 }},
                        },
                        Package() { "PSTATE",  14,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       4500000000, 4500000000 }},
                        },
                        Package() { "PSTATE",  15,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       4100000000, 4100000000 }},
                        },
                        Package() { "PSTATE",  16,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       3700000000, 3700000000 }},
                        },
                        Package() { "PSTATE",  17,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       3300000000, 3300000000 }},
                        },
                        Package() { "PSTATE",  18,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2900000000, 2900000000 }},
                        },
                        Package() { "PSTATE",  19,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2500000000, 2500000000 }},
                        },
                        Package() { "PSTATE",  20,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2400000000, 2400000000 }},
                        },
                        Package() { "PSTATE",  21,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2300000000, 2300000000 }},
                        },
                        Package() { "PSTATE",  22,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2200000000, 2200000000 }},
                        },
                        Package() { "PSTATE",  23,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2100000000, 2100000000 }},
                        },
                        Package() { "PSTATE",  24,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       2000000000, 2000000000 }},
                        },
                        Package() { "PSTATE",  25,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1900000000, 1900000000 }},
                        },
                        Package() { "PSTATE",  26,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1800000000, 1800000000 }},
                        },
                        Package() { "PSTATE",  27,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1700000000, 1700000000 }},
                        },
                        Package() { "PSTATE",  28,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1600000000, 1600000000 }},
                        },
                        Package() { "PSTATE",  29,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1500000000, 1500000000 }},
                        },
                        Package() { "PSTATE",  30,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1400000000, 1400000000 }},
                        },
                        Package() { "PSTATE",  31,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1300000000, 1300000000 }},
                        },
                        Package() { "PSTATE",  32,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1200000000, 1200000000 }},
                        },
                        Package() { "PSTATE",  33,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1100000000, 1100000000 }},
                        },
                        Package() { "PSTATE",  34,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",       1000000000, 1000000000 }},
                        },
                        Package() { "PSTATE",  35,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        900000000,  900000000 }},
                        },
                        Package() { "PSTATE",  36,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        800000000,  800000000 }},
                        },
                        Package() { "PSTATE",  37,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        700000000,  700000000 }},
                        },
                        Package() { "PSTATE",  38,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        600000000,  600000000 }},
                        },
                        Package() { "PSTATE",  39,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        500000000,  500000000 }},
                        },
                        Package() { "PSTATE",  40,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",        400000000,  400000000 }},
                        },
                        Package() { "PSTATE",  41,
                                                   Package() { "BUSARB", Package() { 3,     "ICBID_MASTER_MDP",         "ICBID_SLAVE_EBI1",                0,          0 }},
                        },

                        Package() { "PRELOAD_PSTATE", 33 },
                        Package() { "PREPARE_PSTATE", 33 },
                        Package() { "ABANDON_PSTATE", 33 },
                    },
                },
            },
        })

        Return (GPCC)
    }

    Method (G9MD)
    {
        Name (GPCC, Package()
        {
            Package()
            {
                "DEVICE",
                "\\_SB.GPU0",

                Package()
                {
                    "COMPONENT",
                    9,

                    Package()
                    {
                        "FSTATE",
                        0,
                    },

                    Package()
                    {
                        "FSTATE",
                        1,

                        Package()
                        {
                            "ENTER",

                            Package()
                            {
                                "TLMMGPIO",
                                Package()
                                {
                                    133,
                                      0,
                                      0,
                                      0,
                                      1,
                                      0,
                                },
                            },

                            Package()
                            {
                                "PMICVREGVOTE",
                                Package()
                                {
                                    "PPP_RESOURCE_ID_SMPS4_A",
                                    2,
                                    0,
                                    0,
                                    0,
                                    0,
                                    0,
                                    0,
                                    0,
                                    5,
                                    0,
                                    0,
                                    0,
                                    0,
                                },
                            },

                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",     2   }},
                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",     2   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     2   }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",                  0    }},

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          2    }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",                  0    }},
                        },

                        Package()
                        {
                            "EXIT",

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_axi",              19200    }},

                            Package() { "FOOTSWITCH", Package() { "VDD_MDSS",          1    }},

                            Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/mmnoc_ahb",              19200    }},

                            Package() { "CLOCK", Package() { "mmss_misc_ahb_clk",     1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_ahb_clk",     1   }},
                            Package() { "CLOCK", Package() { "mmss_mdss_mdp_clk",     1   }},

                            Package()
                            {
                                "PMICVREGVOTE",
                                Package()
                                {
                                    "PPP_RESOURCE_ID_SMPS4_A",
                                    2,
                                    1800000,
                                    13000,
                                    1,
                                    0,
                                    0,
                                    0,
                                    0,
                                    5,
                                    0,
                                    0,
                                    0,
                                    0,
                                },
                            },

                            Package()
                            {
                                "TLMMGPIO",
                                Package()
                                {
                                    133,
                                      1,
                                      0,
                                      1,
                                      0,
                                      0,
                                },
                            },
                        },
                    },

                    Package() { "INIT_FSTATE", 1 },
                    Package() { "PRELOAD_FSTATE", 0 },
                    Package() { "ABANDON_FSTATE", 0 },

                },
            },
        })

        Return (GPCC)
    }

    Method (GKMD)
    {
        Name (GPCC, Package()
        {
            Package()
            {
                "DEVICE",
                "\\_SB.GPU0",

                Package()
                {
                    "COMPONENT",
                    10,

                    Package()
                    {
                        "FSTATE",
                        0,
                    },

                    Package() { "INIT_FSTATE", 0 },
                    Package() { "PRELOAD_FSTATE", 0 },
                    Package() { "ABANDON_FSTATE", 0 },

                },
            },
        })

        Return (GPCC)
    }
}
