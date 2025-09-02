

Scope(\_SB_.PEP0)
{

    Method(CRMD)
    {
        Return(CRCC)
    }

    Name(CRCC,
    Package ()
    {

        Package()
        {
            "DEVICE",
            "\\_SB.QBCC",

            Package()
            {
                "COMPONENT",
                0x0,
                Package()
                {
                    "FSTATE",
                    0x0,

                    package() {"BUSARB", Package() { 3, "ICBID_MASTER_APPSS_PROC", "ICBID_SLAVE_PRNG", 800000000, 0}},

		            package()
                    {
                        "CLOCK",
                        package()
                        {
                            "gcc_prng_ahb_clk",
                            1,
                            0,
                            1,
                        }
                    },
                },
                Package()
                {
                    "FSTATE",
                    0x1,

                    package() {"BUSARB", Package() { 3, "ICBID_MASTER_APPSS_PROC", "ICBID_SLAVE_PRNG", 0, 0}},

		            package()
                    {
                        "CLOCK",
                        package()
                        {
                            "gcc_prng_ahb_clk",
                            2,
                            0,
                            1,
                        }
                    },

                },
    	    },

	    }
    })
}
