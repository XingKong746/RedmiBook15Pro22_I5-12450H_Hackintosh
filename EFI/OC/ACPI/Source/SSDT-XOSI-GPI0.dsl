DefinitionBlock ("", "SSDT", 2, "XK746", "XosiGpi0", 1) {
	Method (XOSI, 1, NotSerialized) {
		Local0 = Package () {
			"Windows 2000",       // Windows 2000
			"Windows 2001",       // Windows XP
			"Windows 2001 SP1",   // Windows XP SP1
			"Windows 2001.1",     // Windows Server 2003
			"Windows 2001 SP2",   // Windows XP SP2
			"Windows 2001.1 SP1", // Windows Server 2003 SP1
			"Windows 2006",       // Windows Vista
			"Windows 2006 SP1",   // Windows Vista SP1
			"Windows 2006.1",     // Windows Server 2008
			"Windows 2009",       // Windows 7, Win Server 2008 R2
			"Windows 2012",       // Windows 8, Win Server 2012
			"Windows 2013",       // Windows 8.1
			"Windows 2015",       // Windows 10
			"Windows 2016",       // Windows 10, version 1607
			"Windows 2017",       // Windows 10, version 1703
			"Windows 2017.2",     // Windows 10, version 1709
			"Windows 2018",       // Windows 10, version 1803
			"Windows 2018.2",     // Windows 10, version 1809
			"Windows 2019",       // Windows 10, version 1903
			"Windows 2020",       // Windows 10, version 2004
			"Windows 2021",       // Windows 11
			"Windows 2022"        // Windows 11, version 22H2
		}

		If (_OSI ("Darwin")) {
			Return (Match (Local0, MEQ, Arg0, MTR, 0, 0) != Ones)
		}
		Return (_OSI (Arg0))
	}

	External (\_SB.GPI0, DeviceObj)
	External (\_SB.GPI0.XSTA, MethodObj) // 原 _STA (重命名后)
	Scope (\_SB.GPI0) {
		Method (_STA, 0, NotSerialized) {
			If (_OSI ("Darwin")) {
				Return (0xF)
			}
			Return (XSTA())
		}
	}
}
