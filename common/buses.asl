

Device (UAR3)
{
    Name (_HID, "QCOM0034")
	Alias(\_SB.PSUB, _SUB)
    Name (_UID, 3)
    Name (_CCA, 0)
	Name (_DEP, Package()
    {
        \_SB_.PEP0
    })

    Method (_CRS)
    {
        Name (RBUF, ResourceTemplate()
        {
            Memory32Fixed(ReadWrite, 0x0C171000, 0x00000100)
            Interrupt(ResourceConsumer, Level, ActiveHigh, Exclusive) {141}
            GpioInt(Edge, ActiveLow, Exclusive, PullDown, 0, "\\_SB.GIO0") {46}
        })
        Return (RBUF)
    }
    Method (PROP)
    {
        Name (RBUF, Package()
        {
            "UartClass",            1,
            "EnableDma",            0,
            "BamBase",     0x0c144000,
            "BamPipeTx",            4,
            "BamPipeRx",            5,
            "QgicBase",    0x17a00000,
            "ClkrgmBase",  0x00100000,
            "TlmmBase",    0x03D00000,
            "GpioRfrN",            48,
            "GpioCtsN",            47,
            "GpioRxData",          46,
            "GpioTxData",          45,
        })
        Return (RBUF)
    }
}

Device (UAR5)
{
    Name (_HID, "QCOM0034")
	Alias(\_SB.PSUB, _SUB)
    Name (_UID, 5)
    Name (_CCA, 0)
	Name (_DEP, Package()
    {
        \_SB_.PEP0
    })

    Method (_CRS)
    {
        Name (RBUF, ResourceTemplate()
        {
            Memory32Fixed(ReadWrite, 0x0C1b0000, 0x00000100)
            Interrupt(ResourceConsumer, Level, ActiveHigh, Exclusive) {146}
            GpioInt(Edge, ActiveLow, Exclusive, PullDown, 0, "\\_SB.GIO0") {5}
        })
        Return (RBUF)
    }
    Method (PROP)
    {
        Name (RBUF, Package()
        {
            "UartClass",            1,
            "EnableDma",            0,
            "BamBase",     0x0c184000,
            "BamPipeTx",            2,
            "BamPipeRx",            3,
            "QgicBase",    0x17a00000,
            "ClkrgmBase",  0x00100000,
            "TlmmBase",    0x03500000,
            "GpioRxData",           5,
            "GpioTxData",           4,
        })
        Return (RBUF)
    }
}

Device (I2C5)
{
    Name (_HID, "QCOM001F")
	Alias(\_SB.PSUB, _SUB)
    Name (_UID, 5)
    Name (_DEP, Package(0x2)
    {
        \_SB_.BAM3,
        \_SB_.PEP0
    })

    Method (_CRS, 0x0, NotSerialized)
    {
        Name (RBUF, ResourceTemplate ()
        {
            Memory32Fixed (ReadWrite, 0x0c179000, 0x00000600)
            Interrupt(ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) {131}
        })
        Return (RBUF)
    }

    Method(FNOC, 0x0, NotSerialized)
    {
        Name(RBUF, Buffer()
        {
            0x05,
            0x00,
            0x00,
            0x40,
            0x14,
            0x0c,
            0x0f,
            0x0e,
            0x00,
            0x04,
            0x00,
            0xF8,
            0x24,
            0x01
        })
        Return (RBUF)
    }
}

Device (I2C6)
{
    Name (_HID, "QCOM001F")
	Alias(\_SB.PSUB, _SUB)
    Name (_UID, 6)
    Name (_DEP, Package(0x2)
    {
        \_SB_.BAM3,
        \_SB_.PEP0
    })

    Method (_CRS, 0x0, NotSerialized)
    {
        Name (RBUF, ResourceTemplate ()
        {
            Memory32Fixed (ReadWrite, 0x0c17a000, 0x00000600)
            Interrupt(ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) {132}
        })
        Return (RBUF)
    }

    Method(FNOC, 0x0, NotSerialized)
    {
        Name(RBUF, Buffer()
        {
            0x06,
            0x00,
            0x00,
            0x40,
            0x14,
            0x0c,
            0x11,
            0x10,
            0x00,
            0x04,
            0x00,
            0xF8,
            0x24,
            0x01
        })
        Return (RBUF)
    }
}

Device (I2C7)
{
    Name (_HID, "QCOM001F")
	Alias(\_SB.PSUB, _SUB)
    Name (_UID, 7)
    Name (_DEP, Package(0x2)
    {
        \_SB_.BAM4,
        \_SB_.PEP0
    })

    Method (_CRS, 0x0, NotSerialized)
    {
        Name (RBUF, ResourceTemplate ()
        {
            Memory32Fixed (ReadWrite, 0x0c1b5000, 0x00000600)
            Interrupt(ResourceConsumer, Level, ActiveHigh, Exclusive, , , ) {133}
        })
        Return (RBUF)
    }

    Method(FNOC, 0x0, NotSerialized)
    {
        Name(RBUF, Buffer()
        {
            0x07,
            0x00,
            0x00,
            0x40,
            0x18,
            0x0c,
            0x07,
            0x06,
            0x00,
            0x04,
            0x00,
            0xF8,
            0x24,
            0x01
        })
        Return (RBUF)
    }
}

Scope(\_SB_.PEP0)
{
    Method(BSMD)
    {
        Return(BSRC)
    }

    Name(BSRC, Package()
    {
        Package()
        {
            "DEVICE", "\\_SB.UAR3",

            Package()
            {
                "COMPONENT", 0,

                Package()
                {
                    "FSTATE", 0,
                    Package(){"CLOCK",  Package(){"gcc_blsp1_ahb_clk",        1}},
                    Package(){"CLOCK",  Package(){"gcc_blsp1_uart3_apps_clk", 1}},
                    Package(){"BUSARB", Package(){3, "ICBID_MASTER_BLSP_1", "ICBID_SLAVE_EBI1", 0, 500000}},
                },

                Package()
                {
                    "FSTATE", 1,
                    Package(){"CLOCK",  Package(){"gcc_blsp1_ahb_clk",        2}},
                    Package(){"CLOCK",  Package(){"gcc_blsp1_uart3_apps_clk", 2}},
                    Package(){"BUSARB", Package(){3, "ICBID_MASTER_BLSP_1", "ICBID_SLAVE_EBI1", 0, 0}},
                },

                Package()
                {
                    "PSTATE", 0,
                    Package(){"TLMMGPIO", Package(){ 48, 0, 2, 0, 0, 0 }},
                    Package(){"TLMMGPIO", Package(){ 47, 0, 2, 0, 1, 0 }},
                    Package(){"TLMMGPIO", Package(){ 46, 0, 2, 0, 1, 0 }},
                    Package(){"TLMMGPIO", Package(){ 45, 0, 2, 0, 0, 0 }},
                },

                Package()
                {
                    "PSTATE", 1,
                    Package(){"TLMMGPIO", Package(){ 48, 0, 2, 0, 0, 0 }},
                    Package(){"TLMMGPIO", Package(){ 47, 0, 2, 0, 1, 0 }},
                    Package(){"TLMMGPIO", Package(){ 46, 0, 2, 0, 1, 0 }},
                    Package(){"TLMMGPIO", Package(){ 45, 0, 2, 0, 0, 0 }},
                },

                Package(){"PSTATE",  2, Package(){"CLOCK", Package(){"gcc_blsp1_uart3_apps_clk", 3,  7372800, 4}}},
                Package(){"PSTATE",  3, Package(){"CLOCK", Package(){"gcc_blsp1_uart3_apps_clk", 3, 14745600, 4}}},
                Package(){"PSTATE",  4, Package(){"CLOCK", Package(){"gcc_blsp1_uart3_apps_clk", 3, 16000000, 4}}},
                Package(){"PSTATE",  5, Package(){"CLOCK", Package(){"gcc_blsp1_uart3_apps_clk", 3, 24000000, 4}}},
                Package(){"PSTATE",  6, Package(){"CLOCK", Package(){"gcc_blsp1_uart3_apps_clk", 3, 32000000, 4}}},
                Package(){"PSTATE",  7, Package(){"CLOCK", Package(){"gcc_blsp1_uart3_apps_clk", 3, 40000000, 4}}},
                Package(){"PSTATE",  8, Package(){"CLOCK", Package(){"gcc_blsp1_uart3_apps_clk", 3, 48000000, 4}}},
                Package(){"PSTATE",  9, Package(){"CLOCK", Package(){"gcc_blsp1_uart3_apps_clk", 3, 51200000, 4}}},
                Package(){"PSTATE", 10, Package(){"CLOCK", Package(){"gcc_blsp1_uart3_apps_clk", 3, 56000000, 4}}},
                Package(){"PSTATE", 11, Package(){"CLOCK", Package(){"gcc_blsp1_uart3_apps_clk", 3, 58982400, 4}}},
                Package(){"PSTATE", 12, Package(){"CLOCK", Package(){"gcc_blsp1_uart3_apps_clk", 3, 64000000, 4}}},
            },

            Package()
            {
                "COMPONENT", 1,
                Package(){"FSTATE", 0},
                Package(){"FSTATE", 1},
            },
        },

        Package()
        {
            "DEVICE", "\\_SB.UAR5",

            Package()
            {
                "COMPONENT", 0,

                Package()
                {
                    "FSTATE", 0,
                    Package(){"CLOCK",  Package(){"gcc_blsp2_ahb_clk",        1}},
                    Package(){"CLOCK",  Package(){"gcc_blsp2_uart2_apps_clk", 1}},
                    Package(){"BUSARB", Package(){3, "ICBID_MASTER_BLSP_2", "ICBID_SLAVE_EBI1", 0, 500000}},
                },

                Package()
                {
                    "FSTATE", 1,
                    Package(){"CLOCK",  Package(){"gcc_blsp2_ahb_clk",        2}},
                    Package(){"CLOCK",  Package(){"gcc_blsp2_uart2_apps_clk", 2}},
                    Package(){"BUSARB", Package(){3, "ICBID_MASTER_BLSP_2", "ICBID_SLAVE_EBI1", 0, 0}},
                },

                Package()
                {
                    "PSTATE", 0,
                    Package(){"TLMMGPIO", Package(){ 5, 0, 2, 0, 1, 0 }},
                    Package(){"TLMMGPIO", Package(){ 4, 0, 2, 0, 0, 0 }},
                },

                Package()
                {
                    "PSTATE", 1,
                    Package(){"TLMMGPIO", Package(){ 5, 0, 2, 0, 1, 0 }},
                    Package(){"TLMMGPIO", Package(){ 4, 0, 2, 0, 0, 0 }},
                },

                Package(){"PSTATE",  2, Package(){"CLOCK", Package(){"gcc_blsp2_uart2_apps_clk", 3,  7372800, 4}}},
                Package(){"PSTATE",  3, Package(){"CLOCK", Package(){"gcc_blsp2_uart2_apps_clk", 3, 14745600, 4}}},
                Package(){"PSTATE",  4, Package(){"CLOCK", Package(){"gcc_blsp2_uart2_apps_clk", 3, 16000000, 4}}},
                Package(){"PSTATE",  5, Package(){"CLOCK", Package(){"gcc_blsp2_uart2_apps_clk", 3, 24000000, 4}}},
                Package(){"PSTATE",  6, Package(){"CLOCK", Package(){"gcc_blsp2_uart2_apps_clk", 3, 32000000, 4}}},
                Package(){"PSTATE",  7, Package(){"CLOCK", Package(){"gcc_blsp2_uart2_apps_clk", 3, 40000000, 4}}},
                Package(){"PSTATE",  8, Package(){"CLOCK", Package(){"gcc_blsp2_uart2_apps_clk", 3, 48000000, 4}}},
                Package(){"PSTATE",  9, Package(){"CLOCK", Package(){"gcc_blsp2_uart2_apps_clk", 3, 51200000, 4}}},
                Package(){"PSTATE", 10, Package(){"CLOCK", Package(){"gcc_blsp2_uart2_apps_clk", 3, 56000000, 4}}},
                Package(){"PSTATE", 11, Package(){"CLOCK", Package(){"gcc_blsp2_uart2_apps_clk", 3, 58982400, 4}}},
                Package(){"PSTATE", 12, Package(){"CLOCK", Package(){"gcc_blsp2_uart2_apps_clk", 3, 64000000, 4}}},
            },

            Package()
            {
                "COMPONENT", 1,
                Package(){"FSTATE", 0},
                Package(){"FSTATE", 1},
            },
        },

        Package()
        {
            "DEVICE",
            "\\_SB.I2C5",
            Package()
            {
                "COMPONENT",
                0x0,
                Package()
                {
                    "FSTATE",
                    0x0,
                },
            },
            Package()
            {
                "DSTATE",
                0x0,
                package() {"CLOCK", package() {"gcc_blsp1_ahb_clk", 1}},
                package() {"CLOCK", package() {"gcc_blsp1_qup5_i2c_apps_clk", 8, 19200000, 4}},
                package() {"BUSARB", package() {3, "ICBID_MASTER_BLSP_1", "ICBID_SLAVE_EBI1", 153600000, 0 }},

                package() {"TLMMGPIO", package() {87, 1, 3, 1, 3, 0}},
                package() {"TLMMGPIO", package() {88, 1, 3, 1, 3, 0}},
            },
            Package()
            {
                "DSTATE",
                0x1,
            },
            Package()
            {
                "DSTATE",
                0x2,
            },
            Package()
            {
                "DSTATE",
                0x3,
                package() {"CLOCK", package() {"gcc_blsp1_ahb_clk", 2}},
                package() {"CLOCK", package() {"gcc_blsp1_qup5_i2c_apps_clk", 2}},
                package() {"BUSARB", package() {3, "ICBID_MASTER_BLSP_1", "ICBID_SLAVE_EBI1", 0, 0 }},

                package() { "TLMMGPIO", package() {88, 0, 0, 0, 3, 0}},
                package() { "TLMMGPIO", package() {87, 0, 0, 0, 3, 0}},
            },
        },

        Package()
        {
            "DEVICE",
            "\\_SB.I2C6",
            Package()
            {
                "COMPONENT",
                0x0,
                Package()
                {
                    "FSTATE",
                    0x0,
                },
            },
            Package()
            {
                "DSTATE",
                0x0,
                package() {"CLOCK", package() {"gcc_blsp1_ahb_clk", 1}},
                package() {"CLOCK", package() {"gcc_blsp1_qup6_i2c_apps_clk", 8, 19200000, 4}},
                package() {"BUSARB", package() {3, "ICBID_MASTER_BLSP_1", "ICBID_SLAVE_EBI1", 153600000, 0 }},

                package() {"TLMMGPIO", package() {43, 1, 3, 1, 3, 0}},
                package() {"TLMMGPIO", package() {44, 1, 3, 1, 3, 0}},
            },
            Package()
            {
                "DSTATE",
                0x1,
            },
            Package()
            {
                "DSTATE",
                0x2,
            },
            Package()
            {
                "DSTATE",
                0x3,
                package() {"CLOCK", package() {"gcc_blsp1_ahb_clk", 2}},
                package() {"CLOCK", package() {"gcc_blsp1_qup6_i2c_apps_clk", 2}},
                package() {"BUSARB", package() {3, "ICBID_MASTER_BLSP_1", "ICBID_SLAVE_EBI1", 0, 0 }},

                package() { "TLMMGPIO", package() {44, 0, 0, 0, 3, 0}},
                package() { "TLMMGPIO", package() {43, 0, 0, 0, 3, 0}},
            },
        },

        Package()
        {
            "DEVICE",
            "\\_SB.I2C7",
            Package()
            {
                "COMPONENT",
                0x0,
                Package()
                {
                    "FSTATE",
                    0x0,
                },
            },
            Package()
            {
                "DSTATE",
                0x0,
                package() {"CLOCK", package() {"gcc_blsp2_ahb_clk", 1}},
                package() {"CLOCK", package() {"gcc_blsp2_qup1_i2c_apps_clk", 8, 19200000, 4}},
                package() {"BUSARB", package() {3, "ICBID_MASTER_BLSP_2", "ICBID_SLAVE_EBI1", 153600000, 0 }},

                package() {"TLMMGPIO", package() {55, 1, 3, 1, 3, 0}},
                package() {"TLMMGPIO", package() {56, 1, 3, 1, 3, 0}},
            },
            Package()
            {
                "DSTATE",
                0x1,
            },
            Package()
            {
                "DSTATE",
                0x2,
            },
            Package()
            {
                "DSTATE",
                0x3,
                package() {"CLOCK", package() {"gcc_blsp2_ahb_clk", 2}},
                package() {"CLOCK", package() {"gcc_blsp2_qup1_i2c_apps_clk", 2}},
                package() {"BUSARB", package() {3, "ICBID_MASTER_BLSP_2", "ICBID_SLAVE_EBI1", 0, 0 }},

                package() { "TLMMGPIO", package() {56, 0, 0, 0, 3, 0}},
                package() { "TLMMGPIO", package() {55, 0, 0, 0, 3, 0}},
            },
        },

    })
}

