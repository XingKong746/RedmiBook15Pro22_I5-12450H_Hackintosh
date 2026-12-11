DefinitionBlock ("", "SSDT", 2, "XK746", "AWAC", 1) {
	External (\STAS, IntObj)
	Scope (\_SB) {
		Method (_INI, 0, NotSerialized) { // _INI: Initialize
			If (_OSI ("Darwin")) {
				\STAS = 1
			}
		}
	}
}
