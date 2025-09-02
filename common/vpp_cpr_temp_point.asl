

Scope(\_SB.PEP0)
{
	Method(V6M1)
	{
		Name(TAB6,
		Package(){
		"VPP_SETTING",
		"1",
		"0",
		"132",
			Package(){
			"FOUNDRY",
			"*",
				Package(){
				"CHIP_INFO",
				"292",
				"1",
				"*",
					Package(){
					"SPEEDBIN_INFO",
					"*",
						Package(){
						"CPR_REV",
						"*",

						},
					},
				},
			},
		})
		Return(TAB6)
	}

	Method(V6M2)
	{
		Name(TAB6,
		Package(){
		"VPP_SETTING",
		"1",
		"0",
		"132",
			Package(){
			"FOUNDRY",
			"*",
				Package(){
				"CHIP_INFO",
				"292",
				"2",
				"*",
					Package(){
					"SPEEDBIN_INFO",
					"*",
						Package(){
						"CPR_REV",
						"*",

						Package(){"TEMP_POINT",        "GFX",                "0",                "50"},
						Package(){"TEMP_POINT",       "APC0",                "0",                "50"},
						Package(){"TEMP_POINT",       "APC1",                "0",                "50"},
						},
					},
				},
			},
		})
		Return(TAB6)
	}

	Method(V6A1)
	{
		Name(TAB6,
		Package(){
		"VPP_SETTING",
		"1",
		"0",
		"132",
			Package(){
			"FOUNDRY",
			"*",
				Package(){
				"CHIP_INFO",
				"319",
				"1",
				"*",
					Package(){
					"SPEEDBIN_INFO",
					"*",
						Package(){
						"CPR_REV",
						"*",

						},
					},
				},
			},
		})
		Return(TAB6)
	}

	Method(V6A2)
	{
		Name(TAB6,
		Package(){
		"VPP_SETTING",
		"1",
		"0",
		"132",
			Package(){
			"FOUNDRY",
			"*",
				Package(){
				"CHIP_INFO",
				"319",
				"2",
				"*",
					Package(){
					"SPEEDBIN_INFO",
					"*",
						Package(){
						"CPR_REV",
						"*",

						Package(){"TEMP_POINT",        "GFX",                "0",                "50"},
						Package(){"TEMP_POINT",       "APC0",                "0",                "50"},
						Package(){"TEMP_POINT",       "APC1",                "0",                "50"},
						},
					},
				},
			},
		})
		Return(TAB6)
	}
}
