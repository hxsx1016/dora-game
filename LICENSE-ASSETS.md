# 《向西守望》原创非代码资产许可协议（CC BY 4.0）

本项目由「局外人（OUTSIDER）」团队原创且有权授权的非代码资产采用 **CC BY 4.0**（Creative Commons Attribution 4.0 International）许可协议授权。

- 适用范围：团队原创的美术图像、精灵图集、水墨界面、3D 模型与贴图、原创配乐与拟音音效、品牌标识、剧情剧本与文档（包括 `assets/art/`、`assets/audio/`、`assets/xiaoman3d/`、`art-source/` 中由团队创作或有权授权的内容），不限 Dora 平台用途。
- 许可证全文与官方链接：<https://creativecommons.org/licenses/by/4.0/>
- 授权说明：允许在合理署名（标注作品名《向西守望》及作者「局外人」团队）、提供许可证链接并标明修改的前提下，进行复制、发行、展览、表演、放映、广播、信息网络传播、改编及商业性使用。

> 本项目代码（`init.ts`、`init.lua`、`Script/`、`tools/` 等程序代码与构建脚本）采用 **GNU Affero General Public License v3.0（AGPL-3.0）** 授权，详见仓库根目录 [LICENSE](LICENSE)。

## 第三方素材与组件

以下第三方内容保留各自原始许可证，不属于上述团队原创资产授权范围；随包分发时保留原始许可证文件与署名信息，完整清单与用途说明见 [docs/AI使用与素材声明.md](docs/AI使用与素材声明.md)：

| 名称 | 路径 / 来源 | 作者 / 维护方 | 原许可证 |
| --- | --- | --- | --- |
| 霞鹜新致宋（LXGW Neo ZhiSong） | `assets/font/lxgw-neo-zhisong.ttf`（<https://github.com/lxgw/LxgwNeoZhiSong>） | lxgw | SIL Open Font License 1.1（[OFL-LXGW-NeoZhiSong.txt](assets/font/OFL-LXGW-NeoZhiSong.txt)） |
| 龙藏体（Long Cang） | `assets/font/longcang-brush.ttf`（<https://github.com/google/fonts/tree/main/ofl/longcang>） | Google Fonts / Long Cang | SIL Open Font License 1.1（[OFL-LongCang.txt](assets/font/OFL-LongCang.txt)） |
| Dora SSR 引擎及多端运行时（v1.10.2） | <https://github.com/IppClub/Dora-SSR> | 开放原子开源基金会 / IppClub | MIT License（发行包内附 `LICENSES` / `LICENSE-Dora.txt`） |
| MuseScore General SoundFont（v0.2） | <https://ftp.osuosl.org/pub/musescore/soundfont/MuseScore_General/> | MuseScore | MIT License（仅开发期离线渲染原创 MIDI 分轨，不随游戏包分发） |
| FluidSynth（v2.4.8） / vorbis-tools（v1.4.3） | <https://github.com/FluidSynth/fluidsynth> · <https://xiph.org/vorbis/> | FluidSynth / Xiph.org | LGPL-2.1 / BSD & GPL（仅开发期离线渲染与编码，不随游戏包分发） |
| Kokoro-82M-v1.1-zh / Qwen3-TTS-12Hz-0.6B-CustomVoice | <https://huggingface.co/hexgrad/Kokoro-82M-v1.1-zh> · <https://huggingface.co/Qwen/Qwen3-TTS-12Hz-0.6B-CustomVoice> | hexgrad（LongMaoData 授权中文集）/ Qwen | Apache-2.0（仅开发期离线合成 26 份中文人声轨，模型权重不随游戏包分发） |

> 上述两款 OFL 字库在发行包内采用精简字集（正文霞鹜新致宋保留 GB2312 级 3,815 常用汉字基线，标题龙藏体按游戏用字子集化；仅裁剪未使用字形，未改动字形轮廓，OFL 允许该修改）；原始许可证文件随包保留在 `assets/font/`。
