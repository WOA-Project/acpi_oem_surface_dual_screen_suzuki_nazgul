Scope(\_SB.PEP0)
{
    Method(LMPM){
        return(NMPM)
    }

    Name( NMPM, package(){

            package(){
                "MPM_SCALAR_CONFIG",
                package(){

                    0x00778000,
                    0x00004000,

                    0x17911000,
                    0x00001000,

                    0x000001B8,
                    0x08,
                    0x2,
                }
            },

            package(){
                "MPM_INTERRUPT_CONFIG",
                package(){

		    package(){ 2, 216, 0, 1 },

                    package(){ 52, 275, 0, 1 },
                    package(){ 79, 379, 0, 3 },
                    package(){ 81, 379, 0, 3 },

                    package(){ 73, 157, 0, 1 },
                    package(){ 74, 158, 0, 1 },

                    package(){ 87, 358, 0, 4 },
                }
            },
        })
}
