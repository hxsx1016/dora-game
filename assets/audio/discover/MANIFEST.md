# `assets/audio/discover/` 六处诗意可选发现专属音效清册（`audio-pro-overhaul`）
> 发行包内本目录音频统一转码为 OGG Vorbis（48 kHz 立体声，quality 6）；本文件保留原始制作与母带说明。


本目录存放 **6 份** 对应全流程 6 处可选见闻收集（`OPT_PINWHEEL` / `OPT_SHADOWDISC` / `OPT_SHELL_CHIME` / `OPT_NEEDLEBOX` / `OPT_HOLLOW_LEAVES` / `OPT_LANTERN_STEADY`）的专属物象音效，全部为 **48 kHz / Stereo / 16-bit PCM WAV**（纯 Python 物理声学建模，CC BY 4.0 原创）。由 `Script/watch/fe/ui/narrative.ts` 在玩家触发对应可选发现时经 `AudioDirector.playDiscoveryCue()` 实时播放。

| 文件名 | 对应发现 ID | 时长 | 物象声景设计 |
| --- | --- | --- | --- |
| `opt_pinwheel.ogg` | `OPT_PINWHEEL` | 1.38s | 巷壁旧纸风车被夜风吹转再渐停（16Hz→3.5Hz 纸片扑动）+ 怀旧单音古琴泛音 |
| `opt_shadowdisc.ogg` | `OPT_SHADOWDISC` | 1.40s | 布行影戏盘木轴轻转、桐油纸沙沙轻擦与规律竹轴轻嗒 |
| `opt_shell_chime.ogg` | `OPT_SHELL_CHIME` | 1.65s | 盐棚檐角贝壳风铃——0.08s 与 0.30s 精准两下清脆互碰，暗合「两下轻敲」母题 |
| `opt_needlebox.ogg` | `OPT_NEEDLEBOX` | 1.22s | 布行后织房旧木针线匣开启、细针清脆微碰与粗布轻擦 |
| `opt_hollow_leaves.ogg` | `OPT_HOLLOW_LEAVES` | 1.24s | 树根窄洞小手拨开枯松针落叶与轻触空树根木壁 |
| `opt_lantern_steady.ogg` | `OPT_LANTERN_STEADY` | 1.30s | 北塔门廊扶正风灯：铁提梁轻落、灯座稳住与暖焰轻呼 |
