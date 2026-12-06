# 原生后处理朝向与 GL 抓帧翻转

本文记录 v0.2.12 安卓小满线「横屏画面上下颠倒、竖屏 UI 与游戏上下分体」事故的定位结论、
最终平台策略，以及后续想恢复原生饱和度后处理时的引擎侧修复方案。

## 1. 现象与根因

- **触发版本**：v0.2.12 起（`AtmosphereGradeSystem` 引入 `View.postEffect` 饱和度后处理）；
  v0.2.11 无此问题。
- **现象**：
  - 横屏：小满 3D 线整层画面上下颠倒，HUD/字幕正常；
  - 竖屏：3D 画面被镜像到下方操控区（16:9 舞台在屏幕上部，翻转后落到下部），
    HUD 仍在舞台内，表现为「UI 和游戏上下分体」；
  - 交互提示、投瓶/拉车命中坐标按未翻转的 `worldToScreen` 计算，与画面竖向错位 → 无法游玩。
- **根因**：Dora 的 `View.postEffect` 通道会把场景根节点（`Director.entry`，3D 场景所在层）
  抓帧到纹理再整屏合成；**GL 系后端（Android / Web / Linux）上这条合成通道的垂直方向与
  D3D12 / Metal 相反**，抓帧结果整层翻转。HUD 走 `Director.ui` 的 UI 通道，在合成之后绘制，
  因此不受影响——这也解释了「只有游戏世界倒着、UI 正常」的分裂现象。

## 2. 定位证据

- 用 v0.2.12 官方 APK 的同一份 Lua 字节码在 Linux GL 桌面 Dora 1.10.2 上复现，并做
  「相机目标点上方 1m / 下方 1m 的 3D 标记」实拍：
  - 挂 `View.postEffect` 时上方标记落在屏幕下方（镜像），`View.postEffect = nil` 后恢复正常；
  - 竖屏实拍关闭后处理时，3D 场景正确落在顶部 16:9 舞台内，角色正立。
- Android 模拟器（Android 15，1080×2400）安装 v0.2.12 APK，确认竖屏布局与「舞台在上、
  大片空白操控区在下」的现象（模拟器 GLES 能力不足无法渲染本作 3D，3D 侧用桌面 GL 复现）。
- Windows 便携版 v0.2.12 实机查看小满线：世界正向，未受影响（D3D12 合成方向正确）。

## 3. 已尝试但被否决的方案

| 方案 | 结果 |
| --- | --- |
| 自定义 V 翻转片段着色器（`View.postEffect` 换成自带 `1-v` 采样的 `.sc`） | 实测 Dora 1.10.2 只激活抓帧合成通道，自定义片段着色器不会生效：画面仍整层翻转、饱和度也未变化。运行时 `.sc` 编译通道不可用于发行包 |
| 在 3D 根节点上做负 Y 缩放抵消 | 会同时翻转法线与三角形绕序，光照/背面剔除不可控，画面会出现模型内外翻转 |
| 逐帧翻转 2D 覆盖层 | 只能翻转 UI 通道，3D 场景仍在抓帧通道内，无法抵消 |

> 结论：在引擎抓帧合成修复之前，**GL 系平台一律不挂载原生后处理**（策略 `off`），
> 仅保留既有 2D 情绪色罩、动态暗角与雨丝图层；Windows/macOS/iOS 继续使用内置
> `builtin:fs_spritesaturation`，行为与 v0.2.12 相同。

## 4. 最终平台策略

`Script/watch/fe/renderer/atmosphere_grade.ts`：

- `GL_VIEW_POST_FX_MODE = "off"`：Android / Web / Linux 不挂 `View.postEffect`；
- `viewPostFxModeForPlatform()`：`Windows` / `macOS` / `iOS` → `builtin`，其余 → `off`；
- `resolveViewPostFxMode()`：读取 `App.platform`，任何异常都退回 `off`；
- `getDebugState().postEffectMode`：供验收脚本断言。

## 5. 回归与验证

- `tools/verify-postfx-orientation.lua`（新增）：在真实 Dora 引擎中进入小满 `outside` 房，
  用 `screenToWorld` 把两枚 3D 标记固定在 16:9 舞台中心上下各 200px（横竖屏都落在舞台内），
  实拍 1920×1080 与 1080×2400，解析 TGA 像素断言标记纵向次序、截图尺寸与后处理挂载状态。

  ```sh
  Dora cli run -p . --entry tools/verify-postfx-orientation.lua
  ```

- `tools/verify-android-boot.lua`：补充平台策略表断言（GL 系后端必须为 `off`，D3D/Metal 为
  `builtin`），`lua5.4` 冒烟即可在 CI 前置捕获误挂后处理。
- 视觉抽查：横屏世界正立、竖屏 3D 落在上部 16:9 舞台内、HUD/交互提示与画面对齐。

## 6. 引擎侧根因定位与补丁修复记录

经核查 Dora SSR `v1.10.2` 真实 C++ 源码，原生 `View.postEffect` 在 3D 关卡存在两处独立引擎缺陷（原「翻转 `grabber->setPos()`」设想会反将 2D 画面倒置，并非根因）：

1. **视图排序导致 3D / `Surface3D` 覆盖全部 `Director.ui`（全后端）**：
   `Source/Basic/Director.cpp` 在 `SharedView.isPostProcessNeeded()` 分支中将 `_ui3D` 与 `_ui` 直接画在 `"Main"` 视图内，而 `View3D::render()` 与 `Surface3D` 在 `_root->visit()` 期间通过 `SharedView.pushBack(...)` 排在 `"Main"` 之后直接写主帧缓冲，导致 3D 与 `Surface3D` 盖在全部 UI 之上。
   - **修复**：与非后处理分支保持一致，将 `_ui3D` 与 `_ui` 移出 `"Main"`，改为在 `"Main"` 之后独立 `SharedView.pushBack("UI3D")` / `SharedView.pushBack("UI")`。
2. **GL/GLES 后端 3D 场景倒置**：
   `RenderTarget::submitAfterClear()` 在 `OpenGL`/`OpenGLES` 后端会对 `SharedDirector` 栈顶视图投影乘以 `revertY = scale(1, -1, 1)` 以适配离屏 FBO 坐标，而 `View3D::render()` 随后向主帧缓冲提交 `"View3D"` 视图时直接继承了这份翻转后的 `viewProj`，导致 3D 整层上下翻转与绕序异常。
   - **修复**：在 `Source/Node/View3D.cpp` 的主帧缓冲 `"View3D"` 分支中，当 `RenderTarget::getCurrent() != nullptr && bgfx::getCaps()->originBottomLeft` 时，经 `SharedDirector.pushViewProjection(unflipped, ...)` 抵消 `revertY`。

上述两项 C++ 修复已同步合入 `tools/patches/dora-windows-ux.patch` 与 `tools/patches/dora-android-ux.patch`（Windows 便携包与 Android 独立 APK 由 CI 源码编译生效）。因 Web（上游预编 WASM）、Linux AppImage 与 Dora Go 仍运行未打补丁的上游 `v1.10.2` 二进制，脚本层 `atmosphere_grade.ts` 继续全平台保持 `VIEW_POST_FX_MODE = "off"` 以确保跨端一致性与零遮挡风险；待上游引擎合入对应修复后再统一评估放开。

## 7. 与竖屏全屏版式（#77）的联合验收

主线 #77「安卓默认铺满 + 竖屏全屏版式（菜单/信息带/操控台）」合入后，竖屏不再是
「上方 16:9 舞台 + 下方大片空黑操控台」的旧紧凑布局，而是「顶部 16:9 舞台 + 中部信息带 +
下部操控台」的全屏版式。本修复在该版式上做了联合实拍验收（Linux GL 引擎，同一份 Lua）：

- 竖屏 1080×2400：视口 `stage=(0,1792 1080x608)`，3D 场景完整落在顶部 16:9 舞台内，
  角色与场景正立，HUD/信息带/操控台均正常；相机目标点上方 3D 标记渲染在下方标记之上。
- 横屏 1920×1080：世界正立，16:9 全屏无裁切。
- `tools/verify-postfx-orientation.lua`：12/12 PASS（两种比例、策略表、实拍像素断言）。
- `tools/verify-android-boot.lua`（lua5.4 APK 冒烟）：PASS。
- `tools/verify-touch-input.lua`：45 项 PASS；仅「museum 和平房隐藏战斗钮」一项在
  未合入本修复的基线 main 上同样失败，属既有问题，与本修复无关。
- `python3 tools/audit-assets.py`：通过（296 处资产、339 帧图集、1247 字形 0 缺字）。
