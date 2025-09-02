

Device (ARPC)
{
      Name (_DEP, Package(0x4)
      {
	     \_SB_.MMU2,
         \_SB_.ADSP,
		 \_SB_.SCSS,
         \_SB_.GLNK
      })
      Name (_HID, "QCOM0097")
	  Alias(\_SB.PSUB, _SUB)
}

Device (ARPD)
{
    Name (_DEP, Package(0x3)
     {
     	\_SB_.ADSP,
         \_SB_.GLNK,
           \_SB_.ARPC
     })
  Name (_HID, "QCOM00F8")
  Alias(\_SB.PSUB, _SUB)
}
