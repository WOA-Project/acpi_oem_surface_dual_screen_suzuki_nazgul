

          Device (TSC1)
          {
             Name (_HID, "STFT0001")
             Alias (\_SB.PSUB, _SUB)
             Name (_UID, 1)
             Name(_DEP, Package()
              {
                 \_SB.PEP0
             })

             Method (_CRS, 0x0, NotSerialized)
             {
                  Name (RBUF, ResourceTemplate ()
                  {
                      I2CSerialBus( 0x0049, ControllerInitiated, 100000, AddressingMode7Bit, "\\_SB.I2C5",,,,RawDataBuffer(){0x50, 0xC3, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00})
                      GpioInt(Level, ActiveLow, Exclusive, PullUp, 0, "\\_SB.GIO0", ,) {125}
                  })
                  Return (RBUF)
              }

              Name(PGID, Buffer(10) {"\\_SB.TSC1"})

            Name(DBUF, Buffer(DBFL) {})
            CreateByteField(DBUF, 0x0, STAT)

            CreateByteField(DBUF, 2, DVAL )
            CreateField(DBUF, 24, 160, DEID)

            Method (_S1D, 0) { Return (3) }
            Method (_S2D, 0) { Return (3) }
            Method (_S3D, 0) { Return (3) }

            Method(_PS0, 0x0, NotSerialized) {
                Store(Buffer(ESNL){}, DEID)
                Store(0, DVAL)
                Store(PGID, DEID)
                If(\_SB.ABD.AVBL)
                {
                     Store(DBUF, \_SB.PEP0.FLD0)
                }
            }

           Method(_PS3, 0x0, NotSerialized) {
                Store(Buffer(ESNL){}, DEID)
                Store(3, DVAL)
                Store(PGID, DEID)
                If(\_SB.ABD.AVBL)
                {
                     Store(DBUF, \_SB.PEP0.FLD0)
                }
            }
        }

