

Device (RPEN)
{
    Name (_HID, "QCOM006A")
	Alias(\_SB.PSUB, _SUB)
}

Device (PILC)
{
    Name (_HID, "QCOM0039")
	Alias(\_SB.PSUB, _SUB)

    Method(PILX)
    {
        return (PILP)
    }

    Name(PILP,
        Package()
        {

            "OPCA",
        }
    )

    Method (ACPO)
    {
        Name(PKGG, Package()
        {
            Package ()
            {

                0x00000000,
                0x00000000,
                ToUUID ("BA58766D-ABF2-4402-88D7-90AB243F6C77")
            }
        })

        Store (RMTB, Index(DeRefOf(Index (PKGG, 0)), 0))
        Store (RMTX, Index(DeRefOf(Index (PKGG, 0)), 1))

        Return (PKGG)
    }

}

Device (CDI)
{
    Name (_DEP, Package(0x2)
    {
        \_SB_.PILC,
        \_SB_.RPEN
    })
    Name (_HID, "QCOM0069")
	Alias(\_SB.PSUB, _SUB)
}

Device (SCSS)
{
    Name (_DEP, Package(0x6)
    {
          \_SB_.PEP0,
          \_SB_.PILC,
          \_SB_.GLNK,
          \_SB_.IPC0,
          \_SB_.RPEN,
          \_SB_.SSDD,
    })

    Name (_HID, "QCOM00C3")
	Alias(\_SB.PSUB, _SUB)

    Method (_CRS, 0x0, NotSerialized)
    {
        Name (RBUF, ResourceTemplate ()
        {

            Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {422}
        })
        Return (RBUF)
    }

}

Device (ADSP)
{
    Name (_DEP, Package(0x7)
    {
          \_SB_.PEP0,
          \_SB_.PILC,
          \_SB_.GLNK,
          \_SB_.IPC0,
          \_SB_.RPEN,
          \_SB_.SSDD,
          \_SB_.PDSR,
    })
    Name (_HID, "QCOM003B")
	Alias(\_SB.PSUB, _SUB)

    Method (WDIR)
    {
        Return( Package ()
        {
            0x02,
            0x17A00118,
            0x17A00198,
            0x17A00298
        })
    }

    Method (_CRS, 0x0, NotSerialized)
    {
        Name (RBUF, ResourceTemplate ()
        {

            Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {194}
        })
        Return (RBUF)
    }

    Include("slimbus.asl")
}

Device (AMSS)
{
    Name(_CCA, 0)
    Name (_DEP, Package(0x8)
    {
        \_SB_.PEP0,

        \_SB_.GLNK,
        \_SB_.IPC0,
        \_SB_.PILC,
        \_SB_.RFS0,
        \_SB_.RPEN,
        \_SB_.SSDD,
        \_SB_.PDSR,
    })
    Name (_HID, "QCOM003C")
    Alias(\_SB.PSUB, _SUB)
    Method(_HRV) { Return(_BID) }

    Method (RPEM)
    {

        If(Lequal(\_SB_.SOID, 292))
        {
            Return ( Package() {3} )
        }
        else
        {
            Return ( Package() {1} )
        }
    }

    Method (_CRS, 0x0, NotSerialized)
    {
        Name (RBUF, ResourceTemplate ()
        {

            Interrupt(ResourceConsumer, Edge, ActiveHigh, Exclusive, , , ) {480}
        })
        Return (RBUF)
    }

    Method (WDIR)
    {
        Return( Package ()
        {
            0x00,
            0x17A0013C,
            0x17A001BC,
            0x17A002BC
        })
    }

    Include("wcnss_wlan.asl")
}

Device (QSM)
{
    Name (_HID, "QCOM00BD")
	Alias(\_SB.PSUB, _SUB)

    Name (_DEP, Package(0x4)
    {
        \_SB_.GLNK,
        \_SB_.IPC0,
        \_SB_.PILC,
        \_SB_.RPEN
    })

    Method (_CRS, 0x0, NotSerialized) {
        Name (RBUF, ResourceTemplate ()
        {

            Memory32Fixed(ReadWrite, 0x95100000, 0x00600000)
        })
        Return (RBUF)
    }

}

Device (SSDD)
{
    Name (_HID, "QCOM00D6")
	Alias(\_SB.PSUB, _SUB)

    Name (_DEP, Package(0x2)
    {
        \_SB_.GLNK,
        \_SB_.TFTP
    })
}

Device (PDSR)
{
     Name (_HID, "QCOM00D3")
	 Alias(\_SB.PSUB, _SUB)

     Name (_DEP, Package(0x3)
     {
           \_SB_.PEP0,
           \_SB_.GLNK,
           \_SB_.IPC0,
     })
}

Device (TFTP)
{
     Name (_HID, "QCOM00FE")
	 Alias(\_SB.PSUB, _SUB)

     Name (_DEP, Package(0x1)
     {
           \_SB_.IPC0,
     })
}

Device (SSVC)
{
     Name (_DEP, Package(0x2)
    {
        \_SB_.IPC0,
		\_SB_.QDIG
    })
    Name (_HID, "QCOM0107")
	Alias(\_SB.PSUB, _SUB)
	Name (_CID, "ACPI\QCOM0107")
	Name (_UID, 0)
}

Include("cust_win_mproc.asl")
Include("plat_win_mproc.asl")
