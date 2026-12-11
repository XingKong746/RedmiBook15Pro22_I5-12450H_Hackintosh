DefinitionBlock ("", "SSDT", 2, "XK746", "EcUsbx", 1) {
	External (\_SB.PC00.LPCB, DeviceObj)

	// 1. 假 EC (AppleACPIEC 的挂载点)
	Scope (\_SB.PC00.LPCB) {
		Device (EC) {
			Name (_HID, "ACID0001")  // _HID: Hardware ID

			Method (_STA, 0, NotSerialized) { // _STA: Status
				If (_OSI ("Darwin")) {
					Return (0xF)
				}
				Return (0)
			}
		}
	}

	Scope (\_SB) {
		Device (USBX) {
			Name (_ADR, 0)  // _ADR: Address

			Method (_DSM, 4, NotSerialized) { // _DSM: Device-Specific Method
				If (!Arg2) {
					Return (Buffer (1) {
						3 // .
					})
				}

				Return (Package (8) {
					"kUSBSleepPowerSupply",       5100,
					"kUSBSleepPortCurrentLimit",  2100,
					"kUSBWakePowerSupply",        5100,
					"kUSBWakePortCurrentLimit",   2100
				})
			}

			Method (_STA, 0, NotSerialized) { // _STA: Status
				If (_OSI ("Darwin")) {
					Return (0xF)
				}
				Return (0)
			}
		}
	}
}
