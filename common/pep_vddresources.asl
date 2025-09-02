

Scope(\_SB.PEP0)
{

    Method(LVDD){
		return(NVDD)
	}
	Name( NVDD, package(){

			package(){
                "PEP_VDD_CX",
                package(){
					"PPP_RESOURCE_ID_RWAY_CX",
					11,
					"RAIL_VOLTAGE_LEVEL_NOMINAL",
					"RAIL_VOLTAGE_LEVEL_OFF",
                }
            },
			package(){
                "PEP_VDD_MX",
                package(){
					"PPP_RESOURCE_ID_RWAY_MX",
					11,
					"RAIL_VOLTAGE_LEVEL_TURBO",
					"RAIL_VOLTAGE_LEVEL_OFF",
                }
            },
	})
}
