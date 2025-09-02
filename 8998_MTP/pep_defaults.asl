

Scope(\_SB.PEP0)
{
    Method(LDRS){
        return(NDRS)
    }

    Name( NDRS,
        
        package(){
            "DEFAULT_RESOURCES",

            package()
            {
                "WORKAROUND",
                "CNOC_PERIPH_DEFAULT_ON",
                "BOOT",

                package()
                {
                    "RESOURCES",

                    package(){ "REQUIRED_RESOURCE", package(){ 1, "/clk/cnoc_periph", 1} },

                },
            },

            package()
            {
                "WORKAROUND",
                "GRAPHICS_RAIL_DEFAULT_OFF",
                "BOOT",

                package()
                {
                    "RESOURCES",

                    Package() { "CLOCK", Package() { "gcc_gpu_cfg_ahb_clk",   1   }},

                    Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                        1    }},

                    Package() { "CLOCK", Package() { "gcc_gpu_bimc_gfx_clk",  1   }},
                    Package() { "CLOCK", Package() { "gcc_bimc_gfx_clk",      1   }},

                    Package() { "CLOCK", Package() { "gcc_bimc_gfx_clk",      2   }},
                    Package() { "CLOCK", Package() { "gcc_gpu_bimc_gfx_clk",  2   }},

                    Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                        0    }},

                    Package() { "CLOCK", Package() { "gcc_gpu_cfg_ahb_clk",   2   }},

                },
            },

            package()
            {
                "WORKAROUND",
                "CODEC_GPIO_ON",
                "BOOT",
                Package()
                {
                    "RESOURCES",
                    package()
                    {
                        "TLMMGPIO",
                        package()
                        {
                            64,
                            0,
                            0,
                            1,
                            0,
                            7,
                        },
                    },
                },
            },

            package()
            {
                "WORKAROUND",
                "RF_CLK2_DEFAULT_OFF",
                "BOOT",
                Package()
                {
                    "RESOURCES",

                    package()
                    {
                        "PMICVREGVOTE",
                        package()
                        {
                            "PPP_RESOURCE_ID_CXO_BUFFERS_RFCLK2_A",
                            6,
                            1,
                            0,
                        },
                    },

                    package()
                    {
                        "PMICVREGVOTE",
                        package()
                        {
                            "PPP_RESOURCE_ID_CXO_BUFFERS_RFCLK2_A",
                            6,
                            0,
                            0,
                        },
                    },
                },
            },

        })
}
