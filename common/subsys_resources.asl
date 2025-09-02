

Scope(\_SB_.PEP0)
{

    Method(SPMD)
    {
        Return(SPCC)
    }

    Name(SPCC,
    Package ()
    {
        Package()
        {
            "DEVICE",
            "\\_SB.AMSS",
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
                    "PSTATE",
                    0x0,

                    Package(){
                        "PMICVREGVOTE",
                        Package(){
                            "PPP_RESOURCE_ID_SMPS2_C",
                            2,
                            752000,
                            2200000,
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

                    Package() {
                        "REQUIRED_RESOURCE",
                        Package() {
                               1,
                               "/pmic/client/rail_cx",
                               256,
                            },
                        },

                    Package() {
                        "REQUIRED_RESOURCE",
                            Package() {
                            1,
                            "/pmic/client/rail_mx",
                            256,
                        },
                    },

                    Package() {
                        "REQUIRED_RESOURCE",
                        Package() {
                            1,
                            "/clk/ipa",
                            7500
                        },
                    },
                },
                Package(){
                    "PSTATE",
                    1,

                    Package() {
                       "REQUIRED_RESOURCE",
                       Package() {
                           1,
                           "/pmic/client/rail_cx",
                           0,
                        },
                    },

                    Package() {
                       "REQUIRED_RESOURCE",
                       Package() {
                           1,
                           "/pmic/client/rail_mx",
                           0,
                        },
                    },

                    Package() {
                        "REQUIRED_RESOURCE",
                        Package() {
                            1,
                            "/clk/ipa",
                            0
                        },
                    },
                },
                Package(){
                    "PSTATE",
                    2,

                    Package(){
                        "PMICVREGVOTE",
                        Package(){
                            "PPP_RESOURCE_ID_SMPS2_C",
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
                0x3,
            }
        },

        Package()
        {
            "DEVICE",
            "\\_SB.ADSP",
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
                    "PSTATE",
                    0x0,
                },
                Package(){
                    "PSTATE",
                    1,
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
                0x3,
            },
        },

        Package()
        {
            "DEVICE",
            "\\_SB.SCSS",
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
                    "PSTATE",
                    0x0,

                    Package()
                    {
                        "PMICVREGVOTE",
                        package()
                        {
                            "PPP_RESOURCE_ID_RWAY_SSC_MX",
                            11,
                            "RAIL_VOLTAGE_LEVEL_NOMINAL",
                            "RAIL_VOLTAGE_LEVEL_OFF",
                        },
                    },

                    Package()
                    {
                        "PMICVREGVOTE",
                        package()
                        {
                            "PPP_RESOURCE_ID_RWAY_SSC_CX",
                            11,
                            "RAIL_VOLTAGE_LEVEL_NOMINAL",
                            "RAIL_VOLTAGE_LEVEL_OFF",
                        },
                    },

                    Package()
                    {
                        "PMICVREGVOTE",
                        Package()
                        {
                            "PPP_RESOURCE_ID_LVS2_A",
                            4,
                            1800000,
                            20900,
                            1,
                            0,
                        },
                    },

                    Package(){ "REQUIRED_RESOURCE", Package(){ 1, "/clk/agr2", 1}, },

                },
                Package()
                {
                    "PSTATE",
                    0x1,

                    Package()
                    {
                        "PMICVREGVOTE",
                        package()
                        {
                            "PPP_RESOURCE_ID_RWAY_SSC_CX",
                            11,
                            "RAIL_VOLTAGE_LEVEL_OFF",
                            "RAIL_VOLTAGE_LEVEL_OFF",
                        },
                    },
					Package()
                    {
                        "PMICVREGVOTE",
                        package()
                        {
                          "PPP_RESOURCE_ID_RWAY_SSC_MX",
                          11,
                          "RAIL_VOLTAGE_LEVEL_OFF",
                          "RAIL_VOLTAGE_LEVEL_OFF",
                        },
                    },

                    Package()
                    {
                        "PMICVREGVOTE",
                        Package()
                        {
                            "PPP_RESOURCE_ID_LVS2_A",
                            4,
                            1800000,
                            27520,
                            1,
                            0,
                        },
                    },

                    Package(){ "REQUIRED_RESOURCE", Package(){ 1, "/clk/agr2", 1}, },

                },
                Package(){
                    "PSTATE",
                    2,

                    Package()
                    {
                        "PMICVREGVOTE",
                        package()
                        {
                            "PPP_RESOURCE_ID_RWAY_SSC_CX",
                            11,
                            "RAIL_VOLTAGE_LEVEL_OFF",
                            "RAIL_VOLTAGE_LEVEL_OFF",
                        },
                    },
					Package()
                    {
                        "PMICVREGVOTE",
                        package()
                        {
                            "PPP_RESOURCE_ID_RWAY_SSC_MX",
                            11,
                            "RAIL_VOLTAGE_LEVEL_OFF",
                            "RAIL_VOLTAGE_LEVEL_OFF",
                        },
                    },
                    Package()
                    {
                        "PMICVREGVOTE",
                        Package()
                        {
                            "PPP_RESOURCE_ID_LVS2_A",
                            4,
                            0,
                            0,
                            0,
                            0,
                        },
                    },

                    Package(){ "REQUIRED_RESOURCE", Package(){ 2, "/clk/agr2", 1}, },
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
                0x3,
            },
        },

    })

}
