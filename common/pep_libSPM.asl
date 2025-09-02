Scope(\_SB.PEP0)
{
	Method(LSPM){
        return(NSPM)
    }

    Name( NSPM, package(){
			"SPM_CONFIG",
            11,
            3,
            package(){
                "SPM_CLUSTER_CONFIG",
                5,
                5,
                1,
            },
            package(){
                "SPM_PHYS_CONFIG",

                0x17989000,
                0x17999000,
				0x179A9000,
				0x179B9000,
                0x17912000,

                0x17889000,
                0x17899000,
				0x178A9000,
				0x178B9000,
                0x17812000,

                0x179D2000,
            }
		})
}
