
Device (SYSM) {
        Name (_HID, "ACPI0010")
        Name (_UID, 0x100000)

Device (APC0) {
        Name (_HID, "ACPI0010")
        Name (_UID, 0x100)

		Name (_LPI, Package() {
					0,
					0x2000000,
					3,

					Package () {
						3000,
						1100,
						1,
						0,
						0,
						0,
						0x400,
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"CCI.E3"
					},

					Package () {
						3500,
						1150,
						1,
						0,
						0,
						0,
						0x500,
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"CCI.E3+RPM"
					},

					Package () {
						33000,
						500,
						1,
						0x20,
						0,
						0,
						0x300,
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"platform.xo"
					},

			})

		Device (CL0) {
			Name (_HID, "ACPI0010")
			Name (_UID, 0x10)
			Name (_LPI, Package() {
				0,
				0x1000000,
				3,

				Package () {
					300,
					130,
					0,
					0,
					0,
					0,
                    0x20,
					ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
					ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
					"L2_Silver.D2d"
				},

				Package () {
					350,
					150,
					0,
					0,
					0,
					0,
                    0x30,
					ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
					ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
					"L2_Silver.D2e"
				},

				Package () {
					6400,
					900,
					1,
					0,
					0,
					3,
                    0x40,
					ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
					ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
					"L2_Silver.D4"
				}
			})

			Device (CPU0)
			{
				Name (_HID, "ACPI0007")
				Name (_UID, 0x0)
				Method(_STA){ Return (0xF) }

				Name (_LPI, Package() {
					0,
					0,
					4,

					Package () {
						0,
						0,
						1,
						0,
						0,
						0,

						ResourceTemplate(){Register(FFixedHW, 0x20, 0, 0x00000000FFFFFFFF, 3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoSilver0.C1"
					},

					Package () {
						400,
						100,
						0,
						0,
						0,
						0,

						ResourceTemplate(){Register(FFixedHW, 0x20, 0, 0x0000000000000002, 3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoSilver0.C2d"
					},

					Package () {
						450,
						300,
						1,
						1,
						0,
						3,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0,0x0000000040000003,3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoSilver0.C3"
					},

					Package () {
						450,
						300,
						0,
						1,
						0,
						3,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0,0x0000000040000004,3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoSilver0.C3_NI"
					},
				})
			}

			Device (CPU1)
			{
				Name (_HID, "ACPI0007")
				Name (_UID, 0x1)
				Method(_STA){ Return (0xF) }

				Name (_LPI, Package() {
					0,
					0,
					4,

					Package () {
						0,
						0,
						1,
						0,
						0,
						0,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0, 0x00000000FFFFFFFF, 4)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoSilver1.C1"
					},

					Package () {
						400,
						100,
						0,
						0,
						0,
						0,

						ResourceTemplate(){Register(FFixedHW, 0x20, 0, 0x0000000000000002, 3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoSilver1.C2d"
					},

					Package () {
						450,
						300,
						1,
						1,
						0,
						3,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0,0x0000000040000003,3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoSilver1.C3"
					},

					Package () {
						450,
						300,
						0,
						1,
						0,
						3,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0,0x0000000040000004,3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoSilver1.C3_NI"
					},
				})
			}
			Device (CPU2)
			{
				Name (_HID, "ACPI0007")
				Name (_UID, 0x2)
				Method(_STA){ Return (0xF) }

				Name (_LPI, Package() {
					0,
					0,
					4,

					Package () {
						0,
						0,
						1,
						0,
						0,
						0,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0, 0x00000000FFFFFFFF, 4)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoSilver2.C1"
					},

					Package () {
						400,
						100,
						0,
						0,
						0,
						0,

						ResourceTemplate(){Register(FFixedHW, 0x20, 0, 0x0000000000000002, 3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoSilver2.C2d"
					},

					Package () {
						450,
						300,
						1,
						1,
						0,
						3,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0,0x0000000040000003,3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoSilver2.C3"
					},

					Package () {
						450,
						300,
						0,
						1,
						0,
						3,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0,0x0000000040000004,3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoSilver2.C3_NI"
					},
				})
			}

			Device (CPU3)
			{
				Name (_HID, "ACPI0007")
				Name (_UID, 0x3)
				Method(_STA){ Return (0xF) }

				Name (_LPI, Package() {
					0,
					0,
					4,

					Package () {
						0,
						0,
						1,
						0,
						0,
						0,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0, 0x00000000FFFFFFFF, 4)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoSilver3.C1"
					},

					Package () {
						400,
						100,
						0,
						0,
						0,
						0,

						ResourceTemplate(){Register(FFixedHW, 0x20, 0, 0x0000000000000002, 3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoSilver3.C2d"
					},

					Package () {
						450,
						300,
						1,
						1,
						0,
						3,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0,0x0000000040000003,3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoSilver3.C3"
					},

					Package () {
						450,
						300,
						0,
						1,
						0,
						3,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0,0x0000000040000004,3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoSilver3.C3_NI"
					},
				})
			}

		}

		Device (CL1) {
			Name (_HID, "ACPI0010")
			Name (_UID, 0x20)
			Name (_LPI, Package() {
				0,
				0x1000000,
				3,

				Package () {
					900,
					200,
					0,
					0,
					0,
					0,
                    0x20,
					ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
					ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
					"L2_Gold.D2d"
				},

				Package () {
					1000,
					400,
					0,
					0,
					0,
					0,
                    0x30,
					ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
					ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
					"L2_Gold.D2e"
				},

				Package () {
					6000,
					1200,
					1,
					0,
					0,
					3,
                    0x40,
					ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
					ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
					"L2_Gold.D4"
				},

			})

			Device (CPU4)
			{
				Name (_HID, "ACPI0007")
				Name (_UID, 0x4)
				Method(_STA){ Return (0xF) }

				Name (_LPI, Package() {
					0,
					0,
					4,

					Package () {
						0,
						0,
						1,
						0,
						0,
						0,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0, 0x00000000FFFFFFFF, 4)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoGold0.C1"
					},

					Package () {
						600,
						80,
						0,
						0,
						0,
						0,

						ResourceTemplate(){Register(FFixedHW, 0x20, 0, 0x0000000000000002, 3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoGold0.C2d"
					},

					Package () {
						7000,
						90,
						1,
						1,
						0,
						3,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0,0x0000000040000003,3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoGold0.C3"
					},

					Package () {
						7000,
						90,
						0,
						1,
						0,
						3,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0,0x0000000040000004,3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoGold0.C3_NI"
					},
				})
			}

			Device (CPU5)
			{
				Name (_HID, "ACPI0007")
				Name (_UID, 0x5)
				Method(_STA){ Return (0xF) }

				Name (_LPI, Package() {
					0,
					0,
					4,

					Package () {
						0,
						0,
						1,
						0,
						0,
						0,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0, 0x00000000FFFFFFFF, 4)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoGold1.C1"
					},

					Package () {
						600,
						80,
						0,
						0,
						0,
						0,

						ResourceTemplate(){Register(FFixedHW, 0x20, 0, 0x0000000000000002, 3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoGold1.C2d"
					},

					Package () {
						7000,
						90,
						1,
						1,
						0,
						3,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0,0x0000000040000003,3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoGold1.C3"
					},

					Package () {
						7000,
						90,
						0,
						1,
						0,
						3,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0,0x0000000040000004,3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoGold1.C3_NI"
					},
				})
			}

			Device (CPU6)
			{
				Name (_HID, "ACPI0007")
				Name (_UID, 0x6)
				Method(_STA){ Return (0xF) }

				Name (_LPI, Package() {
					0,
					0,
					4,

					Package () {
						0,
						0,
						1,
						0,
						0,
						0,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0, 0x00000000FFFFFFFF, 4)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoGold2.C1"
					},

					Package () {
						600,
						80,
						0,
						0,
						0,
						0,

						ResourceTemplate(){Register(FFixedHW, 0x20, 0, 0x0000000000000002, 3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoGold2.C2d"
					},

					Package () {
						7000,
						90,
						1,
						1,
						0,
						3,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0,0x0000000040000003,3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoGold2.C3"
					},

					Package () {
						7000,
						90,
						0,
						1,
						0,
						3,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0,0x0000000040000004,3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoGold2.C3_NI"
					},
				})
			}

			Device (CPU7)
			{
				Name (_HID, "ACPI0007")
				Name (_UID, 0x7)
				Method(_STA){ Return (0xF) }

				Name (_LPI, Package() {
					0,
					0,
					4,

					Package () {
						0,
						0,
						1,
						0,
						0,
						0,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0, 0x00000000FFFFFFFF, 4)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoGold3.C1"
					},

					Package () {
						600,
						80,
						0,
						0,
						0,
						0,

						ResourceTemplate(){Register(FFixedHW, 0x20, 0, 0x0000000000000002, 3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoGold3.C2d"
					},

					Package () {
						7000,
						90,
						1,
						1,
						0,
						3,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0,0x0000000040000003,3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoGold3.C3"
					},

					Package () {
						7000,
						90,
						0,
						1,
						0,
						3,
						ResourceTemplate(){Register(FFixedHW, 0x20, 0,0x0000000040000004,3)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						ResourceTemplate(){Register(SystemMemory,0,0,0,0)},
						"KryoGold3.C3_NI"
					},
				})
			}
		}

}

} 