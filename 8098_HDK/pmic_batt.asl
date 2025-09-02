

Include("cust_pmic_batt.asl")

    Device (PEIC)
    {
        Name (_HID, "QCOM00D8")
		Alias(\_SB.PSUB, _SUB)
            Method (_CRS, 0x0, NotSerialized) {
                Name (RBUF, ResourceTemplate () {

                    I2CSerialBus( 0x08, , 400000,AddressingMode7Bit, "\\_SB.I2C7",,,,)
                })
                Return (RBUF)
            }
            Method (PMCF) {
                Name (CFG0,
                Package(){

                0,
                2,
                })
                Return (CFG0)
            }
    }

        Device (PMBT) {
         Name (_HID, "QCOM0061")
		 Alias(\_SB.PSUB, _SUB)
              Name (_DEP, Package(0x3) {
                     \_SB_.PMIC,
                     \_SB_.ADC1,
                     \_SB_.PEIC
              })
         Method (_CRS, 0x0, NotSerialized) {
         Name (RBUF, ResourceTemplate ()
         {

            GpioInt(Edge, ActiveHigh, Shared, PullUp, 0, "\\_SB.PM02",,,,) {0x209}

            GpioInt(Edge, ActiveHigh, Exclusive, PullUp, 0, "\\_SB.PM02",,,,) {0x20B}

	        GpioInt(Edge, ActiveHigh, Exclusive, PullUp, 0, "\\_SB.PM02",,,,) {0x85}
			GpioInt(Edge, ActiveHigh, Shared, PullUp, 0, "\\_SB.PM02",,,,) {0x90}

         })
         Return (RBUF)
         }

		Method (BMNR) {
			Name (CFG0,
			Package(){
			1,
			0,
			1,
			0,
			"CUST_PMIC"
			})
            Store(CUST, Index(CFG0, 4))
			Return (CFG0)
		}

		Method (BTIM) {
			Name (CFG0,
			Package(){
			30000,
			10000,
			300000,
			120000,
			0,
			0,
			28080000,
			0,
			})
			Return (CFG0)
		}

		Method (BBAT) {
			Name (CFG0,
			Package(){
			1,
			0x4C494F4E,
			0xFFFFFFFF,
			0xFFFFFFFF,
			0xFFFFFFFF,
			0xFFFFFFFF,
			"QCOMBATT01",
			"Qualcomm",
			"QCOMBAT01_07012011",
			"07012011",
			19,
			04,
			2014
			})

			Multiply(PCT1,BFCC,Local0)
			Divide(Local0, 100, Local1, Local2)

			Multiply(PCT2,BFCC,Local0)
			Divide(Local0, 100, Local1, Local3)
			Store(BFCC, Index(CFG0, 2))
			Store(BFCC, Index(CFG0, 3))
			Store(Local2, Index(CFG0, 4))
			Store(Local3, Index(CFG0, 5))
			Return (CFG0)
		}

		Method (BPCH) {
			Name (CFG0,
			Package(){
			3000,
			3000,
			1500
			})
			Return (CFG0)
		}

		Method (BFCH) {
			Name (CFG0,
			Package(){
			1,
			5,
			5000,
			900,
			})
			Return (CFG0)
		}

		Method (BCCC) {
			Name (CFG0,
			Package(){
			1,
			0,
			0
			})
			Return (CFG0)
		}

		Method (BRCH) {
			Name (CFG0,
			Package(){
			100,
			0
			})
			Return (CFG0)
		}

		Method (_BQI) {
			Name (CFG0,
			Package(){
			0,
			})
			Return (CFG0)
		}

		Method (BIRQ) {
			Name (CFG0,
			Package(){

        "VbatLow",

        "BattMissing",

        "FvCal",
		"JeitaLimit"
			})
			Return (CFG0)
		}

		Method (BPLT) {
			Name (CFG0,
			Package(){
			1024,
			0xFFFFFFFF,
			0xFFFFFFFF,
			0xFFFFFFFF,
			0xFFFFFFFF,
			1,
			50,
			50,
			5000,
			8,
			1,
			80,
			0xFFFFFFEC,
			72,
			100,
			30,
			5,
			6,
			500,
			126,
			400,
			0xFFFFFFFF,
			750,
			1,
			0,
	        50,
            10,
            1,
            0xFFFFFFEC,
            10,
            10,
            10,
            10,
			1,
			150,
			100,
			5,
			10,
			0x02,
			0x33,
			0x02,
			0x0A,
			0,
			1,
			70,
			50,
			60
			})
			Store(VNOM, Index(CFG0, 1))
			Store(VLOW, Index(CFG0, 2))
			Store(EMPT, Index(CFG0, 3))
			Store(DCMA, Index(CFG0, 4))
			Store(BOCP, Index(CFG0, 21))
			Store(IFGD, Index(CFG0, 25))
			Store(VFGD, Index(CFG0, 26))
			Return (CFG0)
		}

		Method (BPTM) {
			Name (CFG0,
			Package(){
			15000,
			0,
			})
			Return (CFG0)
		}

		Name (BCT1, Package(){
            4350,
            2100,
            0,
            10,
            45,
            55,
            105,
            0,

            0,
            1000,

        })

		Method (BJTA) {
			Name (CFG0,
			Package(){
			2,
			2,
            Package(0xa){0,0,0,0,0,0,0,0,0,0}

            })

			Store(VDD1, Index(\_SB_.PMBT.BCT1, 0))
			Store(FCC1, Index(\_SB_.PMBT.BCT1, 1))
			Store(HCLI, Index(\_SB_.PMBT.BCT1, 2))
			Store(SCLI, Index(\_SB_.PMBT.BCT1, 3))
			Store(SHLI, Index(\_SB_.PMBT.BCT1, 4))
			Store(HHLI, Index(\_SB_.PMBT.BCT1, 5))
			Store(FVC1, Index(\_SB_.PMBT.BCT1, 6))
			Store(CCC1, Index(\_SB_.PMBT.BCT1, 9))

            Store(\_SB_.PMBT.BCT1, Index(CFG0, 2))
			Return (CFG0)
		}

        Method (BAT1)
        {
			Name (CFG0,
            Package(){
                0,
                0xFFFFFFEC,
                65,
                Package(4){0,0,0,0},
                Package(0xa){0,0,0,0,0,0,0,0,0,0}

            })

            Store(\_SB_.PMBT.BCT1, Index(CFG0, 4))

            Return (CFG0)
        }

		Method (BEHC)
		{

			Name (CFG0,
			Package(){
        1,
        0x8,
        0x1,
        0x0,
        0x0,
        0x2,
        0x2,
        0x4
			})
			Return (CFG0)
		}

		Method (CTMC)
		{
			Name (CFG0,
				Package(){
					2000,
					14000,
					0xFFFFFFFF,
					0xFFFFFFFF,
					240000,
					450000,
					1,
			})
			    Store(RID2, Index(CFG0, 2))
			    Store(RID3, Index(CFG0, 3))
			Return (CFG0)
		}

        Method (BMPC) {
            Name (CFG0,
            Package(){
                0,
                0,
                7000,

                1000,
                50,
                60,
                500,
		        90,
                0,
                70,
                0,
                Package(0x4)
                {
                    5,
                    5,
                    120,
                    5,
                }
            })
            Return (CFG0)
        }
    }

       Device (PMBM) {
           Name (_HID, "QCOM0060")
		   Alias(\_SB.PSUB, _SUB)
           Name (_DEP, Package(0x1)
           {
              \_SB_.PMBT
           })

           Method (_CRS, 0x0, NotSerialized) {
              Name (RBUF, ResourceTemplate () {
              })
              Return (RBUF)
           }
       }

Device (BCL1) {
    Name (_HID, "QCOM00DB")
	Alias(\_SB.PSUB, _SUB)
    Name (_DEP, Package(0x1)
    {
       \_SB_.PMIC
    })

    Method (_CRS, 0x0, NotSerialized) {
       Name (RBUF, ResourceTemplate () {
            GpioInt(Edge, ActiveHigh, Shared, PullUp, 0, "\\_SB.PM01",,,,) {0x1E8}
            GpioInt(Edge, ActiveHigh, Shared, PullUp, 0, "\\_SB.PM01",,,,) {0x1E9}
            GpioInt(Edge, ActiveHigh, Shared, PullUp, 0, "\\_SB.PM01",,,,) {0x1EA}
            GpioInt(Edge, ActiveHigh, Shared, PullUp, 0, "\\_SB.PM01",,,,) {0x1EB}
            GpioInt(Edge, ActiveHigh, Shared, PullUp, 0, "\\_SB.PM01",,,,) {0x1EC}

			GpioInt(Edge, ActiveHigh, Shared, PullUp, 0, "\\_SB.PM01",,,,) {0x1F3}
			GpioInt(Edge, ActiveHigh, Shared, PullUp, 0, "\\_SB.PM02",,,,) {0x210}
			GpioInt(Edge, ActiveHigh, Shared, PullUp, 0, "\\_SB.PM02",,,,) {0x211}
			GpioInt(Edge, ActiveHigh, Shared, PullUp, 0, "\\_SB.PM02",,,,) {0x213}
			GpioInt(Edge, ActiveHigh, Shared, PullUp, 0, "\\_SB.PM02",,,,) {0x214}
			GpioInt(Edge, ActiveHigh, Shared, PullUp, 0, "\\_SB.PM02",,,,) {0x204}
			GpioInt(Edge, ActiveHigh, Shared, PullUp, 0, "\\_SB.PM02",,,,) {0x206}
			GpioInt(Edge, ActiveBoth, Shared, PullUp, 0, "\\_SB.PM02",,,,RawDataBuffer(){0x08}) {0x218}
			GpioInt(Edge, ActiveBoth, Shared, PullUp, 0, "\\_SB.PM02",,,,RawDataBuffer(){0x08}) {0x219}
			GpioInt(Edge, ActiveBoth, Shared, PullUp, 0, "\\_SB.PM02",,,,RawDataBuffer(){0x08}) {0x21A}

       })
       Return (RBUF)
    }

		Method (BCLS) {
			Name (CFG0,
			Package(){
			3,
			7,
			5000,
			80,
			90,
			3200,
			2600,
			3200,
			2750,
			2500,
			10,
            1,
            2000,
            14000
			})
			Return (CFG0)
		}

		Method (BCLQ) {
			Name (CFG0,
			Package(){
        "VCOMP_LOW0",
        "VCOMP_LOW1",
        "VCOMP_LOW2",
        "VCOMP_HI",
        "SYS_OK",

		  "BAN_ALARM",
        "IBATT_HI",
        "IBATT_THI",
        "VBATT_LOW",
		"VBATT_TLOW",
		"MSOC_LOW",
		"MSOC_HI",
		"LMH_LVL0",
		"LMH_LVL1",
		"LMH_LVL2",
			})
			Return (CFG0)
		}
}

  Device(PTCC)
  {
    Name (_HID, "QCOM00EB")
	Alias(\_SB.PSUB, _SUB)
    Name (_DEP, Package(0x1) {\_SB_.PMIC})
    Method (_CRS, 0x0, NotSerialized) {
      Name (RBUF, ResourceTemplate () {
        GpioInt(Edge, ActiveHigh, SharedAndWake, PullNone, 0, "\\_SB.PM02",,,,) {0x9F}
        GpioInt(Edge, ActiveHigh, SharedAndWake, PullNone, 0, "\\_SB.PM02",,,,) {0xBE}
        GpioInt(Edge, ActiveHigh, SharedAndWake, PullNone, 0, "\\_SB.PM02",,,,) {0xBD}
        GpioInt(Edge, ActiveHigh, SharedAndWake, PullNone, 0, "\\_SB.PM02",,,,) {0xBC}
        GpioInt(Edge, ActiveHigh, SharedAndWake, PullNone, 0, "\\_SB.PM02",,,,) {0xBB}
        GpioInt(Edge, ActiveHigh, SharedAndWake, PullNone, 0, "\\_SB.PM02",,,,) {0xBA}
        GpioInt(Edge, ActiveHigh, SharedAndWake, PullNone, 0, "\\_SB.PM02",,,,) {0xB9}
        GpioInt(Edge, ActiveHigh, SharedAndWake, PullNone, 0, "\\_SB.PM02",,,,) {0xB8}
	    GpioInt(Edge, ActiveHigh, Exclusive, PullUp, 0, "\\_SB.PM02",,,,) {0x089}
		GpioInt(Edge, ActiveBoth, Exclusive, PullUp, 0, "\\_SB.PM02",,,,) {0xB7}
		GpioInt(Edge, ActiveHigh, Exclusive, PullUp, 0, "\\_SB.PM02",,,,) {0x9B}
      })
      Return (RBUF)
    }
    Method (PIEN) {
      Name (CFG0,
      Package(){
        "CCStChg",
        "MsgRxDiscd",
        "MsgTxDiscd",
        "MsgTxFailed",
        "MsgRecv",
        "MsgSent",
        "SgnlRecv",
        "SgnlSent",
	    "OtgOc",
		"SwtchInt",
		"UsbOvInt",
      })
      Return (CFG0)
    }
  }
