

Device (BTNS)
{
     Name(_HID, "ACPI0011")

	 Alias(\_SB.PSUB, _SUB)

     Name(_UID, 0)

     Method (_CRS, 0x0, NotSerialized)
     {
         Name (RBUF, ResourceTemplate ()
         {

              GpioInt(Edge, ActiveBoth, Exclusive, PullDown, 0, "\\_SB.PM01", ,) {0x40}

              GpioInt(Edge, ActiveBoth, ExclusiveAndWake, PullUp, 0, "\\_SB.PM01", ,) {0x628}

              GpioInt(Edge, ActiveBoth, ExclusiveAndWake, PullDown, 0, "\\_SB.PM01", ,) {0x41}

              GpioInt(Edge, ActiveBoth, Exclusive, PullUp, 0, "\\_SB.PM01", ,) {0x638}

              GpioInt(Edge, ActiveBoth, ExclusiveAndWake, PullUp, 0, "\\_SB.PM01", ,) {0x630}

         })
         Return (RBUF)
     }

     Name(_DSD, Package(2) {
        ToUUID("FA6BD625-9CE8-470D-A2C7-B3CA36C4282E"),
        Package() {
            Package(5) {0,1,0,0x01,0x0D},
            Package(5) {1,0,1,0x01,0x81},
            Package(5) {1,1,1,0x0C,0xE9},
            Package(5) {1,2,1,0x0C,0xEA},
            Package(5) {1,3,1,0x90,0x20},
            Package(5) {1,4,1,0x90,0x21},
        },
     })
}
