/*
 * SSDT-BAT
 * 修改 _BIX 的两个错误字段，再补上温度，其余全部保留固件逻辑。
 *     1. _BIX[5] DesignVoltage   0xFFFFFFFF  ->  15440 mV   修重启后电量乱跳
 *     2. _BIX[8] CycleCount      硬编码 0    ->  EC.BCYC    显示真实循环次数
 *     3. CBSS[0] Temperature     未提供      ->  EC.B1TP    显示真实温度
 */
DefinitionBlock ("", "SSDT", 2, "XK746", "BAT", 1) {
	// 路径固定为 \_SB.PC00.LPCB.H_EC（下文简称 H_EC），电池是 H_EC.BAT0
	External (\_SB.PC00.LPCB.H_EC, DeviceObj)
	External (\_SB.PC00.LPCB.H_EC.BAT0, DeviceObj)
	External (\_SB.PC00.LPCB.H_EC.BAT0._BIX, MethodObj)   // 固件原方法
	External (\_SB.PC00.LPCB.H_EC.BAT0.XBIX, MethodObj)   // 重命名后的原方法
	External (\_SB.PC00.LPCB.H_EC.ECRD, MethodObj)        // 固件 EC 读包装，内含 ECMT 锁 + ECAV 门控

	// EC RAM 字段（OperationRegion ECF2, ByteAcc）
	External (\_SB.PC00.LPCB.H_EC.BCYC, FieldUnitObj)     // 0x74, 16-bit 循环次数
	External (\_SB.PC00.LPCB.H_EC.B1TP, FieldUnitObj)     // 0x7A, 16-bit 温度, C*10+2731

	Scope (\_SB.PC00.LPCB.H_EC.BAT0) {
		If ((CondRefOf (XBIX) && !CondRefOf (_BIX))) {
			// [5] DesignVoltage (mV)   [8] CycleCount
			Method (_BIX, 0, Serialized) {
				CopyObject (XBIX (), Local0)
				Local0 [5] = 15440
				Local0 [8] = ECRD (RefOf (BCYC))
				Return (Local0)
			}

			Method (CBIS, 0, Serialized) { Return (Package (1) { 0x00010000 }) } // [0] Config = 1 << 16，只启用温度位
			Method (CBSS, 0, Serialized) { Return (Package (1) { B1TP }) } // [0] Temperature (C*10+2731)
		}
	}
}
