

Scope(\_SB.PEP0)
{
	Method(V5M1)
	{
		Name(TAB5,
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

		Return(TAB5)
	}

	Method(V5M2)
	{
		Name(TAB5,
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
					"0",
						Package(){
						"CPR_REV",
						"*",

							Package(){"VC_BAND",       "APC1",             "0",           "20"},
							Package(){"VC_BAND",       "APC1",             "1",           "24"},
							Package(){"VC_BAND",       "APC1",             "2",           "25"},
							Package(){"VC_BAND",       "APC1",             "3",           "32"},
						},
					},
					Package(){
					"SPEEDBIN_INFO",
					"1",
						Package(){
						"CPR_REV",
						"*",

							Package(){"VC_BAND",       "APC1",             "0",           "20"},
							Package(){"VC_BAND",       "APC1",             "1",           "24"},
							Package(){"VC_BAND",       "APC1",             "2",           "25"},
							Package(){"VC_BAND",       "APC1",             "3",           "26"},
						},
					},
					Package(){
					"SPEEDBIN_INFO",
					"2",
						Package(){
						"CPR_REV",
						"*",

							Package(){"VC_BAND",       "APC1",             "0",           "20"},
							Package(){"VC_BAND",       "APC1",             "1",           "24"},
							Package(){"VC_BAND",       "APC1",             "2",           "25"},
							Package(){"VC_BAND",       "APC1",             "3",           "30"},
						},
					},
					Package(){
					"SPEEDBIN_INFO",
					"3",
						Package(){
						"CPR_REV",
						"*",

							Package(){"VC_BAND",       "APC1",             "0",           "20"},
							Package(){"VC_BAND",       "APC1",             "1",           "24"},
							Package(){"VC_BAND",       "APC1",             "2",           "25"},
							Package(){"VC_BAND",       "APC1",             "3",           "30"},
						},
					},
				},
			},
		})

		Return(TAB5)
	}

	Method(V5A1)
	{
		Name(TAB5,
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

		Return(TAB5)
	}

	Method(V5A2)
	{
		Name(TAB5,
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
					"0",
						Package(){
						"CPR_REV",
						"*",

							Package(){"VC_BAND",       "APC1",             "0",           "20"},
							Package(){"VC_BAND",       "APC1",             "1",           "24"},
							Package(){"VC_BAND",       "APC1",             "2",           "25"},
							Package(){"VC_BAND",       "APC1",             "3",           "32"},
						},
					},
					Package(){
					"SPEEDBIN_INFO",
					"1",
						Package(){
						"CPR_REV",
						"*",

							Package(){"VC_BAND",       "APC1",             "0",           "20"},
							Package(){"VC_BAND",       "APC1",             "1",           "24"},
							Package(){"VC_BAND",       "APC1",             "2",           "25"},
							Package(){"VC_BAND",       "APC1",             "3",           "26"},
						},
					},
					Package(){
					"SPEEDBIN_INFO",
					"2",
						Package(){
						"CPR_REV",
						"*",

							Package(){"VC_BAND",       "APC1",             "0",           "20"},
							Package(){"VC_BAND",       "APC1",             "1",           "24"},
							Package(){"VC_BAND",       "APC1",             "2",           "25"},
							Package(){"VC_BAND",       "APC1",             "3",           "30"},
						},
					},
					Package(){
					"SPEEDBIN_INFO",
					"3",
						Package(){
						"CPR_REV",
						"*",

							Package(){"VC_BAND",       "APC1",             "0",           "20"},
							Package(){"VC_BAND",       "APC1",             "1",           "24"},
							Package(){"VC_BAND",       "APC1",             "2",           "25"},
							Package(){"VC_BAND",       "APC1",             "3",           "30"},
						},
					},
				},
			},
		})

		Return(TAB5)
	}
}
