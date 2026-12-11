DefinitionBlock ("", "SSDT", 2, "XK746", "UsbReset", 1) {
	External (\_SB.PC00.TXHC.RHUB, DeviceObj)
	Scope (\_SB.PC00.TXHC.RHUB) {
		Method (_STA, 0, NotSerialized) { // _STA: Status
			If (_OSI ("Darwin")) {
				Return (0)
			}
			Return (0xF)
		}
	}

	External (\_SB.PC00.XHCI.RHUB, DeviceObj)
	Scope (\_SB.PC00.XHCI.RHUB) {
		Method (_STA, 0, NotSerialized) { // _STA: Status
			If (_OSI ("Darwin")) {
				Return (0)
			}
			Return (0xF)
		}
	}
}
