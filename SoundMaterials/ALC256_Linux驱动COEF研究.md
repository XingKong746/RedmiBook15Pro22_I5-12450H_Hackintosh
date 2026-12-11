# Linux 驱动对 ALC256 的 COEF 写入研究

来源：Linux 主线 `sound/hda/codecs/realtek/realtek.c`、`alc269.c`、`realtek.h`
（2026-12-06 从 raw.githubusercontent.com/torvalds/linux/master 下载，行号以该版本为准）。
所有 COEF 操作的节点都是 `0x20`，下文只写"索引 = 值"。

## 一、驱动初始化 ALC256 的顺序

1. `alc269_probe`（alc269.c）调用 `alc_pre_init`，即 `alc_fill_eapd_coef`（realtek.c:224）。
2. `alc_init`（realtek.c:765）依次调用 `init_hook`（ALC256 为 `alc256_init`）、
   `alc_auto_init_amp`，最后执行 fixup 的 `HDA_FIXUP_ACT_INIT`。
3. 所以 `alc_fixup_headset_mode` 的 INIT 动作最后执行，会覆盖前面写过的耳机相关系数。

## 二、每次初始化都会写的（与是否插耳机无关）

| 来源 | 位置 | 操作 | 作用（源码注释） |
|---|---|---|---|
| `alc_fill_eapd_coef` | realtek.c:277 | `0x10` 的 bit9 清 0 | EAPD 切换到 verb 控制 |
| `alc_fill_eapd_coef` | realtek.c:264 | `0x36` 的 bit13 清 0 | 同一 case 的 fallthrough 部分 |
| `alc256_init` | alc269.c:493 | `0x46` 的 bit13:12 清 0 | 3k 下拉控制（耳机口） |
| `alc256_init` | alc269.c:494 | `0x53[0x02]` bit15 先置 1 再清 0 | Clear bit |
| `alc256_init` | alc269.c:502 | `0x36 = 0x5757` | 把 1Ah 从 PC Beep 换成耳机麦克风，并关闭 1Ah 对输出的回环 |
| `alc256_init`（仅插着耳机时） | alc269.c:480 | 节点 0x57 的 COEF 0x04 低 3 位先写 1，延时后写 4 | 耳机放大器低功率→高功率 |

## 三、`alc_fixup_headset_mode` 对 ALC256 做了什么

入口 `alc_fixup_headset_mode`（realtek.c:2130）：
- PRE_PROBE：打开 `HDA_PINCFG_HEADSET_MIC | HDA_PINCFG_HEADPHONE_MIC` 解析标志。
- PROBE：登记 `alc_update_headset_mode` 为 automute/插拔回调。
- INIT：S3/S4 唤醒时清空当前模式，然后调用 `alc_update_headset_mode`。

`alc_update_headset_mode`（realtek.c:2035）按插孔状态选分支：

| 状态 | 函数 | ALC256 写入 |
|---|---|---|
| 拔出 | `alc_headset_mode_unplugged` | 先静音并关闭 0x21 的 Pin-ctls；`0x1b=0x0c4b`；`0x45=0xd089`；`0x06=0x6104`；节点 0x57 的 COEF 0x03=0x09a3；节点 0x57 的 COEF 0x05 bit14 清 0 |
| 类型未知时判断 | `alc_determine_headset_type` | `0x1b=0x0e4b`；`0x06=0x6104`；节点 0x57 的 COEF 0x03=0x09a3；`0x45=0xd089`；`0x49=0x0149`；延时 300ms 读 `0x46`，`(值&0x70)==0x70` 为 CTIA；否则写 `0x45=0xe089`，延时 100ms 再读一次；最后 节点 0x57 的 COEF 0x03=0x0da3，节点 0x57 的 COEF 0x05 bit14 清 0 |
| CTIA 耳麦 | `alc_headset_mode_ctia` | `0x45=0xd489`；`0x1b=0x0e6b`；然后 0x21 设输出并取消静音 |
| OMTP 耳麦 | `alc_headset_mode_omtp` | `0x45=0xe489`；`0x1b=0x0e6b`；同上 |
| 普通耳机 | `alc_headset_mode_default` | `0x1b=0x0e4b`；`0x45=0xc089`；延时 50ms；`0x45=0xc489`；节点 0x57 的 COEF 0x03=0x0da3；`0x49=0x0049`；节点 0x57 的 COEF 0x05 bit14 清 0；`0x06=0x6100`；0x21 输出并取消静音 |
| 仅麦克风 | `alc_headset_mode_mic_in` | `0x45=0xc489`；0x21 的 Pin-ctls 设 0；节点 0x57 的 COEF 0x05 bit14 置 1；节点 0x57 的 COEF 0x03=0x09a3；`0x06=0x6100`；麦克风脚设 VREF50 |

寄存器含义（源码注释）：
- `0x45`：复合插孔自动切换控制（UAJ），耳麦类型的核心。`0xd489`=CTIA，`0xe489`=OMTP。
- `0x1b`：LDO 和 MISC 控制。
- `0x49`：复合插孔 Vref 控制。
- `0x06`：MIC2 Vref 门控（`0x6104` 与耳机同步，`0x6100` 为正常）。
- `0x46`：类型检测读回。
- 节点 0x57 的 COEF 0x03、0x05：直驱耳机放大器控制。注意 0x57 是节点号，你的转储里没有这个节点。

## 四、`coef[0x10]` bit9 的所有出现位置

| 位置 | 场景 |
|---|---|
| realtek.c:277（`alc_fill_eapd_coef`） | ALC256 等多颗芯片，每次初始化都清除 |
| alc269.c:3700 `alc256_fixup_xiaomi_pro15_resume` | 小米 Pro 15（SSID 1d72:1905）。注释：S3 唤醒后该位被置 1，内置扬声器无声 |
| alc269.c:3683 `alc256_fixup_mic_no_presence_and_resume` | Clevo NJ51CU 的 ALC256，同样为了休眠唤醒后有声 |
| alc269.c:3626 `alc256_fixup_set_coef_defaults` | 把 `0x10=0x0020` 作为默认值写回（TongFang，见第五节） |

小米 Pro 15 这条与你的报告现象一致：该位会在休眠/跨系统后重新变成 1。
Linux 的做法是在每次初始化和唤醒时都清除。

## 五、其他同类"另一个系统改了系数、需要写回"的修复

| 函数（alc269.c） | 机型 | 写入 | 注释要点 |
|---|---|---|---|
| `alc256_fixup_set_coef_defaults`（3626） | TongFang PHxTxX1 | `0x10=0x0020`、`0x24=0`、`0x26=0`、`0x29=0x3000`、`0x37=0xfe05`、`0x45=0x5089` | 另一个系统设置的值冷启动后也可能保留；不写回则外接麦克风永远处于"已插入"，内置麦克风永远"未插入" |
| `alc256_fixup_asus_speaker_coefs`（3668） | ASUS PM3606CHA | `0x10=0x7f20`、`0x16=0x0c50`、`0x35=0x8d6a`、`0x37=0xfe06`、`0x57=0x7f7f`（节点 0x20 的系数 0x57，与"节点 0x57"不是一回事） | Windows 驱动设的值，默认值下扬声器无声；每次 INIT 都写 |
| `alc233_fixup_no_audio_jack`（3641） | ASRock NUC | `0x1a=0x9003`、`0x1b=0x0e2b`、`0x37=0xfe06`、`0x38=0x4981`、`0x45=0xd489`、`0x46=0x0074`、`0x49=0x0149` | 冷启动插孔输入输出检测不到；热重启后从别的系统带过来的值反而正常 |
| `alc255_set_default_jack_type`（2397） | ALC256 走 `alc256fw` | `0x1b=0x884b`→`0x45=0xd089`→`0x1b=0x084b`→`0x46=0x0004`→`0x1b=0x0c4b` | 把插孔类型设成默认（iPhone 型） |
| `ALC255_FIXUP_XIAOMI_HEADSET_MIC`（6558） | RedmiBook（1d72:1602）、RedmiBook Air（1d72:1947） | `0x45=0x5089` | 小米机型的耳麦修复，思路是把 `0x45` 的 bit 复位到默认 |
| `ALC294_FIXUP_ASUS_ALLY_VERBS`（6155 起） | ASUS ROG Ally | `0x45=0x5089`、`0x46=0x0004`、`0x47=0xa47a`、`0x49=0x0049` 等 | 同样是恢复 `0x45/0x46/0x49` 的默认 |

## 六、与你的 macOS 导出（coef_plugged_ctia.txt）的对照

| coef | macOS 当前值 | Linux 期望 | 是否一致 |
|---|---|---|---|
| `0x10` | `0x0020`（bit9=0） | bit9=0 | 一致 |
| `0x36` | `0x5757` | `0x5757` | 一致 |
| `0x46` | `0x00f4`（bit13:12=0） | bit13:12=0 | 一致 |
| `0x45` | `0xd489` | CTIA `0xd489` | 一致（已手动写入） |
| `0x1b` | `0x0e6b` | CTIA `0x0e6b` | 一致（已手动写入） |
| `0x49` | `0x0149` | `0x0149` 或 `0x0049` | 一致 |
| `0x37` | `0xfe05` | `0xfe05` | 一致 |
| `0x29` | `0x3000` | `0x3000` | 一致 |
| `0x24`、`0x26` | `0` | `0` | 一致 |
| `0x06` | `0x6224` | `0x6104` 或 `0x6100` | **不一致** |

`0x06` 的低 12 位是 `0x224`，而 Linux 只写过 `0x104`/`0x100`（高位 `0x6` 相同）。
差异在 bit5 和 bit8 以下的位。该系数是 MIC2 Vref 门控，你现在麦克风有信号，
所以这个差异暂时不影响使用，但它是唯一与 Linux 写入值对不上的项，值得留意。

## 七、关于 `0x45` 写入前的 `0xd089`

报告里写入前的 `0x45=0xd089`，在 Linux 里是"拔出/类型检测"阶段使用的值，
既不是 CTIA（`0xd489`）也不是 OMTP（`0xe489`）。
所以更准确的说法是：macOS 没有执行 Linux 驱动里的"检测并写入耳机类型"这一步，
寄存器停在未设类型状态，而不是"默认按 OMTP 检测"。

## 八、内核里没有你这台机器的条目

`1d72:2111` 在 `alc269.c` 的 quirk 表里没有条目（已全文搜索）。
同厂商 `1d72` 有 6 条：`1602`、`1701`、`1901`、`1905`、`1945`、`1947`。
你在 Linux 上用 `hda_model=headset-mode` 能工作，说明通用的 `alc_fixup_headset_mode`
对你的硬件已足够；`dell-headset-multi` 额外覆盖了 `0x19`/`0x1a` 的 Pin Default，
在这台机器上不是必需的。

## 九、尚未验证的部分

- 以上读的是最新主线源码。你的内核是 7.0.0-30，细节可能有差异。
- 没有在这台机器上抓取 Linux 驱动实际发出的 verb 序列，下面这个 Linux 里的实验可以补上：
  开启 `snd_hda_codec` 的 `dump_coef=1` 并读 `/proc/asound/card0/codec#0` 的 COEF 列表，
  在插拔耳机前后各取一次，可以得到 Linux 实际生效的值，与 macOS 的 91 项逐项对比。
- macOS 里这些值是否会被 AppleHDA 在插拔或唤醒后改写，需要重启、拔插、睡眠唤醒后各回读一次才能确认。

---

# 补充：COEF 之外的显式设置（第二轮）

数据来源：同一份主线源码，另加 `generic.c`、`jack.c`；以及你机器在 Linux 下
拔出/插入两份实测转储（`linux_coef/codec0_unplugged.txt`、`codec0_plugged.txt`）。

## 十、Linux 拔出→插入，全部 91 个 COEF 里只有 3 项变化

| 系数 | 拔出 | 插入 |
|---|---|---|
| `0x1b` | `0x0c4b` | `0x0e6b` |
| `0x45` | `0xd089` | `0xd489` |
| `0x46` | `0x00b4` | `0x00f4`（硬件读回，驱动没写） |

Linux 插入状态与你的 macOS 插入状态（已手写 CTIA）相比，91 项里只有 `0x06` 不同
（Linux `0x6104`，macOS `0x6224`）。

## 十一、非 COEF 的显式设置（逐项对你的硬件取值）

### 1. Pin 控制（Pin-ctls，verb 0x707）

| 节点 | Linux 插入后 | 说明 |
|---|---|---|
| `0x14` 喇叭 | `0x40`（OUT） | 插耳机后只静音（amp `0x80`），不关 Pin |
| `0x19` 耳机麦克风 | `0x24`（IN + VREF80） | 拔出和插入都是 `0x24` |
| `0x21` 耳机输出 | `0xc0`（OUT + HP） | 拔出和插入都是 `0xc0` |
| `0x1b` | `0x20`（IN，VREF HIZ） | 未使用 |

macOS 里 `0x19` 回读为 `0x22`，Linux 是 `0x24`。差异是 VREF 编码：
`0x22` 的低 3 位是 `010`（接地，0 V），`0x24` 是 `100`（80%）。
这条可能比 `coef[0x06]` 更直接影响麦克风偏置。

### 2. Unsolicited（插拔事件，verb 0x708）

`0x19` tag=2、`0x21` tag=1，均 enabled=1。由 `snd_hda_jack_detect_enable_callback_mst`
写入 `AC_USRSP_EN | tag`（jack.c:365）。macOS 不靠这个机制，不必对应。

### 3. 放大器静音（verb 0x3xx，Amp-Out）

插耳机：`0x14` 的 amp 变 `0x80`（静音），`0x21` 变 `0x00`（不静音）。
拔出相反。这是 automute，不是 COEF。

### 4. EAPD（verb 0x70c）

`0x14`、`0x1b`、`0x21` 的 EAPD 都是 `0x2`。`alc_auto_setup_eapd`（realtek.c:353）
对 `0x0f 0x10 0x14 0x15 0x17` 写 `on?2:0`；你的 `0x21` 的 EAPD 来自 `alc_hp_enable_unmute`
之外的路径，我没有逐条追到。

### 5. `alc_spec` 里的变量，对你这台机器的取值

| 变量 | 值 | 依据 |
|---|---|---|
| `gen.shared_mic_vref_pin` | `0x18` | alc269_probe 无条件设置 |
| `codec->power_save_node` | `0` | alc269_probe |
| `spec->en_3kpull_low` | `true` | ALC256 保持默认；仅 ALC236(非 AMD) 与 ALC257 设为 false |
| `spec->gen.mixer_nid` | `0` | ALC256 无回环通路 |
| `spec->init_hook` / `shutup` | `alc256_init` / `alc256_shutup` | alc269_probe |
| `spec->ultra_low_power` | 默认 false | 只有特定 quirk 才设 true，你的机型没有 |
| `parse_flags` | `HEADSET_MIC \| HEADPHONE_MIC` | headset-mode 的 PRE_PROBE 设置 |
| `spec->init_amp` | `ALC_INIT_DEFAULT` | 见下一条 |
| GPIO | `io=3`，全部 enable=0 | 你的转储，驱动没有对 GPIO 写入 |

### 6. SKU / 子系统 ID 校验（你这台机器的结果）

- `codec subsystem_id = 0x1d722111`，低 16 位 `0x2111` 等于 PCI 的 subsystem_device `0x2111`，
  所以不走"BIOS 子系统 ID 有效"的 `do_sku` 分支。
- 回退去读 `0x1d` 的 Pin Default：`0x40000000`，bit0=0，判定 `SKU not ready`
  （内核日志 `ALC256: SKU not ready 0x40000000` 与此一致）。
- 结果：`alc_subsystem_id` 返回 0，`init_amp` 被设为 `ALC_INIT_DEFAULT`。
  但 `ALC_INIT_DEFAULT` 在 `alc_auto_init_amp` 里只对 0260/0880/0882/0883/0885/0888
  有额外 COEF 写入，ALC256 没有。所以这条对你没有实际写寄存器的后果。
- 这也意味着驱动没有靠 SKU 启用 GPIO 外部功放控制。

### 7. 休眠/关机路径（`alc256_shutup`，alc269.c:505）

关机时写 节点 0x57 的 COEF 0x04 低 3 位为 1；`en_3kpull_low` 为真时把 `0x46` 的 bit13:12 置 3
（3k 下拉，需在关 Pin 之前）；插着耳机则先静音 `0x21`、再关 Pin-ctls。
这是 Linux 关机/休眠时才做的，和 macOS 的启动状态无直接关系，
但解释了为什么另一个系统关机后寄存器会留下特定状态。

## 十二、对 macOS 的参考价值（按我的判断排序）

1. **`0x19` 的 Pin-ctls：Linux `0x24`，macOS `0x22`**，这是 VREF 编码不同，值得对比。
   macOS 里用 `alc-verb -d 0 0x19 SET_PIN_WIDGET_CONTROL 0x24` 写入，再测电平和底噪。
2. **`coef[0x06]`：`0x6104` vs `0x6224`**，Linux 插拔前后都不变，同样可以实验。
3. **`coef[0x10]` bit9**：Linux 每次初始化清除；小米同系列机型有专门 quirk。
4. 其他 COEF（`0x36`、`0x46`、`0x49`、`0x37` 等）macOS 与 Linux 一致，无需处理。

## 十三、仍未验证

- 以上设置在 macOS 里是否被 AppleHDA 之后改写，要重启/拔插/唤醒后回读才能确认。
- 我没有逐条追踪 `0x21` 的 EAPD 在 Linux 里具体由哪一行写入。
- 没有 Windows 驱动的资料，不能判断 Windows 会写哪些值。
