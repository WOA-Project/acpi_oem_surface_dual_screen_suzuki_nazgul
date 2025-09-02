

Device (QDSS)
{
    Name (_DEP, Package () { \_SB_.PEP0 })

    Name (_HID, "QCOM008A")
	Alias(\_SB.PSUB, _SUB)
    Name (_UID, 0)

    Method (_CRS, 0x0, NotSerialized)
    {
        Return
        (
            ResourceTemplate ()
            {

                Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {302}

                Memory32Fixed (ReadWrite, 0x06000000, 0x00060000)

                Memory32Fixed (ReadWrite, 0x16000000, 0x1000000)

                Memory32Fixed (ReadWrite, 0x07800000, 0x00800000)
                Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {75}
                Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {76}
            }
        )
    }

    Method (QBAL)
    {
        Return (0x1800000)
    }
    Method (XULC)
    {
        Return (0x2)
    }

    Method (XUPC)
    {
        Return (0x8)
    }

    Method (X3LN)
    {
        Return (0x0)
    }
    METHOD (CPID)
    {
        Return (\_SB_.SOID)
    }

    Method (CHPD)
    {
        Return (0x00000000)
    }

    Method (PWRV)
    {
        Return (0x1)
    }

    Method (ETMV)
    {
        Return (0x4)
    }

    Method (OFFS)
    {
        Return
        (
            Package ()
            {

                Package () { "CSR",         0x00001000, 0x00001000, 0x0,        0x06000000},
                Package () { "STM",         0x00002000, 0x00001000, 0x0,        0x06000000},
                Package () { "QATB_FUNNEL", 0x00005000, 0x00001000, 0x3,        0x06000000},
                Package () { "TGU",         0x0000E000, 0x00001000, 0x0,        0x06000000},
                Package () { "CTI0",        0x00010000, 0x00001000, 0x1,        0x06000000},
                Package () { "CTI1",        0x00011000, 0x00001000, 0x1,        0x06000000},
                Package () { "CTI2",        0x00012000, 0x00001000, 0x1,        0x06000000},
                Package () { "CTI3",        0x00013000, 0x00001000, 0x1,        0x06000000},
                Package () { "CTI4",        0x00014000, 0x00001000, 0x1,        0x06000000},
                Package () { "CTI5",        0x00015000, 0x00001000, 0x1,        0x06000000},
                Package () { "CTI6",        0x00016000, 0x00001000, 0x1,        0x06000000},
                Package () { "CTI7",        0x00017000, 0x00001000, 0x1,        0x06000000},
                Package () { "CTI8",        0x00018000, 0x00001000, 0x1,        0x06000000},
                Package () { "CTI9",        0x00019000, 0x00001000, 0x1,        0x06000000},
                Package () { "CTI10",       0x0001A000, 0x00001000, 0x1,        0x06000000},
                Package () { "CTI11",       0x0001B000, 0x00001000, 0x1,        0x06000000},
                Package () { "CTI12",       0x0001C000, 0x00001000, 0x1,        0x06000000},
                Package () { "CTI13",       0x0001D000, 0x00001000, 0x1,        0x06000000},
                Package () { "CTI14",       0x0001E000, 0x00001000, 0x1,        0x06000000},
                Package () { "CTI15",       0x0001F000, 0x00001000, 0x1,        0x06000000},
                Package () { "TPIU",        0x00040000, 0x00001000, 0x0,        0x06000000},
                Package () { "IN_FUN0",     0x00041000, 0x00001000, 0x3,        0x06000000},
                Package () { "IN_FUN1",     0x00042000, 0x00001000, 0x3,        0x06000000},
                Package () { "MERG_FUN",    0x00045000, 0x00001000, 0x3,        0x06000000},
                Package () { "REPLICATOR",  0x00046000, 0x00001000, 0x0,        0x06000000},
                Package () { "ETFETB",      0x00047000, 0x00001000, 0x0,        0x06000000},
                Package () { "ETR",         0x00048000, 0x00001000, 0x0,        0x06000000},
                Package () { "VMIDMT_ETR",  0x00049000, 0x00001000, 0x0,        0x06000000},

                Package () { "CPU_FUN0",    0x00360000, 0x00010000, 0x3,        0x07800000},
                Package () { "CPU_FUN1",    0x00370000, 0x00010000, 0x3,        0x07800000},
                Package () { "CTI_0",       0x00380000, 0x00010000, 0x1,        0x07800000},

                Package () { "ETM_0",  	    0x00040000, 0x00001000, 0x2,      	0x07800000},
                Package () { "ETM_1",       0x00140000, 0x00001000, 0x2,      	0x07800000},
                Package () { "ETM_2",  	    0x00240000, 0x00001000, 0x2,      	0x07800000},
                Package () { "ETM_3",  	    0x00340000, 0x00001000, 0x2,      	0x07800000},
                Package () { "ETM_4",  	    0x00440000, 0x00001000, 0x2,      	0x07800000},
                Package () { "ETM_5",  	    0x00540000, 0x00001000, 0x2,      	0x07800000},
                Package () { "ETM_6",       0x00640000, 0x00001000, 0x2,      	0x07800000},
                Package () { "ETM_7",       0x00740000, 0x00001000, 0x2,      	0x07800000},
            }
        )
    }

    Method (S2FP)
    {
        Return
        (
            Package ()
            {
                Package ()
                {
                    "STM",
                    Package () { "MERG_FUN",    0 },
                    Package () { "IN_FUN0",     7 },
                },
                Package ()
                {
                    "ETM",
                    Package () { "MERG_FUN",    1 },
                    Package () { "IN_FUN1",     6 },
                    Package () { "CPU_FUN1",    0 },
                    Package () { "CPU_FUN0",    0 },
                    Package () { "CPU_FUN0",    1 },
                    Package () { "CPU_FUN0",    2 },
                    Package () { "CPU_FUN0",    3 },
                    Package () { "CPU_FUN0",    4 },
                    Package () { "CPU_FUN0",    5 },
                    Package () { "CPU_FUN0",    6 },
                    Package () { "CPU_FUN0",    7 },
                    Package () { "CPU_FUN1",    1 },
                    Package () { "CPU_FUN1",    2 },
                    Package () { "CPU_FUN1",    3 },
                    Package () { "CPU_FUN1",    4 },
                },
                Package ()
                {
                    "BUS",
                    Package () { "MERG_FUN",    0 },
                    Package () { "IN_FUN0",     0 },
                    Package () { "IN_FUN0",     1 },
                    Package () { "IN_FUN0",     2 },
                    Package () { "IN_FUN0",     3 },

                    Package () { "IN_FUN0",     4 },

                    Package () { "IN_FUN0",     5 },

                    Package () { "MERG_FUN",    1 },
                    Package () { "IN_FUN1",     0 },
                    Package () { "IN_FUN1",     1 },
                    Package () { "IN_FUN1",     2 },
                    Package () { "IN_FUN1",     3 },
                    Package () { "IN_FUN1",     4 },
                    Package () { "IN_FUN1",     5 },

                    Package () { "IN_FUN0",     6 },
                    Package () { "QATB_FUNNEL", 0 },
                    Package () { "QATB_FUNNEL", 1 },
                    Package () { "QATB_FUNNEL", 2 },
                    Package () { "QATB_FUNNEL", 3 },
                },
                Package ()
                {
                    "GFX",
                    Package () { "MERG_FUN",    1 },
                    Package () { "IN_FUN1",     7 },
                },
                Package ()
                {
                    "QDSS",
                    Package () { "MERG_FUN",    0 },
                    Package () { "IN_FUN0",     6 },
                    Package () { "QATB_FUNNEL", 0 },
                    Package () { "QATB_FUNNEL", 1 },
                    Package () { "QATB_FUNNEL", 2 },
                    Package () { "QATB_FUNNEL", 3 },
                },
                Package ()
                {
                    "APSS",
                    Package () { "MERG_FUN",    1 },
                    Package () { "IN_FUN1",     6 },
                    Package () { "CPU_FUN1",    0 },
                    Package () { "CPU_FUN0",    0 },
                    Package () { "CPU_FUN0",    1 },
                    Package () { "CPU_FUN0",    2 },
                    Package () { "CPU_FUN0",    3 },
                    Package () { "CPU_FUN0",    4 },
                    Package () { "CPU_FUN0",    5 },
                    Package () { "CPU_FUN0",    6 },
                    Package () { "CPU_FUN0",    7 },
                    Package () { "CPU_FUN1",    1 },
                    Package () { "CPU_FUN1",    2 },
                    Package () { "CPU_FUN1",    3 },
                    Package () { "CPU_FUN1",    4 },
                },
                Package ()
                {
                    "MSS",
                    Package () { "MERG_FUN",    1 },
                    Package () { "IN_FUN1",     5 },
                },
                Package ()
                {
                    "NAV",
                    Package () { "MERG_FUN",    1 },
                    Package () { "IN_FUN1",     2 },
                },
                Package ()
                {
                    "OLC",
                    Package () { "MERG_FUN",    1 },
                    Package () { "IN_FUN1",     6 },
					Package () { "CPU_FUN1",    1 },
                },
				Package ()
                {
                    "SP",
                    Package () { "MERG_FUN",    0 },
                    Package () { "IN_FUN0",     3 },
                },
            }
        )
    }

    Method (HWEV)
    {
        Return
        (
            Package ()
            {

                Package () { 0x07224980,  0x80,  0x0,   0},
                Package () { 0x07BC0980,  0x80,  0x0,   0},
                Package () { 0x07111780,  0x80,  0x0,   0},
                Package () { 0x06001020,  0x10,  0x0,   1},
                Package () { 0x00158000,  0x80,  0x0,   0},
                Package () { 0x0C828018,  0x80,  0x0,   0},
                Package () { 0x01FCB760,  0x80,  0x0,   0},
                Package () { 0x01FCBF60,  0x80,  0x0,   0},
                Package () { 0x007AB360,  0x80,  0x0,   0},
            }
        )
    }
}

Include("qdss_qpmda.asl")
