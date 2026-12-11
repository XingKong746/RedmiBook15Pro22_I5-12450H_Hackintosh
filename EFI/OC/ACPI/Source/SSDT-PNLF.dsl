DefinitionBlock ("", "SSDT", 2, "XK746", "PNLF", 1) {
	External (\_SB.PC00.GFX0, DeviceObj)

	Scope (\_SB.PC00.GFX0) {
		Device (PNLF) {
			Name (_HID, EisaId ("APP0002")) // _HID: Hardware ID
			Name (_CID, "backlight") // _CID: Compatible ID
			Name (_UID, 19) // _UID: Unique ID

			Method (_STA, 0, NotSerialized) { // _STA: Status
				If (_OSI ("Darwin")) {
					Return (11)
				}
				Return (0)
			}
		}
	}
}
