

        Device (CAMP)
        {
            Name (_DEP, Package(0x2)
            {
                \_SB_.PEP0,
                \_SB_.PMIC
            })

            Name (_HID, "QCOM006C")
            Alias(\_SB.PSUB, _SUB)
            Name (_UID, 27)

            Method (_CRS, 0x0, NotSerialized)
            {
                Name (RBUF, ResourceTemplate ()
                {

                    Memory32Fixed (ReadWrite, 0x0CA0C000, 0x0003fff)

                    Memory32Fixed (ReadWrite, 0x0CA00000, 0x00000047)

                    Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {327}

                    GpioIo(Exclusive,PullNone,0,0, ,"\\_SB.GIO0", ,){30}
                    GpioIo(Exclusive,PullNone,0,0, ,"\\_SB.GIO0", ,){29}
                    GpioIo(Exclusive,PullNone,0,0, ,"\\_SB.GIO0", ,){9}
                    GpioIo(Exclusive,PullNone,0,0, ,"\\_SB.GIO0", ,){8}
                    GpioIo(Exclusive,PullNone,0,0, ,"\\_SB.GIO0", ,){28}
                    GpioIo(Exclusive,PullNone,0,0, ,"\\_SB.GIO0", ,){27}
                })
                Return (RBUF)

            }

            Method (INFO)
            {

                Return(0x0010002)

            }
            Method (PERF)
            {
                 Name (EBUF, Package()
                 {

                    Package()
                    {
                        "COMPONENT",
                        0,
                        Package()
                        {
                            "PSTATE_SET",
                            0,
                            0,
                            "CAMP_CLK",
                            Package()
                            {
                                    "PSTATE",
                                    0,

                                    19200000,
                                    37200000,
                            },
                        },

                    },
               })
                 Return (EBUF)
            }
        }

        Device (MPCS)
        {
            Name (_DEP, Package(0x3)
            {
                \_SB_.PEP0,
                \_SB_.PMIC,
                \_SB_.CAMP
            })

            Name (_HID, "QCOM00ED")
            Alias(\_SB.PSUB, _SUB)
            Name (_UID, 24)

            Method (_CRS, 0x0, NotSerialized)
            {
                Name (RBUF, ResourceTemplate ()
                {
                    Memory32Fixed (ReadWrite, 0x0CA30000, 0x000003FF)
                    Memory32Fixed (ReadWrite, 0x0CA30400, 0x000003FF)
                    Memory32Fixed (ReadWrite, 0x0CA30800, 0x000003FF)
                    Memory32Fixed (ReadWrite, 0x0CA30C00, 0x000003FF)

                    Memory32Fixed (ReadWrite, 0x0CA34000, 0x00000FFF)
                    Memory32Fixed (ReadWrite, 0x0CA35000, 0x00000FFF)
                    Memory32Fixed (ReadWrite, 0x0CA36000, 0x00000FFF)

                    Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {328}
                    Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {329}
                    Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {330}
                    Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {331}

                })

                Return (RBUF)
            }

            Method (MPHW)
            {

                Return(0x3023)
            }

            Method (MPCN)
            {

                Return(0x00A00000)
            }
        }

        Device (CAMS)
        {
            Name (_DEP, Package(0x3)
            {
                \_SB_.CAMP,
                \_SB_.PEP0,
                \_SB_.MPCS
            })

            Name (_HID, "QCOM0042")
            Alias(\_SB.PSUB, _SUB)
            Name (_UID, 21)

            Method (_STA)
            {
                Return (0xf)
            }

            Name(PGID, Buffer(10) {"\\_SB.CAMS"})

            Name(DBUF, Buffer(DBFL) {})
            CreateByteField(DBUF, 0x0, STAT)

            CreateByteField(DBUF, 2, DVAL )
            CreateField(DBUF, 24, 160, DEID)

            Method (_S1D, 0) { Return (3) }
            Method (_S2D, 0) { Return (3) }
            Method (_S3D, 0) { Return (3) }

            Method(_PS0, 0x0, NotSerialized)
            {
                Store(Buffer(ESNL){}, DEID)
                Store(0, DVAL)
                Store(PGID, DEID)
                If(\_SB.ABD.AVBL)
                {
                    Store(DBUF, \_SB.PEP0.FLD0)
                }
            }
            Method(_PS3, 0x0, NotSerialized)
            {
                Store(Buffer(ESNL){}, DEID)
                Store(3, DVAL)
                Store(PGID, DEID)
                If(\_SB.ABD.AVBL)
                {
                    Store(DBUF, \_SB.PEP0.FLD0)
                }
            }
        }

        Device (CAMF)
        {
            Name (_DEP, Package(0x4)
            {
                \_SB_.CAMP,
                \_SB_.PEP0,
                \_SB_.MPCS,
                \_SB_.CAMS
            })

            Name (_HID, "QCOM0047")
            Alias(\_SB.PSUB, _SUB)
            Name (_UID, 26)

            Method (_STA)
            {
                Return (0xf)
            }

            Name(PGID, Buffer(10) {"\\_SB.CAMF"})

            Name(DBUF, Buffer(DBFL) {})
            CreateByteField(DBUF, 0x0, STAT)

            CreateByteField(DBUF, 2, DVAL )
            CreateField(DBUF, 24, 160, DEID)

            Method (_S1D, 0) { Return (3) }
            Method (_S2D, 0) { Return (3) }
            Method (_S3D, 0) { Return (3) }

            Method(_PS0, 0x0, NotSerialized)
            {
                Store(Buffer(ESNL){}, DEID)
                Store(0, DVAL)
                Store(PGID, DEID)
                If(\_SB.ABD.AVBL)
                {
                    Store(DBUF, \_SB.PEP0.FLD0)
                }
            }
            Method(_PS3, 0x0, NotSerialized)
            {
                Store(Buffer(ESNL){}, DEID)
                Store(3, DVAL)
                Store(PGID, DEID)
                If(\_SB.ABD.AVBL)
                {
                    Store(DBUF, \_SB.PEP0.FLD0)
                }
            }
        }

       Device (FLSH)
       {
            Name (_DEP, Package(0x1)
            {
                \_SB_.CAMP
            })

            Name (_HID, "QCOM0059")
            Alias(\_SB.PSUB, _SUB)
            Name (_UID, 25)

       }

        Device (JPGE)
        {
            Name (_DEP, Package(0x3)
            {
                \_SB_.CAMP,
                \_SB_.MMU2,
                \_SB_.PEP0
            })

            Name (_HID, "QCOM0074")
            Alias(\_SB.PSUB, _SUB)
            Name (_UID, 23)

            Method (_CRS, 0x0, NotSerialized) {
                Name (RBUF, ResourceTemplate ()
                {

                    Memory32Fixed (ReadWrite, 0x0CA1C000, 0x00003FFF)

                    Memory32Fixed (ReadWrite, 0x0CA60000, 0x00002FFF)

                    Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {348}

                    Memory32Fixed (ReadWrite, 0x0CAA0000, 0x00003FFF)

                    Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {336}
                })
                Return (RBUF)
            }
            Method (PERF)
            {
                 Name (EBUF, Package()
                 {

                    Package()
                    {
                        "COMPONENT",
                        0,
                        Package()
                        {
                            "PSTATE_SET",
                            0,
                            0,
                            "JPEG0_CLK",
                            Package()
                            {
                                    "PSTATE",
                                    0,

                                    480000000,
                                    320000000,
                                    150000000,
                                    75000000,
                            },
                        },
                        Package()
                        {
                            "PSTATE_SET",
                            0,
                            1,
                            "JPEG0_BW",
                            Package()
                            {
                                   "PSTATE",
                                   0,

                                    4000000000,
                                    3500000000,
                                    3300000000,
                                    3100000000,
                                    2900000000,
                                    2700000000,
                                    2500000000,
                                    2300000000,
                                    2100000000,
                                    1900000000,
                                    1700000000,
                                    1500000000,
                                    1300000000,
                                    1100000000,
                                    900000000,
                                    700000000,
                                    500000000,
                                    400000000,
                                    300000000,
                                    200000000,
                                    100000000,
                                    0,
                            },
                        },
                    },

                    Package()
                    {
                        "COMPONENT",
                        1,
                        Package()
                        {
                            "PSTATE_SET",
                            0,
                            0,
                            "DMA_CLK",
                            Package()
                            {
                                    "PSTATE",
                                    0,

                                    480000000,
                                    320000000,
                                    75000000,
                            },
                        },
                        Package()
                        {
                            "PSTATE_SET",
                            0,
                            1,
                            "DMA_BW",
                            Package()
                            {
                                   "PSTATE",
                                   0,

                                    930000000,
                                    640000000,
                                    128000000 ,
                                    0,
                            },
                        },
                    },
               })
                 Return (EBUF)
            }
        }

        Device (VFE0)
        {
            Name (_DEP, Package(0x3)
            {
                \_SB_.MMU1,
                \_SB_.PEP0,
                \_SB_.CAMP
            })

            Name (_HID, "QCOM0040")
            Alias(\_SB.PSUB, _SUB)
            Name (_UID, 22)

            Method (_CRS, 0x0, NotSerialized)
            {
                Name (RBUF, ResourceTemplate ()
                {

                    Memory32Fixed (ReadWrite, 0x0CA31000, 0x00000BFF)

                    Memory32Fixed (ReadWrite, 0x0CA40000, 0x00001FFF)

                    Memory32Fixed (ReadWrite, 0x0CA18000, 0x00003FFF)

                    Memory32Fixed (ReadWrite, 0x0CA04000, 0x00003FFF)

                    Memory32Fixed (ReadWrite, 0x0CA10000, 0x00003FFF)

                    Memory32Fixed (ReadWrite, 0x170F7000, 0x00000090)

                    Memory32Fixed (ReadWrite, 0x0CA14000, 0x00003FFF)

                    Memory32Fixed (ReadWrite, 0x0CAA4000, 0x000007FF)

                    Memory32Fixed (ReadWrite, 0x0CAA5000, 0x000003FF)

                    Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {346}

                    Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {341}

                    Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {326}

                    Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {347}

                    Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {325}

                })
                Return (RBUF)
            }
            Method (PERF)
            {
                 Name (EBUF, Package()
                 {

                    Package()
                    {
                        "COMPONENT",
                        0,
                        Package()
                        {
                            "PSTATE_SET",
                            0,
                            0,
                            "VFE0_CLK",
                            Package()
                            {
                                    "PSTATE",
                                    1,

                                    600000000,              1 ,
                                    576000000,              1 ,
                                    480000000,              2 ,
                                    404000000,              2 ,
                                    384000000,              1 ,
                                    320000000,              1 ,
                                    300000000,              1 ,
                                    200000000,              1 ,
                                    0,              	    1 ,
                            },
                        },
                        Package()
                        {
                            "PSTATE_SET",
                            0,
                            1,
                            "VFE0_BW",
                            Package()
                            {
                                   "PSTATE",
                                   0,

                                    4000000000,
                                    3500000000,
                                    3300000000,
                                    3100000000,
                                    2900000000,
                                    2700000000,
                                    2500000000,
                                    2300000000,
                                    2100000000,
                                    1900000000,
                                    1700000000,
                                    1500000000,
                                    1300000000,
                                    1100000000,
                                    900000000,
                                    700000000,
                                    500000000,
                                    400000000,
                                    300000000,
                                    200000000,
                                    100000000,
                                    0,
                            },
                        },
                    },
                    Package()
                    {
                        "COMPONENT",
                        1,
                        Package()
                        {
                            "PSTATE_SET",
                            0,
                            0,
                            "VFE1_CLK",
                            Package()
                            {
                                    "PSTATE",
                                    1,

                                    600000000,              1 ,
                                    576000000,              1 ,
                                    480000000,              2 ,
                                    404000000,              2 ,
                                    384000000,              1 ,
                                    320000000,              1 ,
                                    300000000,              1 ,
                                    200000000,              1 ,
                                    0,              	    1 ,
                            },
                        },
                        Package()
                        {
                            "PSTATE_SET",
                            0,
                            1,
                            "VFE1_BW",
                            Package()
                            {
                                     "PSTATE",
                                     0,

                                    4000000000,
                                    3500000000,
                                    3300000000,
                                    3100000000,
                                    2900000000,
                                    2700000000,
                                    2500000000,
                                    2300000000,
                                    2100000000,
                                    1900000000,
                                    1700000000,
                                    1500000000,
                                    1300000000,
                                    1100000000,
                                    900000000,
                                    700000000,
                                    500000000,
                                    400000000,
                                    300000000,
                                    200000000,
                                    100000000,
                                    0,
                            },
                        },
                    },

                    Package()
                    {
                        "COMPONENT",
                        2,
                        Package()
                        {
                            "PSTATE_SET",
                            0,
                            0,
                            "CPP_CLK",
                            Package()
                            {
                                    "PSTATE",
                                    1,

                                    600000000,              1 ,
                                    576000000,              1 ,
                                    480000000,              1 ,
                                    404000000,              2,
                                    384000000,              2,
                                    200000000,              1 ,
                                    100000000,              1 ,
                                    0,                      1,
                            },
                        },
                        Package()
                        {
                            "PSTATE_SET",
                            0,
                            1,
                            "CPP_BW",
                            Package()
                            {
                                     "PSTATE",
                                     0,

                                    4000000000,
                                    3500000000,
                                    3300000000,
                                    3100000000,
                                    2900000000,
                                    2700000000,
                                    2500000000,
                                    2300000000,
                                    2100000000,
                                    1900000000,
                                    1700000000,
                                    1500000000,
                                    1300000000,
                                    1100000000,
                                    900000000,
                                    700000000,
                                    500000000,
                                    400000000,
                                    300000000,
                                    200000000,
                                    100000000,
                                    0,
                            },
                        },
                        Package()
                        {
                            "PSTATE_SET",
                            1,
                            0,
                            "AHB_CLK",
                            Package()
                            {
                                     "PSTATE",
                                     0,

                                    80000000,
                                    40000000,
                            },
                        },
                    },

               })
                 Return (EBUF)
            }
        }
