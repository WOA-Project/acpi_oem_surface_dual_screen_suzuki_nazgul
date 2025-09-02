

Scope(\_SB.QDSS)
{

    Method (TPDA)
    {
        Return
        (
            Package()
            {

                "QDSS",
                "APSS",
                "MSS",
                "NAV",
                "OLC",
                "SP",
            }
        )
    }

    Method (TPDM)
    {
        Return
        (
            Package()
            {

                "VSENSE",
                "DCC",
                "PRNG",
                "QM",
                "PIMEM",
                "KryoB",
                "MSS",
                "NAV",
                "OLC",
                "SP",
            }
        )
    }

    Method (AGGC)
    {
        Return
        (
            Package()
            {
                Package()
                {
                    0,
                    0x06004000,
                    0x1000,
                    65,
                    Package()
                    {
                        "BC",
                        Package() { 7, 32},
                        Package() { 9, 32},
                    },
                    Package()
                    {
                        "TC",
                        Package() { 9, 32},
                    },
                    Package()
                    {
                        "DSB",
                        Package() { 7, 32},
                        Package() { 9, 32},
                    },
                    Package()
                    {
                        "CMB",
                        Package() { 3,  8},
                        Package() { 4,  8},
                        Package() { 5, 32},
                        Package() { 9, 64},
                    },
                },

                Package()
                {
                    1,
                    0x07BC2000,
                    0x1000,
                    66,
                    Package()
                    {
                        "DSB",
                        Package() { 0, 32},
                    },
                },

                Package()
                {
                    2,
                    0x07043000,
                    0x1000,
                    67,
                    Package()
                    {
                        "DSB",
                        Package() { 0, 64},
                    },
                    Package()
                    {
                        "CMB",
                        Package() { 0, 64},
                    },
                },

                Package()
                {
                    3,
                    0x07191000,
                    0x1000,
                    68,
                    Package()
                    {
                        "CMB",
                        Package() { 0, 32},
                    },
                },

                Package()
                {
                    4,
                    0x07B92000,
                    0x1000,
                    69,
                    Package()
                    {
                        "CMB",
                        Package() { 0, 64},
                    },
                },

                Package()
                {
                    5,
                    0x07082000,
                    0x1000,
                    70,
                    Package()
                    {
                        "CMB",
                        Package() { 0, 32},
                    },
                },
            }
        )
    }

    Method (MONC)
    {
        Return
        (
            Package()
            {
                Package()
                {
                    0,
                    0x07038000,
                    0x1000,
                    0,
                    3,
                },

                Package()
                {
                    1,
                    0x07054000,
                    0x1000,
                    0,
                    4,
                },

                Package()
                {
                    2,
                    0x0704C000,
                    0x1000,
                    0,
                    5,
                },

                Package()
                {
                    3,
                    0x071D0000,
                    0x1000,
                    0,
                    7,
                },

                Package()
                {
                    4,
                    0x07050000,
                    0x1000,
                    0,
                    9,
                },

                Package()
                {
                    5,
                    0x07BC0000,
                    0x1000,
                    1,
                    0,
                },

                Package()
                {
                    6,
                    0x07042000,
                    0x1000,
                    2,
                    0,
                },

                Package()
                {
                    7,
                    0x07190000,
                    0x1000,
                    3,
                    0,
                },

                Package()
                {
                    8,
                    0x07B90000,
                    0x1000,
                    4,
                    0,
                },

                Package()
                {
                    9,
                    0x07080000,
                    0x1000,
                    5,
                    0,
                },
            }
        )
    }
}