

Scope(\_SB.PEP0){

    Method(SMMD){
        Return(SMMC)
    }
    Name(SMMC,
    Package(){

        Package(){
            "DEVICE",
            "\\_SB.MMU0",

            Package(){
                "COMPONENT",
                0,
                Package(){
                    "FSTATE",
                    0,

                    Package() { "FOOTSWITCH", Package() { "VDD_HLOS1_ALL_MMSS_SMMU",   1 }},

                    Package() { "CLOCK", Package() { "gcc_hlos1_all_mmss_smmu_clk",   1 }},

                },
                Package(){
                    "FSTATE",
                    1,

                    Package() { "CLOCK", Package() { "gcc_hlos1_all_mmss_smmu_clk",   2 }},

                    Package() { "FOOTSWITCH", Package() { "VDD_HLOS1_ALL_MMSS_SMMU",   2 }},

                },
            },
        },

        Package(){
            "DEVICE",
            "\\_SB.MMU1",

            Package(){
                "COMPONENT",
                0,
                Package(){
                    "FSTATE",
                    0,

                    Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                        1    }},

                    Package() { "FOOTSWITCH", Package() { "VDD_HLOS1_GPU_SMMU",   1 }},

                    Package() { "CLOCK", Package() { "gcc_hlos1_gpu_smmu_clk",   1 }},

                },
                Package(){
                    "FSTATE",
                    1,

                    Package() { "REQUIRED_RESOURCE", Package() {      1,       "/clk/gfx",                        0    }},

                    Package() { "CLOCK", Package() { "gcc_hlos1_gpu_smmu_clk",   2 }},

                    Package() { "FOOTSWITCH", Package() { "VDD_HLOS1_GPU_SMMU",   2 }},
                },
            },
        },

        Package(){
            "DEVICE",
            "\\_SB.MMU2",

            Package(){
                "COMPONENT",
                0,
                Package(){
                    "FSTATE",
                    0,

                    Package() { "FOOTSWITCH", Package() { "VDD_HLOS1_ALL_LPASS_SMMU",   1 }},

                    Package() { "CLOCK", Package() { "gcc_hlos1_all_lpass_smmu_clk",   1 }},

                },
                Package(){
                    "FSTATE",
                    1,

                    Package() { "CLOCK", Package() { "gcc_hlos1_all_lpass_smmu_clk",   2 }},

                    Package() { "FOOTSWITCH", Package() { "VDD_HLOS1_ALL_LPASS_SMMU",   2 }},
                },
            },
        },

        Package(){
            "DEVICE",
            "\\_SB.MMU3",

            Package(){
                "COMPONENT",
                0,
                Package(){
                    "FSTATE",
                    0,

                    package(){ "REQUIRED_RESOURCE", package(){ 1, "/clk/agr2", 1}, },
                },
                Package(){
                    "FSTATE",
                    1,

                    package(){ "REQUIRED_RESOURCE", package(){ 1, "/clk/agr2", 0}, },
                },
            },
        },

            })
}
