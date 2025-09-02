Scope(\_SB.PEP0)
{

	Name(NDCV,
	    Package ()
        {
	        Package()
	        {
		        "CHIP_INFO",
                292,
                1,
                0,

      		    2,

                Package()
		        {
                    "BIG",
			        4,
		            "apcs_cluster1_clk",
				    Package(){1056, 1536},
				    3,
				    Package(){0, 11, 17},
		        },

                Package()
		        {
                    "LITTLE",
			        4,
		            "apcs_cluster0_clk",
				    Package(){960, 1478},
				    3,
				    Package(){0, 9, 16},
		        },

			    Package()
		        {
                    "CCI",
		            "",
		        },
            },

			Package()
	        {
		        "CHIP_INFO",
                292,
                2,
                0,

      		    2,

                Package()
		        {
                    "BIG",
			        4,
		            "apcs_cluster1_clk",
				    Package(){300, 1133, 1728},
				    3,
				    Package(){0, 11, 19},
		        },

                Package()
		        {
                    "LITTLE",
			        4,
		            "apcs_cluster0_clk",
				    Package(){300, 1037, 1555},
				    3,
				    Package(){0, 10, 17},
		        },

			    Package()
		        {
                    "CCI",
		            "",
		        },
            },

			Package()
	        {
		        "CHIP_INFO",
                319,
                1,
                0,

      		    2,

                Package()
		        {
                    "BIG",
			        4,
		            "apcs_cluster1_clk",
				    Package(){300, 1133, 1728},
				    3,
				    Package(){0, 11, 17},
		        },

                Package()
		        {
                    "LITTLE",
			        4,
		            "apcs_cluster0_clk",
				    Package(){300, 1037, 1555},
				    3,
				    Package(){0, 9, 16},
		        },

			    Package()
		        {
                    "CCI",
		            "",
		        },
            },

			Package()
	        {
		        "CHIP_INFO",
                319,
                2,
                0,

      		    2,

                Package()
		        {
                    "BIG",
			        4,
		            "apcs_cluster1_clk",
				    Package(){300, 1133, 1728},
				    3,
				    Package(){0, 11, 19},
		        },

                Package()
		        {
                    "LITTLE",
			        4,
		            "apcs_cluster0_clk",
				    Package(){300, 1037, 1555},
				    3,
				    Package(){0, 10, 17},
		        },

			    Package()
		        {
                    "CCI",
		            "",
		        },
            },

        })

    Method(LDCV)
	{
        return(NDCV)
    }
}