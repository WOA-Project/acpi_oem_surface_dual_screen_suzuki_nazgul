

 Device (RVRM)
 {
	Name (_HID, "QCOM00A5")
	Alias(\_SB.PSUB, _SUB)
 }

Device (DBUS)
{
	Name (_HID, "QCOM00F5")
	Alias(\_SB.PSUB, _SUB)
	Method (CHLD)
	{
		Return (Package()
		{

			Package() {"DBUS\\QCOM00AC", 0, 9, 1}
		})
	}
}

 Device (MBRG)
 {
	Name (_HID, "QCOM000C")
	Alias(\_SB.PSUB, _SUB)
 }

 Device (RMAT)
 {
	Name (_HID, "QCOM000F")
	Alias(\_SB.PSUB, _SUB)
 }

 Device (RMNT)
 {
	Name (_HID, "QCOM000D")
	Alias(\_SB.PSUB, _SUB)
 }

 Device (DPLB)
 {
	Name (_HID, "QCOM00C7")
	Alias(\_SB.PSUB, _SUB)
 }
