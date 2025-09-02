

        Device(AGR0)
        {
            Name(_HID, "ACPI000C")
			Alias(\_SB.PSUB, _SUB)
            Name(_PUR, Package() {1, 0})
            Method(_OST, 0x3, NotSerialized)
            {
                Store(Arg2, \_SB_.PEP0.ROST)
            }
        }

        ThermalZone (TZ0) {
            Name (_HID, "QCOM00B2")
            Name (_UID, 0)
            Name(_TZD, Package (){\_SB.SYSM.APC0.CL0.CPU0, \_SB.SYSM.APC0.CL0.CPU1, \_SB.SYSM.APC0.CL0.CPU2, \_SB.SYSM.APC0.CL0.CPU3})
			Method(_DEP) {
                Return (Package() {\_SB.PEP0})
            }
        }

        ThermalZone (TZ1) {
            Name (_HID, "QCOM00B2")
            Name (_UID, 1)
            Name(_TZD, Package (){\_SB.PEP0})
            Method(_PSV) { Return (3780) }

            Name(_TC1, 0)

            Name(_TC2, 10)

            Name(_TSP, 20)

            Name(_TZP, 0)

            Method(_DSM, 0x4, NotSerialized) {
                Switch (ToBuffer(Arg0)) {
                    Case (ToUUID("14d399cd-7a27-4b18-8fb4-7cb7b9f4e500")) {
                        Switch (ToInteger(Arg2)) {
                            Case(0) {

                                Return (Buffer() {0x3})
                            }
                            Case (1) {
                                Return (10)
                            }
                        }
                    }
                }
            }
			Method(_DEP) {
                Return (Package() {\_SB.PEP0})
            }
        }

        ThermalZone (TZ2) {
            Name (_HID, "QCOM00B3")
            Name (_UID, 0)
            Name(_TZD, Package (){\_SB.SYSM.APC0.CL1.CPU4, \_SB.SYSM.APC0.CL1.CPU5, \_SB.SYSM.APC0.CL1.CPU6, \_SB.SYSM.APC0.CL1.CPU7})
			Method(_DEP) {
                Return (Package() {\_SB.PEP0})
            }
        }

        ThermalZone (TZ3) {
            Name (_HID, "QCOM00B3")
            Name (_UID, 1)
            Name(_TZD, Package (){\_SB.PEP0})
            Method(_PSV) { Return (3780) }

            Name(_TC1, 0)

            Name(_TC2, 10)
            Name(_TSP, 20)
            Name(_TZP, 0)

            Method(_DSM, 0x4, NotSerialized) {
                Switch (ToBuffer(Arg0)) {
                    Case (ToUUID("14d399cd-7a27-4b18-8fb4-7cb7b9f4e500")) {
                        Switch (ToInteger(Arg2)) {
                            Case(0) {

                                Return (Buffer() {0x3})
                            }
                            Case (1) {
                                Return (0)
                            }
                        }
                    }
                }
            }
			Method(_DEP) {
                Return (Package() {\_SB.PEP0})
            }
        }

        ThermalZone (TZ20) {
            Name (_HID, "QCOM00AE")
            Name (_UID, 0)
            Name(_TZD, Package (){\_SB.GPU0})
            Method(_PSV) { Return (3530) }
            Name(_TC1, 1)

            Name(_TC2, 2)

            Name(_TSP, 2)
            Name(_TZP, 0)
			Method(_DEP) {
                Return (Package() {\_SB.PEP0})
            }
        }

        ThermalZone (TZ21) {
            Name (_HID, "QCOM00AF")
            Name (_UID, 0)
            Name(_TZD, Package (){\_SB.GPU0})
            Method(_PSV) { Return (3530) }
            Name(_TC1, 1)
            Name(_TC2, 2)
            Name(_TSP, 2)
            Name(_TZP, 0)
			Method(_DEP) {
                Return (Package() {\_SB.PEP0})
            }
        }

        ThermalZone (TZ32) {
            Name (_HID, "QCOM00CF")
            Name (_UID, 0)
            Name(_TZD, Package (){
                \_SB.SYSM.APC0.CL0.CPU0, \_SB.SYSM.APC0.CL0.CPU1, \_SB.SYSM.APC0.CL0.CPU2, \_SB.SYSM.APC0.CL0.CPU3,
                \_SB.PEP0, \_SB.GPU0.MON0, \_SB.GPU0, \_SB.PMBM})
            Method(_PSV) { Return (3680) }
            Name(_TC1, 1)

            Name(_TC2, 2)

            Name(_TSP, 10)
            Name(_TZP, 0)
			Method(_DEP) {
                Return (Package() {\_SB.PEP0})
            }
        }

        ThermalZone (TZ33) {
            Name (_HID, "QCOM00D1")
            Name (_UID, 1)
            Name(_TZD, Package (){\_SB.AMSS})
            Method(_PSV) { Return (3680) }
            Name(_TC1, 1)
            Name(_TC2, 2)
            Name(_TSP, 10)
            Name(_TZP, 0)
            Method(_DEP) {
            Return (Package() {\_SB.PEP0})
            }
        }

        ThermalZone (TZ36) {
            Name (_HID, "QCOM009E")
            Name (_UID, 0)
            Name(_TZD, Package (){
                \_SB.SYSM.APC0.CL0.CPU0, \_SB.SYSM.APC0.CL0.CPU1, \_SB.SYSM.APC0.CL0.CPU2, \_SB.SYSM.APC0.CL0.CPU3,
				\_SB.SYSM.APC0.CL1.CPU4, \_SB.SYSM.APC0.CL1.CPU5, \_SB.SYSM.APC0.CL1.CPU6, \_SB.SYSM.APC0.CL1.CPU7,
                \_SB.PMBM})
            Method(_PSV) { Return (3800) }
            Name(_TC1, 4)
            Name(_TC2, 3)
            Name(_TSP, 50)
            Name(_TZP, 0)
            Method(_DEP) {
                Return (Package() {\_SB.PEP0, \_SB.ADC1})
            }
        }

        ThermalZone (TZ37) {
            Name (_HID, "QCOM009E")
            Name (_UID, 1)
            Name(_TZD, Package (){
                \_SB.PEP0, \_SB.GPU0, \_SB.PMBM})
            Method(_PSV) { Return (3980) }
            Method(_CRT) { Return (4030) }
            Name(_TC1, 4)
            Name(_TC2, 3)
            Name(_TSP, 50)
            Name(_TZP, 0)
            Method(_DEP) {
                Return (Package() {\_SB.PEP0, \_SB.ADC1})
            }
        }

        ThermalZone (TZ40) {
            Name (_HID, "QCOM00CD")
            Name (_UID, 0)
            Name(_TZD, Package (){\_SB.COEX})
            Method(_PSV) { Return (3580) }
            Name(_TC1, 1)
            Name(_TC2, 5)
            Name(_TSP, 30)
            Name(_TZP, 0)
            Method(_DEP) {
                Return (Package() {\_SB.PEP0})
            }
        }

        ThermalZone (TZ41) {
            Name (_HID, "QCOM0094")
            Name (_UID, 1)

            Name(_TSP, 50)
            Name(_TZP, 0)
        }

		ThermalZone (TZ98) {
		   Name (_HID, "QCOM0093")
		   Name (_UID, 0)
		   Name(_TZD, Package (){
			   \_SB.GPU0.MON0, \_SB.GPU0, \_SB.AMSS})
		   Method(_PSV) { Return (3630) }

		   Name(_TC1, 1)
		   Name(_TC2, 5)
		   Name(_TSP, 20)
		   Name(_TZP, 0)
			Method(_DEP) {
			   Return (Package() {\_SB.PEP0})
		   }
		}

        ThermalZone (TZ99) {
            Name (_HID, "QCOM00B4")
            Name (_UID, 100)
            Name(_TZD, Package (){
                \_SB.SYSM.APC0.CL0.CPU0, \_SB.SYSM.APC0.CL0.CPU1, \_SB.SYSM.APC0.CL0.CPU2, \_SB.SYSM.APC0.CL0.CPU3,\_SB.SYSM.APC0.CL1.CPU4, \_SB.SYSM.APC0.CL1.CPU5, \_SB.SYSM.APC0.CL1.CPU6, \_SB.SYSM.APC0.CL1.CPU7,
                \_SB.PEP0, \_SB.AMSS, \_SB.GPU0.MON0, \_SB.GPU0, \_SB.COEX, \_SB.PMBM})
            Method(_PSV) { Return (3780) }
            Method(_CRT) { Return (3880) }

            Name(_TC1, 4)

            Name(_TC2, 10)

            Name(_TSP, 10)

            Name(_TZP, 0)

			Method(_DEP) {
                Return (Package() {\_SB.PEP0})
            }
        }

