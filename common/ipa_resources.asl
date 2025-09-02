

Scope(\_SB.PEP0)
{
    Method(IPMD){
        Return(IPSC)
    }

    Name(IPSC,
    Package()
    {
        Package()
        {
            "DEVICE",
            "\\_SB.IPA",
            Package()
            {
                "COMPONENT",
                0x0,
                Package()
                {
                    "FSTATE",
		    0x0,
                    Package() {"REQUIRED_RESOURCE", Package() {1, "/clk/ipa", 75000},},
                },
                Package()
                {
                    "FSTATE",
                    0x1,
                    Package() {"REQUIRED_RESOURCE", Package() {1, "/clk/ipa", 0},},
                },
            },
        },
    })
}
