

Device (QWLN)
{
    Name(_PRW, Package() {0,0})
    Name(_S0W, 2)
    Name(_S4W, 2)
    Name(_PRR, Package(0x1) { \_SB.AMSS.QWLN.WRST })

    Method(_STA)
    {
        Return (0xf)
    }
    Method(_ADR)
    {

        If(Lequal(\_SB_.SOID, 292))
	{
		Return(0)
	}
	else
	{
		Return(0)
	}
    }
    Method (_CRS, 0x0, NotSerialized)
    {
        Name (RBUF, ResourceTemplate ()
        {

            Memory32Fixed (ReadWrite, 0x18800000, 0x800000)
            Memory32Fixed (ReadWrite,  0x10AC000,     0x20)

            Interrupt(ResourceConsumer, Level, ActiveHigh, Exclusive       , , , ) {445}
            Interrupt(ResourceConsumer, Level, ActiveHigh, Exclusive       , , , ) {446}
            Interrupt(ResourceConsumer, Level, ActiveHigh, ExclusiveAndWake, , , ) {447}
            Interrupt(ResourceConsumer, Level, ActiveHigh, Exclusive       , , , ) {448}
            Interrupt(ResourceConsumer, Level, ActiveHigh, Exclusive       , , , ) {449}
            Interrupt(ResourceConsumer, Level, ActiveHigh, Exclusive       , , , ) {450}
            Interrupt(ResourceConsumer, Level, ActiveHigh, Exclusive       , , , ) {452}
            Interrupt(ResourceConsumer, Level, ActiveHigh, Exclusive       , , , ) {453}
            Interrupt(ResourceConsumer, Level, ActiveHigh, Exclusive       , , , ) {454}
            Interrupt(ResourceConsumer, Level, ActiveHigh, Exclusive       , , , ) {455}
            Interrupt(ResourceConsumer, Level, ActiveHigh, Exclusive       , , , ) {456}
            Interrupt(ResourceConsumer, Level, ActiveHigh, Exclusive       , , , ) {457}
        })
        Return (RBUF)
    }

    Method (WMSA)
    {
        Return(Package ()
        {
            0x100000
        })
    }

    Method (_PS0)
    {

    }

    Method (_PS2)
    {

    }

    Method (_PS3)
    {

    }

     OperationRegion(WOPR, 0x80, 0, 0x10)
     Field(WOPR, DWordAcc, NoLock, Preserve)
     {
         , 32, WTRG, 32
     }

     PowerResource(WRST, 0x5, 0x0)
     {

         Method(_ON, 0x0, NotSerialized)
         {
         }
         Method(_OFF, 0x0, NotSerialized)
         {
         }
         Method(_STA, 0x0, NotSerialized)
         {
             Return(0)
         }
         Method(_RST, 0x0, NotSerialized)
         {

             Store(0xABCD, WTRG)
         }
     }
}   