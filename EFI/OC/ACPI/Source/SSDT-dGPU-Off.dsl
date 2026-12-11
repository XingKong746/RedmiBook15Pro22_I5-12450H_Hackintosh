DefinitionBlock("", "SSDT", 2, "XK746", "dGpuOff", 1) {
	External (\_SB.PC00.PEG0.PEGP._OFF, MethodObj) // dGPU 关机方法
	Scope (\_SB) {
		Device (RMD1) {
			Name (_HID, "RMD10000") // _HID: Hardware ID
			Method (_STA, 0, NotSerialized) { // _STA: Status
				If (_OSI("Darwin")) {
					Return (0xF)
				}
				Return (0)
			}
			Method (_INI, 0, NotSerialized) { // _INI: Initialize
				If (_OSI("Darwin")) {
					// 关闭独显 (若存在)
					If (CondRefOf(\_SB.PC00.PEG0.PEGP._OFF)) {
						\_SB.PC00.PEG0.PEGP._OFF ()
					}
				}
			}
		}
	}
}
