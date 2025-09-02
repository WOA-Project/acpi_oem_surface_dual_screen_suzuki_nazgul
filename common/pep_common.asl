

Device (PEP0)
{
    Name (_HID, "QCOM0035")
    Name (_CID, "PNP0D80")
            Name (_DEP, Package()
            {
                \_SB_.PMIC
            })
    Method(_CRS)
    {

            Return
            (
                ResourceTemplate ()
                {

                    Interrupt(ResourceConsumer, Level, ActiveHigh, ExclusiveAndWake, , , ) {490}

                    Interrupt(ResourceConsumer, Level, ActiveHigh, ExclusiveAndWake, , , ) {477}

                    Interrupt(ResourceConsumer, Level, ActiveHigh, ExclusiveAndWake, , , ) {216}

                    Interrupt(ResourceConsumer, Level, ActiveHigh, ExclusiveAndWake, , , ) {462}

                    Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {200}

                    Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {201}

                    Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {203}

                    Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {69}

                    Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {70}

                    Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {317}

                    Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {215}
                }
            )
        }

    Field(\_SB.ABD.ROP1, BufferAcc, NoLock, Preserve)
    {
                Connection(I2CSerialBus( 0x0001,,0x0,, "\\_SB.ABD",,,,)),
        AccessAs(BufferAcc, AttribRawBytes(21)),
        FLD0, 168
    }

    Method(GEPT)
    {
        Name(BUFF, Buffer(4){})
        CreateByteField(BUFF, 0x00, STAT)
        CreateWordField(BUFF, 0x02, DATA)
        Store(0x1, DATA)
        Return(DATA)
    }

	Name(ROST, 0x0)

    Method(NPUR, 0x1, NotSerialized)
    {
        Store(Arg0, Index(\_SB_.AGR0._PUR, 1))
        Notify(\_SB_.AGR0, 0x80)
    }

    Method(INTR, 0x0, NotSerialized) {
      Name(RBUF, Package()
          {

          0x00000002,

          0x00000001,

          0x00000003,

          0x00000001,

          0x00000006,

          0x17911008,

          0x00000001,

          0x00000000,

          0x86000000,

          0x00200000,

          0x00000000,

          0x00000000,

          0x00778000,

          0x00007000,

          0x00000000,

          0x00000000,

          0x01fd4000,

          0x00000008,

          0x00000000,

          0x00000000,

          0x17911008,

          0x00000000,

          0x00000000,

          0x00000000,
          })
      Return (RBUF)
    }

    Method(CRTC)
    {
        return (CTRX)
    }

    Name(CTRX,
        Package()
        {

	    "NSTC",
	    "HLCB",
            "MMVD",
            "DSGP",
            "CCGP",
            "MTPS",
            "CPGP",
            "DMPP",
            "GBDL",
            "SRDL",
        }
    )

    Method(CTPM){
        Name( CTPN, package(){
			"CORE_TOPOLOGY",
            4,
            4
        })

        return(CTPN)
    }

    Name(CCFG,
        Package ()
        {

            Package ()
            {
                "\\_SB.SYSM.APC0.CL0.CPU0",
                0x10,
            },
            Package ()
            {
                "\\_SB.SYSM.APC0.CL0.CPU1",
                0x11,
            },
            Package ()
            {
                "\\_SB.SYSM.APC0.CL0.CPU2",
                0x12,
            },
            Package ()
            {
                "\\_SB.SYSM.APC0.CL0.CPU3",
                0x13,
            },
			Package ()
            {
                "\\_SB.SYSM.APC0.CL1.CPU4",
                0x14,
            },
			Package ()
            {
                "\\_SB.SYSM.APC0.CL1.CPU5",
                0x15,
            },
			Package ()
            {
                "\\_SB.SYSM.APC0.CL1.CPU6",
                0x16,
            },
			Package ()
            {
                "\\_SB.SYSM.APC0.CL1.CPU7",
                0x17,
            },
        })

    Method(PGCC)
    {
        Return(CCFG)
    }

    Name(DCVS,0x0)

    Method(PGDS)
    {
        Return(DCVS)
    }

    Name (PPPP,
    Package()
    {

		Package () { "PPP_RESOURCE_ID_SMPS1_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_SMPS2_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_SMPS3_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_SMPS4_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_SMPS5_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_SMPS6_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_SMPS7_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_SMPS8_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_SMPS9_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_SMPS10_A",                "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF", "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_SMPS11_A",                "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF",	"PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_SMPS12_A",                "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF",	"PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_SMPS13_A",                "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF",	"PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},

		Package () { "PPP_RESOURCE_ID_SMPS1_C",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF",	"PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_SMPS2_C",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_SMPS3_C",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_SMPS4_C",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},

		Package () { "PPP_RESOURCE_ID_LDO1_A",                  "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO2_A",                  "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO3_A",                  "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO4_A",                  "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO5_A",                  "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO6_A",                  "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO7_A",                  "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO8_A",                  "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO9_A",                  "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO10_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO11_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO12_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO13_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO14_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO15_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO16_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO17_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO18_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO19_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO20_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO21_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO22_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO23_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO24_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO25_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO26_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO27_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LDO28_A",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},

		Package () { "PPP_RESOURCE_ID_LVS1_A",                  "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_LVS2_A",                  "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},

		Package () { "PPP_RESOURCE_ID_CXO_BUFFERS_BBCLK1_A",    "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_CXO_BUFFERS_BBCLK2_A",    "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_CXO_BUFFERS_BBCLK3_A",    "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_CXO_BUFFERS_RFCLK1_A",    "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_CXO_BUFFERS_RFCLK2_A",    "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_CXO_BUFFERS_RFCLK3_A",    "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_CXO_BUFFERS_DIFFCLK1_A",  "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_CXO_BUFFERS_LNBBCLK1_A",  "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_CXO_BUFFERS_CLK_DIST_A",  "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_CXO_BUFFERS_SLEEPCLK1_A", "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_CXO_BUFFERS_DIVCLK1_A",   "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_CXO_BUFFERS_DIVCLK2_A",   "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_CXO_BUFFERS_DIVCLK3_A",   "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},

		Package () { "PPP_RESOURCE_ID_CXO_BUFFERS_CLK_DIST_B",  "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",	    "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},

		Package () { "PPP_RESOURCE_ID_CXO_BUFFERS_CLK_DIST_C",  "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",	    "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},

		Package () { "PPP_RESOURCE_ID_CXO_CLOCK_A",             "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",	    "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},

		Package () { "PPP_RESOURCE_ID_RWAY_CX",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_RWAY_MX",                 "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_RWAY_SSC_CX",             "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_RWAY_SSC_MX",             "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},

		Package () { "PPP_RESOURCE_ID_BUCK_BOOST1_B",           "PM_RESOURCE_SERVICE_INTERFACE_TYPE_RPM",       "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},

		Package () { "PPP_RESOURCE_ID_PMIC_GPIO_DV1",           "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF",	"PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_PMIC_GPIO_DV2",           "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF",	"PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_PMIC_GPIO_DV3",           "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF",	"PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},

		Package () { "PPP_RESOURCE_ID_PMIC_MPP_DV1",            "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF",	"PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_PMIC_MPP_DV2",            "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF",	"PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_PMIC_MPP_DV3",            "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF",	"PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},

		Package () { "PPP_RESOURCE_ID_TLMM_GPIO_DV1",           "PM_RESOURCE_SERVICE_INTERFACE_TYPE_TLMM_KMDF",	"PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_TLMM_GPIO_DV2",           "PM_RESOURCE_SERVICE_INTERFACE_TYPE_TLMM_KMDF",	"PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_TLMM_GPIO_DV3",           "PM_RESOURCE_SERVICE_INTERFACE_TYPE_TLMM_KMDF",	"PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},

		Package () { "PPP_RESOURCE_ID_DIV_CLK_1_A",             "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF",	"PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_DIV_CLK_2_A",             "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF",	"PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
		Package () { "PPP_RESOURCE_ID_DIV_CLK_3_A",             "PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF",	"PM_RESOURCE_SERVICE_INTERFACE_TYPE_PMIC_KMDF"},
    })

    Method(PPPM)
    {
        Return (PPPP)
    }

    Name (PRRP,
    Package()
    {

        "PPP_RESOURCE_RANGE_INFO_SMPS_A",           "PPP_RESOURCE_ID_SMPS1_A",              "PPP_RESOURCE_ID_SMPS13_A",
        "PPP_RESOURCE_RANGE_INFO_SMPS_C",           "PPP_RESOURCE_ID_SMPS1_C",              "PPP_RESOURCE_ID_SMPS4_C",
        "PPP_RESOURCE_RANGE_INFO_LDO_A",            "PPP_RESOURCE_ID_LDO1_A",               "PPP_RESOURCE_ID_LDO28_A",
        "PPP_RESOURCE_RANGE_INFO_LVS_A",            "PPP_RESOURCE_ID_LVS1_A",               "PPP_RESOURCE_ID_LVS2_A",
        "PPP_RESOURCE_RANGE_INFO_CXO_BUFFERS_A",    "PPP_RESOURCE_ID_CXO_BUFFERS_BBCLK1_A", "PPP_RESOURCE_ID_CXO_BUFFERS_DIVCLK3_A",
        "PPP_RESOURCE_RANGE_INFO_CXO_CLOCK_A",      "PPP_RESOURCE_ID_CXO_CLOCK_A",          "PPP_RESOURCE_ID_CXO_CLOCK_A",
		"PPP_RESOURCE_RANGE_INFO_RWAY",             "PPP_RESOURCE_ID_RWAY_CX",              "PPP_RESOURCE_ID_RWAY_SSC_MX",
        "PPP_RESOURCE_RANGE_INFO_PMIC_GPIO_DV",     "PPP_RESOURCE_ID_PMIC_GPIO_DV1",        "PPP_RESOURCE_ID_PMIC_GPIO_DV3",
        "PPP_RESOURCE_RANGE_INFO_PMIC_MPP_DV",      "PPP_RESOURCE_ID_PMIC_MPP_DV1",         "PPP_RESOURCE_ID_PMIC_MPP_DV3",
        "PPP_RESOURCE_RANGE_INFO_TLMM_GPIO_DV",     "PPP_RESOURCE_ID_TLMM_GPIO_DV1",        "PPP_RESOURCE_ID_TLMM_GPIO_DV3",
        "PPP_RESOURCE_RANGE_INFO_DIV_CLK_A",        "PPP_RESOURCE_ID_DIV_CLK_1_A",          "PPP_RESOURCE_ID_DIV_CLK_3_A",
        "PPP_RESOURCE_RANGE_INFO_BUCK_BOOST_B",     "PPP_RESOURCE_ID_BUCK_BOOST1_B",        "PPP_RESOURCE_ID_BUCK_BOOST1_B",
    })

    Method(PPRR)
    {
        Return (PRRP)
    }

    Method(PGSD)
    {
        Return(SDFR)
    }

    Name(FPDP,0x0)

    Method(FPMD)
    {
        Return(FPDP)
    }

    Name(PPPC,0x0)

    Method(PGPC)
    {
        Return(PPPC)
    }

}

Include("vpp_voltage_settings.asl")
Include("vpp_vc_adjustment.asl")
Include("vpp_osm_settings.asl")
Include("vpp_kv.asl")
Include("vpp_global_target_quotient.asl")
Include("vpp_fuse_adjustment.asl")
Include("vpp_cpr_vc_band.asl")
Include("vpp_cpr_temp_point.asl")
Include("vpp_cpr_temp_adjustment.asl")

Include("pep_libMPM.asl")
Include("pep_libSPM.asl")
Include("pep_vddresources.asl")
Include("pep_lmh.asl")
Include("pep_dvreg.asl")
Include("pep_dbgSettings.asl")
Include("pep_defaults.asl")
Include("pep_idle.asl")
Include("pep_cprh.asl")
Include("pep_cpr4.asl")
Include("pep_dcvscfg.asl")

Include("pep_tsens.asl")

Include("audio_resources.asl")
Include("graphics_resources.asl")
Include("HoneyBadgerSmmu_resources.asl")
Include("msft_resources.asl")
Include("oem_resources.asl")
Include("subsys_resources.asl")
Include("pep_resources.asl")
Include("corebsp_resources.asl")
Include("ipa_resources.asl")
Include("crypto_resources.asl")
Include("wcnss_resources.asl")
Include("cust_wcnss_resources.asl")

Include("pep_stnd.asl")