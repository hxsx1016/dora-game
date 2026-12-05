# `assets/audio/prologue/` 序章分轨音频清册（`audio-overhaul` 48 kHz 立体声重制）
> 发行包内本目录音频统一转码为 OGG Vorbis（48 kHz 立体声，quality 6）；本文件保留原始制作与母带说明。


本目录存放共同序章 `P01–P04`（`Script/watch/fe/cutscenes/prologue_intro.ts`）全部分轨音频。全部 11 份素材已升级为 **48 kHz / Stereo / 16-bit PCM WAV**，100% 保持原路径兼容。

## 1. 环境与拟音轨（10 份 · `PROCEDURAL_SFX`）

| 文件 | 逻辑音轨 | 时长 | 用途与触发点 |
| --- | --- | --- | --- |
| `night_distant_fire.ogg` | `ambience` | 22.00s（零接缝） | 城破前夜远火噼啪、夜风与极远更梆底噪 |
| `bed_creak.ogg` | `sfx` | 0.68s | `P01` 小满从木床惊醒时的旧木床板承重吱呀 |
| `door_commotion.ogg` | `sfx` | 1.25s | `P01` 门外剧烈撞门与沉重骚动 |
| `shadow_strike.ogg` | `sfx` | 0.62s | `P01` 墙影骤落时的低沉闷击 |
| `bowl_roll.ogg` | `sfx` | 1.15s | `P01` 粗瓷碗滚过青砖地面的周期摇晃响 |
| `bowl_hit.ogg` | `sfx` | 0.46s | `P01` 瓷碗磕碰厨柜底沿的实脆一响 |
| `heartbeat.ogg` | `sfx` | 0.44s | `P02` 逃柜与隐蔽期间贴胸低沉双搏心跳 |
| `cabinet_shut.ogg` | `sfx` | 0.48s | `P02` 厚木厨柜门合拢落栓声 |
| `footsteps_fade.ogg` | `sfx` | 2.15s | `P02` 柜外沉重脚步由近及远并带声像横移淡去 |
| `distant_gunflash.ogg` | `sfx` | 2.47s | `P04` 远街黑火药火铳闷响与砖巷漫反射长回声 |

## 2. 人声轨（1 份 · `OPEN_WEIGHT_TTS_VOICE` · Apache-2.0 开源权重离线合成，支持同名覆盖替换真人干声）

| 文件 | 逻辑音轨 | 时长 | 原文台词与来源说明 |
| --- | --- | --- | --- |
| `father_wake.ogg` | `voice` | 1.65s | 老卒父亲（`Qwen3-TTS-12Hz-0.6B-CustomVoice` `Uncle_Fu` Apache-2.0 离线合成 + 窄室短混响）：「小满，快醒醒！」；支持同名覆盖替换为真人干声 |
