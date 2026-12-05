# `assets/audio/npc/` NPC 生态行为与剧情演艺音效清册（`audio-pro-overhaul`）
> 发行包内本目录音频统一转码为 OGG Vorbis（48 kHz 立体声，quality 6）；本文件保留原始制作与母带说明。


本目录存放 **13 份** 敌人、同伴、拾荒者、序章双亲与北塔守卒的实时行为与演出音效，全部为 **48 kHz / Stereo / 16-bit PCM WAV**（纯 Python 物理声学建模 + Apache-2.0 开源人声微片段调制，100% 开源合规）。

| 文件名 | 时长 | 触发位置与逻辑 | 声学设计 |
| --- | --- | --- | --- |
| `raider_spot_1.ogg` – `_2.ogg` | 0.56s | `SoundscapeDirector` 敌兵首次抬铳发现周戍 | 粗哑短喝 + 火铳木托与铁环轻响（带 2D 声像） |
| `raider_down_1.ogg` – `_2.ogg` | 0.74s | `AudioDirector` 敌兵中弹倒地（`actorDown`） | 沉闷呼气痛哼 + 重体坠石 + 枪械跌落弹跳 |
| `zhoushu_hurt.ogg` | 0.46s | `AudioDirector` 周戍受创（`actorHit`） | 隐忍克制闷哼 + 棉甲受击钝响 |
| `xiaoman_calm_sigh.ogg` | 0.82s | `SoundscapeDirector` 两下轻敲安抚成功或恐惧消退 | 纯自然柔软童声长舒一口气 |
| `scavenger_alert.ogg` | 0.54s | `village_undertable.ts` 拾荒者听见瓶响进入 `alert` | 猛然顿步搓砂 + 警觉低哼（带距离衰减与声像） |
| `scavenger_search.ogg` | 0.88s | `village_undertable.ts` 拾荒者进入 `search` 翻找 | 压低疑虑嘀咕 + 翻拨杂物沙沙声 |
| `scavenger_shout.ogg` | 0.64s | `village_undertable.ts` 拾荒者发现小满进入 `chase` | 暴喝追捕 + 沉重蹬步搓砂 |
| `mother_brace.ogg` | 0.88s | `prologue_intro.ts` 序章 P02 0.32s | 母亲死命顶住木门、门闩受力吱呀与急促用力吐气 |
| `guard_step.ogg` | 0.76s | `tower_endings.ts` 北塔结局 0.50s | 隔着厚木塔门由远及近的两声沉稳守卒脚步 |
| `tower_pour_bowl.ogg` | 1.18s | `tower_endings.ts` 北塔结局 4.05s | 值夜室斟一碗浓暖热汤（碗腔液位共振上扬 + 瓷壶轻落） |
| `tower_window_open.ogg` | 1.05s | `tower_endings.ts` F03 西窗留灯 5.05s | 拨开西窗木闩、推开木窗迎入一缕清晓山风 |
