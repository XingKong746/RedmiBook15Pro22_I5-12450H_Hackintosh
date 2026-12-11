DefinitionBlock ("", "SSDT", 2, "XK746", "CpuPlugA", 1) {
	External (\_SB, DeviceObj)
	Scope (\_SB) {
		Processor (CP00, 0, 0x00000510, 6) { // \_SB.PR00
			Name (_HID, "ACPI0007" /* Processor Device */)  // _HID: Hardware ID
			Name (_UID, 0)    // _CID: Compatible ID

			Method (_STA, 0, NotSerialized) { // _STA: Status
				If (_OSI ("Darwin")) {
					Return (0xF)
				}
				Return (0)
			}

			Method (_DSM, 4, NotSerialized) { // _DSM: Device-Specific Method
				If (!Arg2) {
					Return (Buffer (1) {
						3 // .
					})
				}
				Return (Package (2) {
					"plugin-type", 1
				})
			}
		}
		Processor (CP01, 1, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 1) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP02, 2, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 2) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP03, 3, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 3) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP04, 4, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 4) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP05, 5, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 5) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP06, 6, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 6) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP07, 7, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 7) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP08, 8, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 8) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP09, 9, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 9) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP10, 10, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 10) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP11, 11, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 11) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP12, 12, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 12) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP13, 13, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 13) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP14, 14, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 14) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP15, 15, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 15) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP16, 16, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 16) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP17, 17, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 17) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP18, 18, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 18) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP19, 19, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 19) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP20, 20, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 20) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP21, 21, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 21) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP22, 22, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 22) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP23, 23, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 23) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP24, 24, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 24) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP25, 25, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 25) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP26, 26, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 26) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP27, 27, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 27) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP28, 28, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 28) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP29, 29, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 29) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP30, 30, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 30) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP31, 31, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 31) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP32, 32, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 32) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP33, 33, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 33) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP34, 34, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 34) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP35, 35, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 35) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP36, 36, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 36) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP37, 37, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 37) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP38, 38, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 38) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP39, 39, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 39) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP40, 40, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 40) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP41, 41, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 41) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP42, 42, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 42) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP43, 43, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 43) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP44, 44, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 44) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP45, 45, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 45) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP46, 46, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 46) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP47, 47, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 47) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP48, 48, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 48) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP49, 49, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 49) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP50, 50, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 50) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP51, 51, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 51) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP52, 52, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 52) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP53, 53, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 53) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP54, 54, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 54) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP55, 55, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 55) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP56, 56, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 56) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP57, 57, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 57) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP58, 58, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 58) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP59, 59, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 59) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP60, 60, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 60) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP61, 61, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 61) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP62, 62, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 62) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
		Processor (CP63, 63, 0x00000510, 6) { Name (_HID, "ACPI0007") Name (_UID, 63) Method (_STA, 0, NotSerialized) { If (_OSI ("Darwin")) { Return (0xF) } Return (0) } }
	}
}
