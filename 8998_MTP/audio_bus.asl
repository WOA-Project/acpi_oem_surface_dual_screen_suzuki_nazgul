

Device (ADCM)
{

    Alias(\_SB.PSUB, _SUB)

    Name (_ADR, 0)

	Name (_DEP, Package()
	{
	    \_SB_.MMU2,
	})

        Method (CHLD)
        {
                Return (Package()
                {

					"ADCM\\QCOM00FB"
                })
        }

        Device (AUDD)
        {

			Name (_ADR, 0)

	              Name (_SUB, "MTPP8998")

			Method (_CRS, 0x0, NotSerialized)
			{
			  Name (RBUF, ResourceTemplate ()
			  {
					GpioIo(Exclusive, PullNone, 0, 1600, , "\\_SB.GIO0", ,) {64}
                    GpioInt(Edge, ActiveHigh, Exclusive, PullDown, 0, "\\_SB.GIO0", ,) {54}
                    GpioIo(Exclusive, PullDown, 0, 0, , "\\_SB.GIO0", ,) {65}
                    GpioIo(Exclusive, PullDown, 0, 0, , "\\_SB.GIO0", ,) {66}

			  })
			  Return (RBUF)
			}

            Method (CHLD)
            {

				Name(CH, Package()
				{

					"AUDD\\QCOM0075",

					"AUDD\\QCOM005F",
				})
                Return(CH)
            }

                Device (MBHC)
                {

                    Name (_ADR, 0)
                    Method (_CRS, 0x0, NotSerialized)
                    {
                            Name (RBUF, ResourceTemplate (){
                                GpioIo(Exclusive, PullDown, 0, 0, , "\\_SB.GIO0", ,) {75}
                            })
                            Return (RBUF)
                    }
                }

                Device (QCRT)
                {

                    Name (_ADR, 1)
	        }
        }
}
