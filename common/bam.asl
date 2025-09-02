

Device (BAM1)
{
    Name (_HID, "QCOM0012")
	Alias(\_SB.PSUB, _SUB)
    Name (_UID, 1)
    Name (_CCA, 0)
    Method (_CRS, 0x0, NotSerialized) {
        Name (RBUF, ResourceTemplate ()
        {

            Memory32Fixed (ReadWrite, 0x1DC4000, 0x00024000)

            Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {238}
        })
        Return (RBUF)
    }
}

Device (BAM3)
{
    Name (_HID, "QCOM0012")
	Alias(\_SB.PSUB, _SUB)
    Name (_UID, 3)
    Name (_CCA, 0)
    Method (_CRS, 0x0, NotSerialized) {
        Name (RBUF, ResourceTemplate ()
        {

            Memory32Fixed (ReadWrite, 0xC144000, 0x00025000)

            Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {270}
        })
        Return (RBUF)
    }
}

Device (BAM4)
{
    Name (_HID, "QCOM0012")
	Alias(\_SB.PSUB, _SUB)
    Name (_UID, 4)
    Name (_CCA, 0)
    Method (_CRS, 0x0, NotSerialized) {
        Name (RBUF, ResourceTemplate ()
        {

            Memory32Fixed (ReadWrite, 0xC184000, 0x00025000)

            Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {271}
        })
        Return (RBUF)
    }
}

Device (BAM5)
{
    Name (_HID, "QCOM0012")
	Alias(\_SB.PSUB, _SUB)
    Name (_UID, 5)
    Name (_CCA, 0)
    Method (_CRS, 0x0, NotSerialized) {
        Name (RBUF, ResourceTemplate ()
        {

            Memory32Fixed (ReadWrite, 0x17184000, 0x00032000)

            Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {196}
        })
        Return (RBUF)
    }
}

Device (BAM6)
{
    Name (_HID, "QCOM0012")
	Alias(\_SB.PSUB, _SUB)
    Name (_UID, 6)
    Name (_CCA, 0)
    Method (_CRS, 0x0, NotSerialized) {
        Name (RBUF, ResourceTemplate ()
        {

            Memory32Fixed (ReadWrite, 0x17204000, 0x00026000)

            Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {324}
        })
        Return (RBUF)
    }
}

Device (BAM7)
{
    Name (_HID, "QCOM0012")
	Alias(\_SB.PSUB, _SUB)
    Name (_UID, 7)
    Name (_CCA, 0)
    Method (_CRS, 0x0, NotSerialized) {
        Name (RBUF, ResourceTemplate ()
        {

            Memory32Fixed (ReadWrite, 0xC1C4000, 0x00023000)

            Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {154}
        })
        Return (RBUF)
    }
}

Device (BAMD)
{
    Name (_HID, "QCOM0012")
	Alias(\_SB.PSUB, _SUB)
    Name (_UID, 13)
    Name (_CCA, 0)
    Method (_CRS, 0x0, NotSerialized) {
        Name (RBUF, ResourceTemplate ()
        {

            Memory32Fixed (ReadWrite, 0xA904000, 0x00017000)

            Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {164}
        })
        Return (RBUF)
    }
}

Device (BAME)
{
    Name (_HID, "QCOM0012")
	Alias(\_SB.PSUB, _SUB)
    Name (_UID, 14)
    Name (_CCA, 0)
    Method (_CRS, 0x0, NotSerialized) {
        Name (RBUF, ResourceTemplate ()
        {

            Memory32Fixed (ReadWrite, 0x6064000, 0x00015000)

            Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {199}
        })
        Return (RBUF)
    }
}

