

Device (IPC0)
{
	Name (_DEP, Package(0x1)
	{
		\_SB_.GLNK
	})
	Name (_HID, "QCOM001B")
	Alias(\_SB.PSUB, _SUB)
}

Device (GLNK)
{
	Name (_DEP, Package(0x1)
	{
		\_SB_.RPEN
	})
  Name (_HID, "QCOM00FF")
  Alias(\_SB.PSUB, _SUB)
	Name (_UID, 0)

  Method (_CRS, 0x0, NotSerialized) {
	Name (RBUF, ResourceTemplate ()
		{

		Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {483}

		Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {190}

		Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {210}

		Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {482}

		Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {209}

		Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {484}

		Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {189}

		Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {211}

		})
	Return (RBUF)
  }

}
