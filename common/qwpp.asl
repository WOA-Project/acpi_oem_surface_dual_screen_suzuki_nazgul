Device (QWPP)
{
    Name (_DEP, Package () { \_SB_.PEP0 })

    Name (_HID, "QCOM00E9")
	Alias(\_SB.PSUB, _SUB)
    Name (_UID, 0)

    Method (_CRS, 0x0, NotSerialized)
    {
        Return
        (
            ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite, 0x1000000, 0x62000)
            }
        )
    }
}