

Scope(\_SB.PEP0)
{
	Method(CTSN)
	{
		return (THSD)
	}

    Method(PEPH)
    {
       Return(Package()
       {
          "ACPI\\VEN_QCOM&DEV_0035",
       })
    }

	Method(BCLH)
    {
       Return(Package()
       {
          "ACPI\\VEN_QCOM&DEV_0093",
       })
    }

    Name(THSD,

		Package()
		{

			Package()
			{
				22,

				Package() {"ACPI\\VEN_QCOM&DEV_007D", 0},
				Package() {"ACPI\\VEN_QCOM&DEV_007E", 1},
				Package() {"ACPI\\VEN_QCOM&DEV_007F", 2},
				Package() {"ACPI\\VEN_QCOM&DEV_0080", 3},
				Package() {"ACPI\\VEN_QCOM&DEV_0081", 4},
				Package() {"ACPI\\VEN_QCOM&DEV_0082", 5},
				Package() {"ACPI\\VEN_QCOM&DEV_0083", 6},
				Package() {"ACPI\\VEN_QCOM&DEV_0084", 7},
				Package() {"ACPI\\VEN_QCOM&DEV_0085", 8},
				Package() {"ACPI\\VEN_QCOM&DEV_0086", 9},
				Package() {"ACPI\\VEN_QCOM&DEV_0087", 10},
				Package() {"ACPI\\VEN_QCOM&DEV_00AD", 11},
				Package() {"ACPI\\VEN_QCOM&DEV_00AE", 12},
				Package() {"ACPI\\VEN_QCOM&DEV_00AF", 13},
				package() {"ACPI\\VEN_QCOM&DEV_00B0", 14},
				Package() {"ACPI\\VEN_QCOM&DEV_00B1", 15},
				Package() {"ACPI\\VEN_QCOM&DEV_00CD", 16},
				Package() {"ACPI\\VEN_QCOM&DEV_00CE", 17},
				Package() {"ACPI\\VEN_QCOM&DEV_00CF", 18},
				Package() {"ACPI\\VEN_QCOM&DEV_00D0", 19},
				Package() {"ACPI\\VEN_QCOM&DEV_00D1", 20},
				Package() {"ACPI\\VEN_QCOM&DEV_00DF", 21},
			},

			Package()
			{
				3,

				Package()
				{
					"ACPI\\VEN_QCOM&DEV_00B2",
					22,
					5,
					Package () {1, 2, 3, 4, 5},
				},

				Package()
				{
					"ACPI\\VEN_QCOM&DEV_00B3",
					23,
					6,
					Package () {6, 7, 8, 9, 10, 11},
				},

				Package()
				{
					"ACPI\\VEN_QCOM&DEV_00B4",
					24,
					22,
					Package () {0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21},
				},
			},

			Package ()
			{
				10,

				Package() {"SYS_THERM1",  "ACPI\\VEN_QCOM&DEV_0099", 0,                 0},
				Package() {"SYS_THERM2",  "ACPI\\VEN_QCOM&DEV_009A", 1,                 0 },
				Package() {"PA_THERM",    "ACPI\\VEN_QCOM&DEV_009B", 2,                 0 },
				Package() {"PA_THERM1",   "ACPI\\VEN_QCOM&DEV_009C", 3,                 0 },
				Package() {"SYS_THERM3",  "ACPI\\VEN_QCOM&DEV_009D", 4,                 0 },
				Package() {"PMIC_THERM",  "ACPI\\VEN_QCOM&DEV_009E", 5,                 0 },
				Package() {"SKIN_THERM",  "ACPI\\VEN_QCOM&DEV_009F", 6,                 1 },
				Package() {"PMIC_TEMP2",  "ACPI\\VEN_QCOM&DEV_00A0", 7,                 1 },
				Package() {"CHG_TEMP",    "ACPI\\VEN_QCOM&DEV_00F3", 8,                 1 },
				Package() {"BATT_THERM",  "ACPI\\VEN_QCOM&DEV_00F4", 9,                 1 },
			},

			Package ()
			{
				1,
				Package ()
				{
					2,
					2780,
					2830,
					2,
					1,
				},
			},

			Package ()
			{
				1,
				Package ()
					{
						"cpuv_restriction_cold",
						1,
						0,
					},
			},

			Package ()
			{
				2,
				Package()
					{
						2,
						"PPP_RESOURCE_ID_SMPS1_C",
						1,
						0,
						0,
						0,
						0,
						0,
						0,
						0,
						0,
						0,
						0,
						0,
						0,
						0,
						"RAIL_VOLTAGE_LEVEL_NOMINAL",
						0,
						0,
					},
				Package()
					{
						7,
						"PPP_RESOURCE_ID_SMPS8_A",
						1,
						0,
						0,
						0,
						0,
						0,
						0,
						0,
						0,
						0,
						0,
						0,
						0,
						0,
						"RAIL_VOLTAGE_LEVEL_SVS_HIGH",
						0,
						0,
					},
			},

			Package ()
			{
				4,
				Package()
					{
						1,
						"PPP_RESOURCE_ID_RWAY_CX",
						14,
						0,
						"RAIL_VOLTAGE_LEVEL_OFF",
						"RAIL_VOLTAGE_LEVEL_NOMINAL",
					},
				Package()
					{
						5,
						"PPP_RESOURCE_ID_RWAY_MX",
						14,
						0,
						"RAIL_VOLTAGE_LEVEL_OFF",
						"RAIL_VOLTAGE_LEVEL_NOMINAL",
					},
				Package()
					{
						6,
						"PPP_RESOURCE_ID_RWAY_SSC_CX",
						14,
						0,
						"RAIL_VOLTAGE_LEVEL_OFF",
						"RAIL_VOLTAGE_LEVEL_NOMINAL",
					},
				Package()
					{
						8,
						"PPP_RESOURCE_ID_RWAY_SSC_MX",
						14,
						0,
						"RAIL_VOLTAGE_LEVEL_OFF",
						"RAIL_VOLTAGE_LEVEL_NOMINAL",
					},
			},

			Package ()
			{
				8,
				Package() { 0,
							0,
							0,
						},
				Package() { 1,
							3,
							0,
						},
				Package() { 2,
							1,
							0,
						},
				Package() { 3,
							2,
							0,
						},
				Package() { 5,
							3,
							1,
						},
				Package() { 6,
							3,
							2,
						},
				Package() { 7,
							1,
							1,
						},
				Package() { 8,
							3,
							3,
						},
			}
		}
	)
}

    