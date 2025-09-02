

        Device (MMU0)
        {

            Name (_HID, "QCOM0011")
			Alias(\_SB.PSUB, _SUB)
            Name (_UID, 0)
            Name (_DEP, Package()
            {
                \_SB_.PEP0
            })

            Method (_CRS, 0x0, NotSerialized)
            {
                Return (ResourceTemplate ()
                {
                    Memory32Fixed (ReadWrite, 0xCD00000, 0x40000)
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {296}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {295}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {298}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {299}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {300}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {276}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {277}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {279}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {280}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {281}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {282}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {283}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {284}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {285}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {286}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {287}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {288}
                })
            }
        }

        Device (MMU1)
        {

            Name (_HID, "QCOM0011")
			Alias(\_SB.PSUB, _SUB)
            Name (_UID, 3)
            Name (_DEP, Package()
            {
                \_SB_.PEP0
            })

            Method (_CRS, 0x0, NotSerialized)
            {
                Return (ResourceTemplate ()
                {
                    Memory32Fixed (ReadWrite, 0x5040000, 0xE000)
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {366}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {361}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {362}
                })
            }
        }

        Device (MMU2)
        {

            Name (_HID, "QCOM0011")
			Alias(\_SB.PSUB, _SUB)
            Name (_UID, 7)
            Name (_DEP, Package()
            {
                \_SB_.PEP0
            })

            Method (_CRS, 0x0, NotSerialized)
            {
                Return (ResourceTemplate ()
                {
                    Memory32Fixed (ReadWrite, 0x5100000, 0x40000)
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {160}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {258}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {425}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {426}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {427}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {428}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {429}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {430}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {431}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {432}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {433}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {434}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {435}
                })
            }
        }

        Device (MMU3)
        {

            Name (_HID, "QCOM0011")
			Alias(\_SB.PSUB, _SUB)
            Name (_UID, 8)
            Name (_DEP, Package()
            {
                \_SB_.PEP0
            })

    Method (_CRS, 0x0, NotSerialized)
            {
                Return (ResourceTemplate ()
                {
                    Memory32Fixed (ReadWrite, 0x16c0000, 0x40000)
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {413}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {405}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {406}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {407}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {408}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {409}
                    Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {410}
                })
            }
        }

        