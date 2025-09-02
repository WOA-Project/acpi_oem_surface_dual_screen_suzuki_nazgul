

Scope(\_SB_.PEP0)
{

    Method(BPMD)
    {
        Return(BPCC)
    }

    Method(LPMD)
    {
        Return(LPCC)
    }

    Name(BPCC,
    Package ()
    {
        Package()
        {
            "DEVICE",
            "\\_SB.UFS0",
            Package()
            {
                "COMPONENT",
                0x0,
                Package()
                {
                    "FSTATE",
                    0x0,
                    Package() { "PSTATE_ADJUST", Package() { 0, 0 } },
                    Package() { "PSTATE_ADJUST", Package() { 1, 0 } },
                    Package() { "PSTATE_ADJUST", Package() { 2, 0 } },
                },
                Package()
                {
                    "FSTATE",
                    0x1,
                    Package() { "PSTATE_ADJUST", Package() { 2, 1 } },
                    Package() { "PSTATE_ADJUST", Package() { 1, 1 } },
                    Package() { "PSTATE_ADJUST", Package() { 0, 1 } },
                },

                Package()
                {
                    "PSTATE_SET",
                    0x0,

                    Package()
                    {
                        "PSTATE",
                        0x0,
                        Package() { "FOOTSWITCH", Package() { "VDD_UFS", 1 }},
                    },
                    Package()
                    {
                        "PSTATE",
                        0x1,
                        Package() { "FOOTSWITCH", Package() { "VDD_UFS", 2 }},
                    },
                },

                Package()
                {
                    "PSTATE_SET",
                    0x1,

                    Package()
                    {
                        "PSTATE",
                        0x0,

                        Package() {"CLOCK", package() {"gcc_ufs_axi_clk", 8, 200000000, 2}},
                        package() {"CLOCK", package() {"gcc_ufs_unipro_core_clk", 8, 150000000, 2}},
                        package() {"CLOCK", package() {"gcc_ufs_ice_core_clk", 8, 300000000, 2}},

                        Package() {"CLOCK", Package() {"gcc_ufs_ahb_clk", 1,}},
                        Package() {"CLOCK", Package() {"gcc_aggre1_ufs_axi_clk", 1,}},
                        Package() {"CLOCK", Package() {"gcc_ufs_phy_aux_clk", 1,}},
                        Package() {"CLOCK", Package() {"gcc_ufs_tx_symbol_0_clk", 1,}},
                        Package() {"CLOCK", Package() {"gcc_ufs_rx_symbol_0_clk", 1,}},
                        Package() {"CLOCK", Package() {"gcc_ufs_rx_symbol_1_clk", 1,}},
                        Package() {"CLOCK", Package() {"gcc_ufs_clkref_clk", 1,}},
                    },
                    Package()
                    {
                       "PSTATE",
                       0x1,

                       Package() {"CLOCK", Package() {"gcc_ufs_ahb_clk", 2, 0, 2}},
                       Package() {"CLOCK", Package() {"gcc_aggre1_ufs_axi_clk", 2, 0, 2}},
                       Package() {"CLOCK", Package() {"gcc_ufs_phy_aux_clk", 2, 0, 2}},
                       Package() {"CLOCK", Package() {"gcc_ufs_tx_symbol_0_clk", 2, 0, 2}},
                       Package() {"CLOCK", Package() {"gcc_ufs_rx_symbol_0_clk", 2, 0, 2,}},
                       Package() {"CLOCK", Package() {"gcc_ufs_rx_symbol_1_clk", 2, 0, 2,}},
                       package() {"CLOCK", package() {"gcc_ufs_ice_core_clk", 2, 0, 2}},
                       package() {"CLOCK", package() {"gcc_ufs_unipro_core_clk", 2, 0, 2}},
                       package() {"CLOCK", package() {"gcc_ufs_axi_clk", 2, 0, 2}},
                       Package() {"CLOCK", package() {"gcc_ufs_clkref_clk", 2, 0, 2}},
                    },
                },

                Package()
                {
                    "PSTATE_SET",
                    0x2,

                    Package()
                    {
                        "PSTATE",
                        0x0,
                        Package() {"BUSARB", Package() { 3, "ICBID_MASTER_UFS",   "ICBID_SLAVE_EBI1",   900000000,   900000000}},
                        Package() {"BUSARB", Package() { 3, "ICBID_MASTER_APPSS_PROC",   "ICBID_SLAVE_UFS_CFG",   900000000,   900000000}},
                    },
                    Package()
                    {
                        "PSTATE",
                        0x1,
                        Package() {"BUSARB", Package() { 3, "ICBID_MASTER_APPSS_PROC",   "ICBID_SLAVE_UFS_CFG",   0,   0}},
                        Package() {"BUSARB", Package() { 3, "ICBID_MASTER_UFS",   "ICBID_SLAVE_EBI1",   0,   0}},
                    },
                },
            },

            Package()
            {
                "DSTATE",
                0x0,

                Package() {"PSTATE_ADJUST", Package() { 0, 0 } },

                Package()
                {
                         "PMICVREGVOTE",
                         Package()
                         {
                             "PPP_RESOURCE_ID_LDO20_A",
                             1,
                             2950000,
                             750000,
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
                             "PPP_RESOURCE_ID_LDO26_A",
                             1,
                             1200000,
                             560000,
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
                             "PPP_RESOURCE_ID_SMPS4_A",
                             2,
                             1800000,
                             750000,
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
                         "PMICVREGVOTE",
                         Package()
                         {
                             "PPP_RESOURCE_ID_LDO2_A",
                             1,
                             1200000,
                             14600,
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
                            51400,
                            1,
                            0,
                            1,
                            0,
                            0,
                            0,
                        },
                },

                Package() {"DELAY", package() { 35 }},

                Package()
                {
                    "PMICVREGVOTE",
                    package()
                    {
                        "PPP_RESOURCE_ID_CXO_BUFFERS_LNBBCLK1_A",
                        6,
                        1,
                        0,
                    },
                },

                Package() {"PSTATE_ADJUST", Package() { 1, 0 } },
                Package() {"PSTATE_ADJUST", Package() { 2, 0 } },
            },
            Package()
            {
                "DSTATE",
                0x3,

                Package() {"PSTATE_ADJUST", Package() { 2, 1 } },
                Package() {"PSTATE_ADJUST", Package() { 1, 1 } },

                Package()
                {
                    "PMICVREGVOTE",
                    package()
                    {
                        "PPP_RESOURCE_ID_CXO_BUFFERS_LNBBCLK1_A",
                        6,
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
                             "PPP_RESOURCE_ID_LDO20_A",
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

                Package() {"DELAY", package() { 35 }},

                Package() {"PSTATE_ADJUST", Package() { 0, 1 } },
            },
        },
        Package()
        {
            "DEVICE",
            "\\_SB.SDC2",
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
                },

                Package()
                {
                    "PSTATE_SET",
                    0x0,

                    Package(){"PSTATE",       0, Package(){"DELAY", package() { 1 }}},
                    Package(){"PSTATE",       1, Package(){"DELAY", package() { 1 }}},
                    Package(){"PSTATE",       2, Package(){"DELAY", package() { 1 }}},
                    Package(){"PSTATE",       3, Package(){"DELAY", package() { 1 }}},
                    Package(){"PSTATE",       4, Package(){"DELAY", package() { 1 }}},
                    Package(){"PSTATE",       5, Package(){"DELAY", package() { 1 }}},
                    Package(){"PSTATE",       6, Package(){"DELAY", package() { 1 }}},
                    Package(){"PSTATE",       7, Package(){"DELAY", package() { 1 }}},
                    Package(){"PSTATE",       8, Package(){"DELAY", package() { 1 }}},
                    Package(){"PSTATE",       9, Package(){"DELAY", package() { 1 }}},
                    Package(){"PSTATE",      11, Package(){"DELAY", package() { 1 }}},
                    Package(){"PSTATE",      12, Package(){"DELAY", package() { 1 }}},
                    Package(){"PSTATE",      13, Package(){"DELAY", package() { 1 }}},
                    Package(){"PSTATE",      14, Package(){"DELAY", package() { 1 }}},
                    Package(){"PSTATE",      15, Package(){"DELAY", package() { 1 }}},
                    Package(){"PSTATE",      16, Package(){"DELAY", package() { 1 }}},
                    Package(){"PSTATE",      17, Package(){"DELAY", package() { 1 }}},
                    Package(){"PSTATE",      18, Package(){"DELAY", package() { 1 }}},
                    Package(){"PSTATE",      19, Package(){"DELAY", package() { 1 }}},
                    Package(){"PSTATE",      20,
                        Package()
                        {
                            "PMICVREGVOTE",
                            Package()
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
                        Package()
                        {
                            "PMICVREGVOTE",
                            Package()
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
                        Package() {"DELAY", package() { 35 }},
                        Package()
                        {
                            "PMICVREGVOTE",
                            Package()
                            {
                                "PPP_RESOURCE_ID_LDO21_A",
                                1,
                                2950000,
                                800000,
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
                                "PPP_RESOURCE_ID_LDO13_A",
                                1,
                                2950000,
                                22000,
                                1,
                                0,
                                1,
                                0,
                                0,
                                0,
                            },
                        },
                        Package() {"DELAY", package() { 35 }},
                    },
                    Package(){"PSTATE",      21,
                        Package()
                        {
                            "PMICVREGVOTE",
                            Package()
                            {
                                "PPP_RESOURCE_ID_LDO13_A",
                                1,
                                1850000,
                                22000,
                                1,
                                0,
                                1,
                                0,
                                0,
                                0,
                            },
                        },
                        Package() {"DELAY", package() { 35 }},
                    },
                    Package(){"PSTATE",      22,
                        Package()
                        {
                            "PMICVREGVOTE",
                            Package()
                            {
                                "PPP_RESOURCE_ID_LDO21_A",
                                1,
                                2950000,
                                800000,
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
                                "PPP_RESOURCE_ID_LDO13_A",
                                1,
                                2950000,
                                22000,
                                1,
                                0,
                                1,
                                0,
                                0,
                                0,
                            },
                        },
                        Package() {"DELAY", package() { 35 }},
                    },
                    Package(){"PSTATE",      23,
                        Package()
                        {
                            "PMICVREGVOTE",
                            Package()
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
                        Package()
                        {
                            "PMICVREGVOTE",
                            Package()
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
                        Package() {"DELAY", package() { 35 }},
                    },
                },

                 Package()
                 {
                     "PSTATE_SET",
                     0x1,

                     Package()
                     {
                         "PSTATE",
                         0x0,
                         package() {"CLOCK", package() {"gcc_sdcc2_apps_clk", 2}},
                     },
                     Package()
                     {
                         "PSTATE",
                         0x1,
                         package() {"CLOCK", package() {"gcc_sdcc2_apps_clk", 8, 400000, 2}},
                     },
                     Package()
                     {
                         "PSTATE",
                         0x2,
                         package() {"CLOCK", package() {"gcc_sdcc2_apps_clk", 8, 20000000, 2}},
                     },
                     Package()
                     {
                         "PSTATE",
                         0x3,
                         package() {"CLOCK", package() {"gcc_sdcc2_apps_clk", 8, 25000000, 2}},
                     },
                     Package()
                     {
                         "PSTATE",
                         0x4,
                         package() {"CLOCK", package() {"gcc_sdcc2_apps_clk", 8, 50000000, 2}},
                     },
                     Package()
                     {
                         "PSTATE",
                         0x5,
                         package() {"CLOCK", package() {"gcc_sdcc2_apps_clk", 8, 100000000, 2}},
                     },
                     Package()
                     {
                         "PSTATE",
                         0x6,
                         package() {"CLOCK", package() {"gcc_sdcc2_apps_clk", 8, 100000000, 2}},
                     },
                     Package()
                     {
                         "PSTATE",
                         0x7,
                         package() {"CLOCK", package() {"gcc_sdcc2_apps_clk", 8, 200000000, 2}},
                     },
                },

                Package()
                {
                    "PSTATE_SET",
                    0x2,

                    Package()
                    {
                        "PSTATE",
                        0x0,
                        package() {"BUSARB", Package() { 3,     "ICBID_MASTER_SDCC_2",   "ICBID_SLAVE_EBI1",   400000000,   200000000}},
                    },

                    Package()
                    {
                        "PSTATE",
                        0x1,
                        package() {"BUSARB", Package() { 3,     "ICBID_MASTER_SDCC_2",   "ICBID_SLAVE_EBI1",   200000000,   100000000}},
                    },

                    Package()
                    {
                        "PSTATE",
                        0x2,
                        package() {"BUSARB", Package() { 3,     "ICBID_MASTER_SDCC_2",   "ICBID_SLAVE_EBI1",   100000000,   50000000}},
                    },

                    Package()
                    {
                        "PSTATE",
                        0x3,
                        package() {"BUSARB", Package() { 3,     "ICBID_MASTER_SDCC_2",   "ICBID_SLAVE_EBI1",   40000000,   20000000}},
                    },

                    Package()
                    {
                        "PSTATE",
                        0x4,
                        package() {"BUSARB", Package() { 3,     "ICBID_MASTER_SDCC_2",   "ICBID_SLAVE_EBI1",   0,   0}},
                    },
                },

                Package()
                {
                    "PSTATE_SET",
                    0x3,

                    Package()
                    {
                        "PSTATE",
                        0x0,
                        Package() { "PSTATE_ADJUST", Package() { 1, 7 } },
                        Package() { "PSTATE_ADJUST", Package() { 2, 0 } },
                    },
                    Package()
                    {
                       "PSTATE",
                        0x1,
                        Package() { "PSTATE_ADJUST", Package() { 1, 6 } },
                        Package() { "PSTATE_ADJUST", Package() { 2, 1 } },
                    },
                    Package()
                    {
                        "PSTATE",
                        0x2,
                        Package() { "PSTATE_ADJUST", Package() { 1, 2 } },
                        Package() { "PSTATE_ADJUST", Package() { 2, 3 } },
                    },
                },

                Package()
                {
                    "PSTATE_SET",
                    0x4,

                    Package()
                    {
                        "PSTATE",
                        0x0,
                        package() {"CLOCK", package() {"gcc_sdcc2_ahb_clk", 1,}},
                    },
                    Package()
                    {
                       "PSTATE",
                        0x1,
                        package() {"CLOCK", package() {"gcc_sdcc2_ahb_clk", 2, 0, 2}},
                    },
                },
            },

            Package()
            {
                "DSTATE",
                0x0,

                Package() {"PSTATE_ADJUST", Package () { 0, 22 }},
                package() {"TLMMPORT", package() { 0x99000, 0x7FFF, 0x1FE4 }},
                Package() {"PSTATE_ADJUST", Package() { 2, 0 }},
                Package() {"PSTATE_ADJUST", Package() { 4, 0 }},
                Package() {"PSTATE_ADJUST", Package() { 1, 7 }},
            },
            Package()
            {
                "DSTATE",
                0x3,

                Package() {"PSTATE_ADJUST", Package() { 1, 0 }},
                Package() {"PSTATE_ADJUST", Package() { 4, 1 }},
                Package() {"PSTATE_ADJUST", Package() { 2, 4 }},
                package() {"TLMMPORT", package() { 0x99000, 0x7FFF, 0xA00 }},
                Package() {"PSTATE_ADJUST", Package () { 0, 23 }},
            },
        },

        Package()
        {
            "DEVICE",
            "\\_SB.ADSP.SLM1",
            Package()
            {
                "COMPONENT",
                0x0,
                Package()
                {
                    "FSTATE",
                    0x0,
                },
            },
            Package()
            {
                "DSTATE",
                0x0,
            },
            Package()
            {
                "DSTATE",
                0x1,
            },
            Package()
            {
                "DSTATE",
                0x2,
            },
            Package()
            {
                "DSTATE",
                0x3,
            },
        },
        Package()
        {
            "DEVICE",
            "\\_SB.ADSP.SLM2",
            Package()
            {
                "COMPONENT",
                0x0,
                Package()
                {
                    "FSTATE",
                    0x0,
                },
            },
            Package()
            {
                "DSTATE",
                0x0,
            },
            Package()
            {
                "DSTATE",
                0x1,
            },
            Package()
            {
                "DSTATE",
                0x2,
            },
            Package()
            {
                "DSTATE",
                0x3,
            },
        },

    Package()
        {
            "DEVICE",
            "\\_SB.PCI0",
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
                },
            },
            Package()
            {
                "DSTATE",
                0x0,

                Package() { "FOOTSWITCH", Package() { "VDD_PCIE_0", 1}},

                package()
                {
                    "PMICVREGVOTE",
                    package()
                    {
                        "PPP_RESOURCE_ID_CXO_BUFFERS_LNBBCLK1_A",
                        6,
                        1,
                        0,
                    },
                },

                package(){ "REQUIRED_RESOURCE", package(){ 1, "/clk/agr1", 0}, },

                package() {"CLOCK", package() {"gcc_pcie_0_pipe_clk", 1}},
                package() {"CLOCK", package() {"gcc_pcie_0_slv_axi_clk", 1}},
                package() {"CLOCK", package() {"gcc_pcie_0_mstr_axi_clk", 1}},
                package() {"CLOCK", package() {"gcc_pcie_0_cfg_ahb_clk", 1}},
                package() {"CLOCK", package() {"gcc_pcie_0_aux_clk", 8, 19200000, 3}},

                package() {"BUSARB", Package() { 3, "ICBID_MASTER_APPSS_PROC", "ICBID_SLAVE_PCIE_0_CFG", 75000000, 0}},

                package() {"BUSARB", Package() { 3, "ICBID_MASTER_PCIE_0", "ICBID_SLAVE_EBI1", 400000000, 200000000}},

                package()
                {
                    "PMICVREGVOTE",
                      package()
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

                Package()
                {
                    "PMICVREGVOTE",
                    Package()
                    {
                        "PPP_RESOURCE_ID_LDO1_A",
                        1,
                        880000,
                        51400,
                        1,
                        0,
                        1,
                        0,
                        0,
                        0,
                    },
                },
            },
            Package()
            {
                "DSTATE",
                0x1,
            },
            Package()
            {
                "DSTATE",
                0x2,
            },
            Package()
            {
                "DSTATE",
                0x3,
                package() {"CLOCK", package() {"gcc_pcie_0_pipe_clk", 2}},
                package() {"CLOCK", package() {"gcc_pcie_0_aux_clk", 2}},
                package() {"CLOCK", package() {"gcc_pcie_0_slv_axi_clk", 2}},
                package() {"CLOCK", package() {"gcc_pcie_0_mstr_axi_clk", 2}},
                package() {"CLOCK", package() {"gcc_pcie_0_cfg_ahb_clk", 2}},

                package() {"BUSARB", Package() { 3, "ICBID_MASTER_APPSS_PROC", "ICBID_SLAVE_PCIE_0_CFG", 0, 0}},
                package() {"BUSARB", Package() { 3, "ICBID_MASTER_PCIE_0", "ICBID_SLAVE_EBI1", 0, 0}},

                package(){ "REQUIRED_RESOURCE", package(){ 0, "/clk/agr1", 0}, },

                Package() { "FOOTSWITCH", Package() { "VDD_PCIE_0", 2}},

                package()
                {
                    "PMICVREGVOTE",
                    package()
                    {
                        "PPP_RESOURCE_ID_CXO_BUFFERS_LNBBCLK1_A",
                        6,
                        0,
                        0,
                    },
                },

                package()
                {
                    "PMICVREGVOTE",
                    package()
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
        },

        Package()
        {
            "DEVICE",
            "\\_SB.PCI0.RP1",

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
                },
            },

            Package()
            {
                "DSTATE",
                0x0,
            },
            Package()
            {
                "DSTATE",
                0x1,
            },
            Package()
            {
                "DSTATE",
                0x2,
            },
            Package()
            {
                "DSTATE",
                0x3,
            },
        },
    })

   Name(LPCC,
    package ()
    {
      Package()
      {
        "DEVICE",
        "\\_SB.URS0",
        Package()
        {
          "COMPONENT",
          Zero,
          Package() {"FSTATE", 0},
          Package() {"PSTATE", 0},
          Package() {"PSTATE", 1}
        },
        Package() {"DSTATE", 0 },
        Package() {"DSTATE", 1 },
        Package() {"DSTATE", 2 },
        Package() {"DSTATE", 3 }
      },

      Package()
      {
        "DEVICE",
        "\\_SB.URS0.USB0",
        Package()
        {
          "COMPONENT",
          0x0,
          Package() { "FSTATE", 0x0, },
          package()
          {
            "PSTATE",
            0x0,

            package() { "CLOCK", package() { "gcc_usb30_sleep_clk", 1}},

            package() { "CLOCK", package() { "gcc_usb30_sleep_clk", 9, 8,}},

            package() { "CLOCK", package() { "gcc_usb30_sleep_clk", 9, 12,}},

            package() { "CLOCK", package() { "gcc_usb30_mock_utmi_clk",9,10,}},

            package() {"CLOCK", package() {"gcc_usb3_phy_pipe_clk", 6, 0, 0, 0x0}},

            package() { "CLOCK", package() { "gcc_usb3_phy_pipe_clk", 1}},

            package() { "CLOCK", package() { "gcc_usb3_phy_pipe_clk", 9, 8,}},

            package() {"CLOCK", package() {"gcc_usb_phy_cfg_ahb2phy_clk", 1}},

            package() { "CLOCK", package() { "gcc_usb_phy_cfg_ahb2phy_clk", 9, 8,}},
          },
          package()
          {
            "PRELOAD_PSTATE",
            0,
          },
        },

        Package()
        {
          "DSTATE",
          0x0,

          package()
          {

            "PMICVREGVOTE",
            package()
            {
              "PPP_RESOURCE_ID_LDO12_A",
              1,
              1800000,
              28621,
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
              "PPP_RESOURCE_ID_LDO24_A",
              1,
              3075000,
              5180,
              1,
              0,
              1,
              0,
              0,
              0,
            }
          },
          package()
          {

            "PMICVREGVOTE",
            package()
            {
              "PPP_RESOURCE_ID_LDO2_A",
              1,
              1200000,
              10000,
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
              "PPP_RESOURCE_ID_LDO1_A",
              1,
              880000,
              29966,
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
            "FOOTSWITCH",
            package()
            {
              "VDD_USB_30",
              1,
            },
          },

          package() { "REQUIRED_RESOURCE", Package() { 1, "/clk/snoc", 120000}},

          package() {"REQUIRED_RESOURCE", Package() { 1, "/clk/agr1", 1}},

          package() {"CLOCK", package() {"gcc_aggre1_usb3_axi_clk",  8, 120, 9}},

          package() {"CLOCK", package() {"gcc_cfg_noc_usb3_axi_clk", 8, 120, 9}},

          package() {"CLOCK", package() {"gcc_usb30_master_clk", 8, 120, 9}},

          package() {"CLOCK", package() {"gcc_usb30_mock_utmi_clk", 8, 19200, 7}},

          package() {"CLOCK", package() {"gcc_usb3_phy_aux_clk", 8, 1200, 7}},

          package()
          {
            "BUSARB",
            Package()
            {
              3,
              "ICBID_MASTER_USB3",
              "ICBID_SLAVE_EBI1",
              671088640,
              671088640
            }
          },

          package()
          {
            "REQUIRED_RESOURCE",
            Package() {1, "/pmic/client/rail_cx", 4}
          },

          package()
          {
            "PMICVREGVOTE",
            package()
            {
              "PPP_RESOURCE_ID_CXO_BUFFERS_LNBBCLK1_A",
              6,
              1,
              0,
            },
          },
        },
        package()
        {
          "DSTATE",
          0x1,

          package() { "REQUIRED_RESOURCE", package() {0, "/clk/snoc", 0}},

          package() { "REQUIRED_RESOURCE", package() {0, "/clk/agr1", 0}},

          package() {"CLOCK", package() {"gcc_usb30_master_clk", 3, 9600, 5}},

          package() {"CLOCK", package() {"gcc_usb30_master_clk", 2}},

          package() {"CLOCK", package() {"gcc_cfg_noc_usb3_axi_clk", 2}},

          package() {"CLOCK", package() {"gcc_aggre1_usb3_axi_clk", 2}},

          package() {"CLOCK", package() {"gcc_usb30_mock_utmi_clk", 2}},

          package() {"CLOCK", package() {"gcc_usb3_phy_aux_clk", 2}},

          package()
          {
            "PMICVREGVOTE",
            package()
            {
              "PPP_RESOURCE_ID_CXO_BUFFERS_LNBBCLK1_A",
              6,
              0,
              0,
            },
          },

          package()
          {
            "BUSARB",
            package()
            {
              3,
              "ICBID_MASTER_USB3",
              "ICBID_SLAVE_EBI1",
              0,
              0
            }
          },

          package()
          {
            "REQUIRED_RESOURCE",
            package() { 1, "/pmic/client/rail_cx", 0}
          },

          package()
          {
            "PMICVREGVOTE",
            package()
            {

              "PPP_RESOURCE_ID_LDO12_A",
              1,
              1800000,
              2 ,
              1,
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

              "PPP_RESOURCE_ID_LDO24_A",
              1,
              3075000,
              16,
              1,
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
              "PPP_RESOURCE_ID_LDO2_A",
              1,
              1200000,
              0,
              1,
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
              "PPP_RESOURCE_ID_LDO1_A",
              1,
              880000,
              1100,
              1,
              0,
              0,
              0,
              0,
              0,
            },
          },
        },
        package()
        {
          "DSTATE",
          0x2,

          package() { "REQUIRED_RESOURCE", package() {0, "/clk/snoc" , 0}},

          package() { "REQUIRED_RESOURCE", package() {0, "/clk/agr1", 0}},

          package() {"CLOCK", package() {"gcc_usb30_master_clk", 3, 9600000, 1}},

          package() {"CLOCK", package() {"gcc_usb30_master_clk", 2}},

          package() {"CLOCK", package() {"gcc_cfg_noc_usb3_axi_clk", 2}},

          package() {"CLOCK", package() {"gcc_aggre1_usb3_axi_clk", 2}},

          package() {"CLOCK", package() {"gcc_usb30_mock_utmi_clk", 2}},

          package() {"CLOCK", package() {"gcc_usb3_phy_aux_clk", 2}},

          package()
          {
            "PMICVREGVOTE",
            package()
            {
              "PPP_RESOURCE_ID_CXO_BUFFERS_LNBBCLK1_A",
              6,
              0,
              0,
            },
          },

          package()
          {
            "FOOTSWITCH",
            package()
            {
              "VDD_USB_30",
              1,
            },
          },

          package()
          {
            "BUSARB",
            Package()
            {
              3,
              "ICBID_MASTER_USB3",
              "ICBID_SLAVE_EBI1",
               0,
               0
            }
          },

          package()
          {
            "REQUIRED_RESOURCE",
            Package() {1, "/pmic/client/rail_cx", 0}
          },

          package()
          {
            "PMICVREGVOTE",
            package()
            {

              "PPP_RESOURCE_ID_LDO12_A",
              1,
              1800000,
              2 ,
              1,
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

              "PPP_RESOURCE_ID_LDO24_A",
              1,
              3075000,
              16,
              1,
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
              "PPP_RESOURCE_ID_LDO2_A",
              1,
              1200000,
              0,
              1,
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
              "PPP_RESOURCE_ID_LDO1_A",
              1,
              880000,
              1100,
              1,
              0,
              0,
              0,
              0,
              0,
            },
          },

        },
        package()
        {
          "DSTATE",
          0x3,

          package() { "REQUIRED_RESOURCE", package() {0, "/clk/snoc" , 0}},

          package() { "REQUIRED_RESOURCE", package() {0, "/clk/agr1", 0}},

          package() {"CLOCK", package() {"gcc_usb30_master_clk", 3, 9600000, 1}},

          package() {"CLOCK", package() {"gcc_usb30_master_clk", 2}},

          package() {"CLOCK", package() {"gcc_cfg_noc_usb3_axi_clk", 2}},

          package() {"CLOCK", package() {"gcc_aggre1_usb3_axi_clk", 2}},

          package() {"CLOCK", package() {"gcc_usb30_mock_utmi_clk", 2}},

          package(){"CLOCK", package() {"gcc_usb3_phy_aux_clk", 2 }},

          package()
          {
            "PMICVREGVOTE",
            package()
            {
              "PPP_RESOURCE_ID_CXO_BUFFERS_LNBBCLK1_A",
              6,
              0,
              0,
            },
          },

          package()
          {
            "FOOTSWITCH",
            package()
            {
              "VDD_USB_30",
              2,
            },
          },

          package()
          {
            "BUSARB",
             package()
             {
               3,
               "ICBID_MASTER_USB3",
               "ICBID_SLAVE_EBI1",
               0,
               0
             }
           },

          package() {"REQUIRED_RESOURCE", package() {1, "/pmic/client/rail_cx", 0 }},

          package()
          {
            "PMICVREGVOTE",
            package()
            {
              "PPP_RESOURCE_ID_LDO24_A",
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
          package()
          {
            "PMICVREGVOTE",
            package()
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
          package()
          {
            "PMICVREGVOTE",
            package()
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

        package()
        {
          "ABANDON_DSTATE",
          3
        },
      },

      package()
      {
        "DEVICE",
        "\\_SB.URS0.UFN0",
        package()
        {
          "COMPONENT",
          0x0,

          package()
          {
            "FSTATE",
            0x0,
          },
          package()
          {
            "PSTATE",
            0x0,

            package() { "CLOCK", package() { "gcc_usb30_sleep_clk", 1}},

            package() { "CLOCK", package() { "gcc_usb30_sleep_clk", 9, 8,}},

            package() { "CLOCK", package() { "gcc_usb30_sleep_clk", 9, 12,}},

            package() { "CLOCK", package() { "gcc_usb30_mock_utmi_clk",9,10,}},

            package() {"CLOCK", package() {"gcc_usb3_phy_pipe_clk", 6, 0, 0, 0x0}},

            package() { "CLOCK", package() { "gcc_usb3_phy_pipe_clk", 1}},

            package() { "CLOCK", package() { "gcc_usb3_phy_pipe_clk", 9, 8,}},

            package() {"CLOCK", package() {"gcc_usb_phy_cfg_ahb2phy_clk", 1}},

            package() { "CLOCK", package() { "gcc_usb_phy_cfg_ahb2phy_clk", 9, 8,}},

          },
          package()
          {
            "PRELOAD_PSTATE",
            0,
          },
        },

        package()
        {
          "DSTATE",
          0x0,

          package()
          {

            "PMICVREGVOTE",
            package()
            {
              "PPP_RESOURCE_ID_LDO12_A",
              1,
              1800000,
              28621,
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
              "PPP_RESOURCE_ID_LDO24_A",
              1,
              3075000,
              12,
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
              "PPP_RESOURCE_ID_LDO2_A",
              1,
              1200000,
              10000,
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
              "PPP_RESOURCE_ID_LDO1_A",
              1,
              880000,
              29966,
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
            "FOOTSWITCH",
            package()
              {
                "VDD_USB_30",
                1,
              },
          },

          package() {"REQUIRED_RESOURCE", Package() { 1, "/clk/snoc", 120000}},

          package() {"REQUIRED_RESOURCE", Package() { 1, "/clk/agr1", 1}},

          package() {"CLOCK", package() {"gcc_aggre1_usb3_axi_clk",  8, 120, 9}},

          package() {"CLOCK", package() {"gcc_cfg_noc_usb3_axi_clk", 8, 120, 9}},

          package() {"CLOCK", package() {"gcc_usb30_master_clk", 8, 120, 9}},

          package() {"CLOCK", package() {"gcc_usb30_mock_utmi_clk", 8, 19200, 7}},

          package() {"CLOCK", package() {"gcc_usb3_phy_aux_clk", 8, 1200, 7}},

          package()
          {
            "BUSARB",
            Package()
            {
              3,
              "ICBID_MASTER_USB3",
              "ICBID_SLAVE_EBI1",
              671088640,
              671088640
            }
          },

          package()
          {
            "REQUIRED_RESOURCE",
            Package() {1, "/pmic/client/rail_cx", 4}
          },

          package()
          {
            "PMICVREGVOTE",
            package()
            {
              "PPP_RESOURCE_ID_CXO_BUFFERS_LNBBCLK1_A",
              6,
              1,
              0,
            },
          },
        },
        package()
        {

          "DSTATE",
          0x1,
        },
        package()
        {
          "DSTATE",
          0x2,

          package() { "REQUIRED_RESOURCE", package() {0, "/clk/snoc" , 0}},

          package() { "REQUIRED_RESOURCE", package() {0, "/clk/agr1", 0}},

          package() {"CLOCK", package() {"gcc_usb30_master_clk", 3, 9600, 5}},

          package() {"CLOCK", package() { "gcc_usb30_master_clk", 2 } },

          package() {"CLOCK", package() {"gcc_cfg_noc_usb3_axi_clk", 2}},

          package() {"CLOCK", package() {"gcc_aggre1_usb3_axi_clk", 2}},

          package() {"CLOCK", package() {"gcc_usb30_mock_utmi_clk", 2}},

          package() {"CLOCK", package() {"gcc_usb3_phy_aux_clk", 2}},

          package()
          {
            "PMICVREGVOTE",
            package()
            {
              "PPP_RESOURCE_ID_CXO_BUFFERS_LNBBCLK1_A",
              6,
              0,
              0,
            },
          },

          package()
          {
            "BUSARB",
            package()
            {
              3,
              "ICBID_MASTER_USB3",
              "ICBID_SLAVE_EBI1",
              0,
              0
            }
          },

          package()
          {
            "REQUIRED_RESOURCE",
            package() {1, "/pmic/client/rail_cx", 4}
          },

          package()
          {
            "PMICVREGVOTE",
            package()
            {

              "PPP_RESOURCE_ID_LDO12_A",
              1,
              1800000,
              2 ,
              1,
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

              "PPP_RESOURCE_ID_LDO24_A",
              1,
              3075000,
              196,
              1,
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
          package()
          {

            "PMICVREGVOTE",
            package()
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
        package()
        {

          "DSTATE",
          0x3,

          package() { "REQUIRED_RESOURCE", package() {0, "/clk/snoc" , 0}},

          package() { "REQUIRED_RESOURCE", package() {0, "/clk/agr1", 0}},

          package() {"CLOCK", package() {"gcc_usb30_master_clk", 3, 9600000, 1}},

          package() {"CLOCK", package() {"gcc_usb30_master_clk", 2}},

          package() {"CLOCK", package() {"gcc_cfg_noc_usb3_axi_clk", 2}},

          package() {"CLOCK", package() {"gcc_aggre1_usb3_axi_clk", 2}},

          package() {"CLOCK", package() {"gcc_usb30_mock_utmi_clk", 2}},

          package(){"CLOCK", package() {"gcc_usb3_phy_aux_clk", 2 }},

          package()
          {
            "PMICVREGVOTE",
            package()
            {
              "PPP_RESOURCE_ID_CXO_BUFFERS_LNBBCLK1_A",
              6,
              0,
              0,
            },
          },

          package()
          {
            "FOOTSWITCH",
            package()
              {
                "VDD_USB_30",
                2,
              },
          },

          package()
          {
            "BUSARB",
            package()
            {
              3,
              "ICBID_MASTER_USB3",
              "ICBID_SLAVE_EBI1",
              0,
              0
            }
          },

          package()
          {
            "REQUIRED_RESOURCE",
            package() { 1, "/pmic/client/rail_cx", 0}
          },

          package()
          {
            "PMICVREGVOTE",
            package()
            {
              "PPP_RESOURCE_ID_LDO24_A",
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
          package()
          {
            "PMICVREGVOTE",
            package()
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
          package()
          {
            "PMICVREGVOTE",
            package()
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

        package()
        {
          "ABANDON_DSTATE",
          3
        },
      },

      Package()
      {
          "DEVICE",
          "\\_SB.PTCC",
          Package()
          {
              "COMPONENT",0,
              Package(){"FSTATE", 0 },
              Package()
              {
                  "PSTATE", 0,

                  package()
                  {
                      "PMICVREGVOTE",
                      package()
                      {
                          "PPP_RESOURCE_ID_LDO24_A",
                          1,
                          3075000,
                          1000,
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
                          "PPP_RESOURCE_ID_LDO12_A",
                          1,
                          1800000,
                          1000,
                          1,
                          0,
                          1,
                          0,
                          0,
                          0,
                      },
                  },
              },
              Package()
              {
                  "PSTATE", 1,

                  package()
                  {
                      "PMICVREGVOTE",
                      package()
                      {
                          "PPP_RESOURCE_ID_LDO24_A",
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
              },
          },

          package() {
              "DSTATE", 0x0,
          },
          package() {
              "DSTATE", 0x1,
          },
          package() {
              "DSTATE", 0x2,
          },
          package() {
              "DSTATE", 0x3,
          },
      },

      Package()
      {
        "DEVICE",
        "\\_SB.USB0",
        Package()
        {
          "COMPONENT",
          0x0,
          Package() { "FSTATE", 0x0, },
          package()
          {
            "PSTATE",
            0x0,

            package() { "CLOCK", package() { "gcc_usb30_sleep_clk", 1}},

            package() { "CLOCK", package() { "gcc_usb30_sleep_clk", 9, 8,}},

            package() { "CLOCK", package() { "gcc_usb30_sleep_clk", 9, 12,}},

            package() { "CLOCK", package() { "gcc_usb30_mock_utmi_clk",9,10,}},

            package() {"CLOCK", package() {"gcc_usb3_phy_pipe_clk", 6, 0, 0, 0x0}},

            package() { "CLOCK", package() { "gcc_usb3_phy_pipe_clk", 1}},

            package() { "CLOCK", package() { "gcc_usb3_phy_pipe_clk", 9, 8,}},

            package() {"CLOCK", package() {"gcc_usb_phy_cfg_ahb2phy_clk", 1}},

            package() { "CLOCK", package() { "gcc_usb_phy_cfg_ahb2phy_clk", 9, 8,}},
          },
          package()
          {
            "PRELOAD_PSTATE",
            0,
          },
        },

        Package()
        {
          "DSTATE",
          0x0,

          package()
          {

            "PMICVREGVOTE",
            package()
            {
              "PPP_RESOURCE_ID_LDO12_A",
              1,
              1800000,
              28621,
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
              "PPP_RESOURCE_ID_LDO24_A",
              1,
              3075000,
              5180,
              1,
              0,
              1,
              0,
              0,
              0,
            }
          },
          package()
          {

            "PMICVREGVOTE",
            package()
            {
              "PPP_RESOURCE_ID_LDO2_A",
              1,
              1200000,
              10000,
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
              "PPP_RESOURCE_ID_LDO1_A",
              1,
              880000,
              29966,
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
            "FOOTSWITCH",
            package()
            {
              "VDD_USB_30",
              1,
            },
          },

          package() { "REQUIRED_RESOURCE", Package() { 1, "/clk/snoc", 120000}},

          package() {"REQUIRED_RESOURCE", Package() { 1, "/clk/agr1", 1}},

          package() {"CLOCK", package() {"gcc_aggre1_usb3_axi_clk",  8, 120, 9}},

          package() {"CLOCK", package() {"gcc_cfg_noc_usb3_axi_clk", 8, 120, 9}},

          package() {"CLOCK", package() {"gcc_usb30_master_clk", 8, 120, 9}},

          package() {"CLOCK", package() {"gcc_usb30_mock_utmi_clk", 8, 19200, 7}},

          package() {"CLOCK", package() {"gcc_usb3_phy_aux_clk", 8, 1200, 7}},

          package()
          {
            "BUSARB",
            Package()
            {
              3,
              "ICBID_MASTER_USB3",
              "ICBID_SLAVE_EBI1",
              671088640,
              671088640
            }
          },

          package()
          {
            "REQUIRED_RESOURCE",
            Package() {1, "/pmic/client/rail_cx", 4}
          },

          package()
          {
            "PMICVREGVOTE",
            package()
            {
              "PPP_RESOURCE_ID_CXO_BUFFERS_LNBBCLK1_A",
              6,
              1,
              0,
            },
          },
        },
        package()
        {
          "DSTATE",
          0x1,

          package() { "REQUIRED_RESOURCE", package() {0, "/clk/snoc", 0}},

          package() { "REQUIRED_RESOURCE", package() {0, "/clk/agr1", 0}},

          package() {"CLOCK", package() {"gcc_usb30_master_clk", 3, 9600, 5}},

          package() {"CLOCK", package() {"gcc_usb30_master_clk", 2}},

          package() {"CLOCK", package() {"gcc_cfg_noc_usb3_axi_clk", 2}},

          package() {"CLOCK", package() {"gcc_aggre1_usb3_axi_clk", 2}},

          package() {"CLOCK", package() {"gcc_usb30_mock_utmi_clk", 2}},

          package() {"CLOCK", package() {"gcc_usb3_phy_aux_clk", 2}},

          package()
          {
            "PMICVREGVOTE",
            package()
            {
              "PPP_RESOURCE_ID_CXO_BUFFERS_LNBBCLK1_A",
              6,
              0,
              0,
            },
          },

          package()
          {
            "BUSARB",
            package()
            {
              3,
              "ICBID_MASTER_USB3",
              "ICBID_SLAVE_EBI1",
              0,
              0
            }
          },

          package()
          {
            "REQUIRED_RESOURCE",
            package() { 1, "/pmic/client/rail_cx", 0}
          },

          package()
          {
            "PMICVREGVOTE",
            package()
            {

              "PPP_RESOURCE_ID_LDO12_A",
              1,
              1800000,
              2 ,
              1,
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

              "PPP_RESOURCE_ID_LDO24_A",
              1,
              3075000,
              16,
              1,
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
              "PPP_RESOURCE_ID_LDO2_A",
              1,
              1200000,
              0,
              1,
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
              "PPP_RESOURCE_ID_LDO1_A",
              1,
              880000,
              1100,
              1,
              0,
              0,
              0,
              0,
              0,
            },
          },
        },
        package()
        {
          "DSTATE",
          0x2,

          package() { "REQUIRED_RESOURCE", package() {0, "/clk/snoc" , 0}},

          package() { "REQUIRED_RESOURCE", package() {0, "/clk/agr1", 0}},

          package() {"CLOCK", package() {"gcc_usb30_master_clk", 3, 9600000, 1}},

          package() {"CLOCK", package() {"gcc_usb30_master_clk", 2}},

          package() {"CLOCK", package() {"gcc_cfg_noc_usb3_axi_clk", 2}},

          package() {"CLOCK", package() {"gcc_aggre1_usb3_axi_clk", 2}},

          package() {"CLOCK", package() {"gcc_usb30_mock_utmi_clk", 2}},

          package(){"CLOCK", package() {"gcc_usb3_phy_aux_clk", 2 }},

          package()
          {
            "PMICVREGVOTE",
            package()
            {
              "PPP_RESOURCE_ID_CXO_BUFFERS_LNBBCLK1_A",
              6,
              0,
              0,
            },
          },

          package()
          {
            "FOOTSWITCH",
            package()
            {
              "VDD_USB_30",
              1,
            },
          },

          package()
          {
            "BUSARB",
            Package()
            {
              3,
              "ICBID_MASTER_USB3",
              "ICBID_SLAVE_EBI1",
               0,
               0
            }
          },

          package()
          {
            "REQUIRED_RESOURCE",
            package() { 1, "/pmic/client/rail_cx", 0}
          },

          package()
          {
            "PMICVREGVOTE",
            package()
            {

              "PPP_RESOURCE_ID_LDO12_A",
              1,
              1800000,
              2 ,
              1,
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

              "PPP_RESOURCE_ID_LDO24_A",
              1,
              3075000,
              16,
              1,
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
              "PPP_RESOURCE_ID_LDO2_A",
              1,
              1200000,
              0,
              1,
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
              "PPP_RESOURCE_ID_LDO1_A",
              1,
              880000,
              1100,
              1,
              0,
              0,
              0,
              0,
              0,
            },
          },

        },
        package()
        {
          "DSTATE",
          0x3,

          package() { "REQUIRED_RESOURCE", package() {0, "/clk/snoc" , 0}},

          package() { "REQUIRED_RESOURCE", package() {0, "/clk/agr1", 0}},

          package() {"CLOCK", package() {"gcc_usb30_master_clk", 3, 9600000, 1}},

          package() {"CLOCK", package() {"gcc_usb30_master_clk", 2}},

          package() {"CLOCK", package() {"gcc_cfg_noc_usb3_axi_clk", 2}},

          package() {"CLOCK", package() {"gcc_aggre1_usb3_axi_clk", 2}},

          package() {"CLOCK", package() {"gcc_usb30_mock_utmi_clk", 2}},

          package(){"CLOCK", package() {"gcc_usb3_phy_aux_clk", 2 }},

          package()
          {
            "PMICVREGVOTE",
            package()
            {
              "PPP_RESOURCE_ID_CXO_BUFFERS_LNBBCLK1_A",
              6,
              0,
              0,
            },
          },

          package()
          {
            "FOOTSWITCH",
            package()
            {
              "VDD_USB_30",
              2,
            },
          },

          package()
          {
            "BUSARB",
             package()
             {
               3,
               "ICBID_MASTER_USB3",
               "ICBID_SLAVE_EBI1",
               0,
               0
             }
           },

          package() {"REQUIRED_RESOURCE", package() {1, "/pmic/client/rail_cx", 0 }},

          package()
          {
            "PMICVREGVOTE",
            package()
            {
              "PPP_RESOURCE_ID_LDO24_A",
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
          package()
          {
            "PMICVREGVOTE",
            package()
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
          package()
          {
            "PMICVREGVOTE",
            package()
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

        package()
        {
          "ABANDON_DSTATE",
          3
        },
      },

    })
}
