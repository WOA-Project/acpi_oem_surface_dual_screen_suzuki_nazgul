

Device (SEN1)
{
    Name (_DEP, Package(0x2)
    {
        \_SB_.IPC0,
        \_SB_.SCSS
    })
    Name (_HID, "QCOM00A2")
	Alias(\_SB.PSUB, _SUB)

    Method(HARD, 0x0, NotSerialized) {
        Return("8998")
    }
    Method(PLAT, 0x0, NotSerialized) {
        Return("HDK")
    }
}