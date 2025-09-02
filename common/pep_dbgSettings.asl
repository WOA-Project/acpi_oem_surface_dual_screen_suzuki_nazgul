Scope(\_SB.PEP0)
{
    Method(LDBG){
        return(NDBG)
    }

    Name( NDBG,
                package(){
            "DEBUGGERS",
            package()
            {
                "TYPE",
                "SERIAL",
                package()
                {
                    "INSTANCES",
                    "\\_SB.UARD",
                },

                package()
                {
                    "DEBUG_ON",
                    package(){ "CLOCK", package(){ "gcc_blsp2_uart2_apps_clk", 1}},
                    package(){ "CLOCK", package(){ "gcc_blsp2_ahb_clk", 1}},
                    package(){ "CLOCK", package(){ "gcc_blsp2_uart2_apps_clk", 9, 8,}},
                    package(){ "CLOCK", package(){ "gcc_blsp2_ahb_clk", 9, 8,}},
                },

                package()
                {
                    "DEBUG_OFF",
                }
            },

            package()
            {
                "TYPE",
                "USB3.0",
                package()
                {
                    "INSTANCES",
                    "\\_SB.URS0",
                },

                package()
                {
                    "DEBUG_ON",

                    package()
                    {
                      "PMICVREGVOTE",
                      package()
                      {
                        "PPP_RESOURCE_ID_LDO24_A",
                        1,
                        3075000,
                        5800,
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
                        41100,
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
                        41100,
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
                        1000000,
                        26000,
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

                    package() { "CLOCK", package() { "gcc_usb30_sleep_clk", 1}},

                    package() { "CLOCK", package() { "gcc_usb30_sleep_clk", 9, 8,}},

                    package() { "CLOCK", package() { "gcc_usb30_sleep_clk", 9, 12,}},

                    package() {"REQUIRED_RESOURCE", Package() { 1, "/clk/snoc", 120000}},

                    package() {"REQUIRED_RESOURCE", Package() { 1, "/clk/agr1", 1}},

                    package() {"CLOCK", package() {"gcc_aggre1_usb3_axi_clk",  8, 120, 9}},

                    package() {"CLOCK", package() {"gcc_cfg_noc_usb3_axi_clk", 8, 120, 9}},

                    package() {"CLOCK", package() {"gcc_usb30_master_clk", 8, 120, 9}},

                    package() { "CLOCK", package() { "gcc_usb30_mock_utmi_clk",9,10,}},

                    package() {"CLOCK", package() {"gcc_usb30_mock_utmi_clk", 8, 19200, 7}},

                    package() {"CLOCK", package() {"gcc_usb3_phy_aux_clk", 8, 1200, 7}},

                    package() {"CLOCK", package() {"gcc_usb_phy_cfg_ahb2phy_clk", 1}},

                    package() {"CLOCK", package() {"gcc_usb3_phy_pipe_clk", 6, 0, 0, 0x0}},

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
                    "DEBUG_OFF",
                }
            }
        })
}
