

Device(URS0)
{
    Name(_HID, "QCOM24B6")
    Alias(\_SB.PSUB, _SUB)
    Name(_CCA, Zero)
    Name(_DEP, Package(0x1)
    {
        \_SB_.PEP0
    })

    Name(_CRS, ResourceTemplate() {
        Memory32Fixed(ReadWrite, 0x0A800000, 0x000FFFFF)
    })

    Device(USB0)
    {
        Name(_ADR, 0)
        Name(_S0W, 3)

        Name(_PLD, Package()
        {
            Buffer()
            {
                0x82,
                0x00,0x00,0x00,
                0x00,0x00,0x00,0x00,
                0x69,
                0x0c,
                0x80,0x00,
                0x00,0x00,0x00,0x00,
                0xFF,0xFF,0xFF,0xFF
            }
        })

        Name(_UPC, Package()
        {
            0x01,
            0x09,
            0x00000000,
            0x00000000
        })
        Name(_CRS, ResourceTemplate() {

            Interrupt(ResourceConsumer, Level, ActiveHigh, Shared, , , ) {0xA3}

            Interrupt(ResourceConsumer, Level, ActiveHigh, SharedAndWake, , , ) {0x17B}

            Interrupt(ResourceConsumer, Level, ActiveHigh, SharedAndWake, , , ) {0x113}
        })

        Method(_STA)
        {
            Return (0xf)
        }

        Method(CCVL) {

            Return(\_SB.CCST)
        }

        Method(HSEN) {

            Return(\_SB.HSFL)
       }

    }

    Device(UFN0)
    {
        Name(_ADR, 1)
        Name(_S0W, 3)

        Name(_PLD, Package()
        {
            Buffer()
            {
                0x82,
                0x00,0x00,0x00,
                0x00,0x00,0x00,0x00,
                0x69,
                0x0c,
                0x80,0x00,
                0x00,0x00,0x00,0x00,
                0xFF,0xFF,0xFF,0xFF
            }
        })

        Name(_UPC, Package()
        {
            0x01,
            0x09,
            0x00000000,
            0x00000000
        })
        Name(_CRS, ResourceTemplate() {

            Interrupt(ResourceConsumer, Level, ActiveHigh, Shared, , , ) {0xA3}

            Interrupt(ResourceConsumer, Level, ActiveHigh, SharedAndWake, , , ) {0xD4}
        })

        Method(CCVL) {

            Return(\_SB.CCST)
        }

        Method (_DSM, 0x4, NotSerialized)
        {

            switch(ToBuffer(Arg0)) {

                case(ToUUID("FE56CFEB-49D5-4378-A8A2-2978DBE54AD2")) {

                    switch(Arg2) {

                        case(0) {

                            switch(Arg1) {

                                case(0) { Return(Buffer(){0x03}); Break; }
                                default { Return(Buffer(){0x01}); Break; }
                            }

                            Return (Buffer(){0x00}); Break;
                        }

                        case(1) { Return(32); Break; }

                        default { Return (Buffer(){0x00}); Break; }
                    }
                }

                case(ToUUID("18DE299F-9476-4FC9-B43B-8AEB713ED751")) {

                    switch(Arg2) {

                        case(0) {

                            switch(Arg1) {

                                case(0) { Return(Buffer(){0x03}); Break; }
                                default { Return(Buffer(){0x01}); Break; }
                            }

                            Return (Buffer(){0x00}); Break;
                        }

                        case(1) { Return(0x39); Break; }

                        default { Return (Buffer(){0x00}); Break; }
                    }
                }

                default { Return (Buffer(){0x00}); Break; }
            }
        }

        Method(PHYC, 0x0, NotSerialized) {
           Name (CFG0, Package()
           {

           })
           Return (CFG0)
        }
    }
}

Name(HPDB, 0x00000000)

Name(PINA, 0x00000000)

Name(CCST, Buffer(){0x02})

Name(HSFL, Buffer(){0x00})

Name(USBC, Buffer(){0x0B})

Device(UCP0)
{
    Name(_HID, "QCOM00D5")
    Alias(\_SB.PSUB, _SUB)
    Name(_DEP, Package(0x2)
    {
        \_SB_.PEP0,
        \_SB_.PTCC
    })

        Device(CON0)
        {

            Name(_ADR, 0x00000000)

            Name(_PLD, Package()
            {
                Buffer()
                {
                    0x82,
                    0x00,0x00,0x00,
                    0x00,0x00,0x00,0x00,
                    0x69,
                    0x0c,
                    0x80,0x00,
                    0x00,0x00,0x00,0x00,
                    0xFF,0xFF,0xFF,0xFF
                }
            })

            Name(_UPC, Package()
            {
                0x01,
                0x09,
                0x00000000,
                0x00000000
            })
            Name(_DSD, Package()
            {

                ToUUID("6b856e62-40f4-4688-bd46-5e888a2260de"),

                Package()
                {
                    Package() {1, 4},
                    Package() {2, 1},
                    Package() {3, 0},
                    Package() {4, 1},
                    Package() {5, 3},
                    Package()
                    {
                        6,
                        Package()
                        {
                            0x00019096
                        }
                    },
                    Package()
                    {
                        7,
                        Package ()
                        {
                            0x0001912C,
                            0x0002D0C8,
			    			0x0003C096,
                        }
                    },
                    Package()
                    {
                        8,
                        Package()
                        {
                            0xFF01, 0x1486

                        }
                    }
                }
            })
        }

    Method (_DSM, 0x4, NotSerialized)
    {

        switch(ToBuffer(Arg0)) {

            case(ToUUID("18DE299F-9476-4FC9-B43B-8AEB713ED751")) {

                switch(Arg2) {

                    case(0) {

                        switch(Arg1) {

                            case(0) { Return(Buffer(){0x01}); Break; }
                            default { Return(Buffer(){0x01}); Break; }
                        }

                        Return (Buffer(){0x00}); Break;
                    }

                    case(1) {
                        switch(Arg3) {

                        case (0) { Return(Package(){0x36019050}); Break; }

                        case (1) { Return(Package(){0x3601912C}); Break; }

                        default  { Return (Package(){0x00}); Break; }
                        }
                    }
                    default { Return (Buffer(){0x00}); Break; }
                }
            }

            default { Return (Buffer(){0x00}); Break; }
        }
    }

    Method(CCOT, 0x2, NotSerialized) {

        Store(Arg0, \_SB.CCST)
        Store(Arg1, \_SB.HSFL)
    }

    Method(CCVL) {

        Return(\_SB.CCST)
    }

     Method(HPDS, 0x0, NotSerialized) {

      Notify(\_SB.GPU0, 0x94)
    }

    Method(HPDF, 0x2, NotSerialized) {

        Store(Arg0, \_SB.HPDB)

        Store(Arg1, \_SB.PINA)

        Notify(\_SB.GPU0, \_SB.HPDB)
    }

    Method(HPDV) {

        Return(\_SB.HPDB)
    }

    Method(PINV) {

        Return(\_SB.PINA)
    }

}
