

Device (GIO0)
{
	Name (_HID, "QCOM0016")
	Alias(\_SB.PSUB, _SUB)
	Name (_UID, 0)

	Method (_CRS, 0x0, NotSerialized) {
		Name (RBUF, ResourceTemplate ()
		{

			Memory32Fixed (ReadWrite, 0x03400000, 0x00C00000)

			Interrupt(ResourceConsumer, Level, ActiveHigh, Shared, , , ) {240}
			Interrupt(ResourceConsumer, Level, ActiveHigh, Shared, , , ) {240}
			Interrupt(ResourceConsumer, Level, ActiveHigh, Shared, , , ) {240}
		})
		Return (RBUF)
	}

	Method(OFNI, 0x0, NotSerialized) {
		Name(RBUF, Buffer()
		{
			0x96,
			0x00
		})
		Return (RBUF)
	}

	Name(GABL, Zero)
	Method(_REG, 0x2, NotSerialized)
	{
		If(LEqual(Arg0, 0x8))
		{
			Store(Arg1, GABL)
		}
	}

	Name (_AEI, ResourceTemplate()
	{
		GpioInt(Edge, ActiveHigh, ExclusiveAndWake, PullDown, 500,"\\_SB.GIO0"){34}
	})
	Method (_E22, 0x0, NotSerialized)
	{

		Notify(\_SB.GPU0, 0x92)
	}

}
