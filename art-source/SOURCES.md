# 《向西守望》美术源文件

此工程基于 `feature/frontend-icey` 的 `393f849`。运行时从 `assets/art/` 读取 PNG 与 Dora 图集。本目录保存对应的可编辑文件。

- `sprites.psd` 按角色、道具、场景图块、特效与界面分组。每帧有独立图层，图层名称与 `sprites.clip` 的条目对应。
- `rooms.psd` 的八个场景分别位于独立图层。导出时只打开对应房间的图层，保留 320 × 180 尺寸，按图层名前缀命名。
- `title.psd` 保存 960 × 540 的标题插画源文件。
- `brand/` 保存《向西守望》× 制作团队「局外人（OUTSIDER）」定稿品牌母图、16:9 宣传封面及 Windows / Android / Web 全平台多尺寸图标包（详见文末「品牌标识与多端图标」）。
- `frames.json` 记录 58 张图块在 1024 × 512 图集内的坐标。可把 `sprites.psd` 导出为同尺寸的透明 PNG，替换 `assets/art/sprites.png`。移动图块时同步更新 `sprites.clip` 的坐标。

## 素材来源

本分支新增的场景和像素素材使用 Codex 内置 ImageGen 生成，按游戏规格裁切、校正脚底位置、整理帧并打包。补充动作以本工程生成的基础角色图作为参照。游戏运行时随包读取本地图像。Dora SSR 许可随官方发行包提供。

## 高清人物与滑铲动作

[周戍原画](characters/zhoushu.png)、[小满原画](characters/xiaoman.png)和[补充姿势](characters/extra-poses.png)来自本作原有明朝角色稿。站姿等常用姿势从原画重新导出，周戍由 66 提升至 198 像素高，小满由 48 提升至 144 像素高。跑步使用同一原画的上身、手臂、裤腿、裹腿和布鞋分层，按脚步循环逐帧合成，每人 160 张。引擎按位移取帧并复用一个精灵节点。

[周戍滑铲原画](characters/zhoushu-slide.png)由 Codex 内置 ImageGen 参考原角色稿生成。按盔、肩、肘、膝和鞋跟等位置，在四张原画之间生成 64 张滑铲画面。低姿滑行时支撑鞋跟对齐地面，首尾接回站姿，整套沿用原地面冲刺计时。

周戍和小满的起步与停步各有一张 96 帧过渡图集，由八个步相和十二档步幅合成。停步时保留脚步所在的步相并减小步幅，回到原站姿。使用已安装 Pillow 的 Python 运行 [build.py](characters/build.py) 重建角色图集、原跑步循环、起停过渡和滑铲。

```text
Use case: stylized-concept.
Asset type: one production-quality transparent 2×2 key-pose sprite sheet for the original Chinese side-scroller 向西守望.
Input image: visual identity and pixel-art reference for Zhou Shu, the same adult Ming-era guard in all twelve small cels. Preserve his matte iron helmet, small dark red plume, teal short quilted coat, old cloth wraps, brown belt, dark trousers, rough cloth boots, cheek and hair shape. Make four NEW poses of him, at finer pixel resolution with crisp clusters, quiet layered shading, small readable sleeve stitches and boot wraps. Use the same proportions and identity.
All poses in strict flat right-facing side profile with orthographic game camera. These are four consecutive stages of one quick feet-first ground slide with a planted extended lead heel, not rolling, diving, bounding or skating. Top left: low braking entry, torso lowering back, one foot reaching right, the other knee starting to fold under the hip, arm opening for balance. Top right: full low slide, lead heel skimming along the ground to the right, rear leg folded below the hips, body leaning back with rear hand bracing close to ground, equipment follows torso. Bottom left: a continuation of the full slide, far knee pulls closer and the extended boot is beginning to tuck, torso slightly farther upright. Bottom right: one-foot planted low recovery squat, lead sole tucked nearly beneath the body, torso pitching forward only to rise. Clearly separate legs and boots, full readable silhouette and entirely visible helmet plume, grounded waist and lead foot.
Precisely equal 2×2 cells, each pose centered with equal body scale and common foot-ground line within its cell and substantial transparent margins. Dark slate teal, subdued browns, pale canvas and warm skin, good contrast over a dark scene. Keep true transparent RGBA empty space. No floors, dust, cast shadows, extras, text, letters, grid borders, badges, or watermarks.
```

## 水墨界面贴图与开源字体（`feature/fe-ink-ui`）

- `assets/art/ui_ink.png` + `assets/art/ui_ink.clip`：宋明清雅水墨界面图集（含水袖飞白飘带、婉转烟岚流云曲线、烟黛渐变幕、霜月游丝细线、海棠菱花微结、纤细云肩折角、文人纤长孤印、玉簪体力细痕、月窗柔边墨云及 640×440 高清冷素宣纸页）。
- `assets/font/lxgw-neo-zhisong.ttf`：霞鹜新致宋（[lxgw/LxgwNeoZhiSong](https://github.com/lxgw/LxgwNeoZhiSong) v1.071），按 GB2312 一级字库与全仓代码/剧本/UI 符号重新子集化（3,970 枚字形，全仓 0 缺字），采用 SIL Open Font License 1.1（见 `assets/font/OFL-LXGW-NeoZhiSong.txt`）。
- 本项目源代码遵循根目录 `LICENSE`（Apache-2.0），美术与音频声明同步登记于 `docs/AI使用与素材声明.md`。
- `assets/font/longcang-brush.ttf`：龙藏体（[Google Fonts Long Cang](https://github.com/google/fonts/tree/main/ofl/longcang)），按标题/章名/孤印/中文大写数字及常用字子集化，采用 SIL Open Font License 1.1（见 `assets/font/OFL-LongCang.txt`）。

## 初版生成提示词

### 城内四房间

```text
Use case: stylized-concept. Asset type: four rooms in one game parallax background atlas, production image. Original 2D side-scrolling pixel art for a Chinese-language story game about a soldier escorting a child out of a ruined mountain walled city before dawn. Old fictional stronghold, rough brick and timber, worn ochre canvas, muted slate-indigo moonlight, desaturated jade foliage, tiny parchment and amber highlights, rare muted cinnabar cloth. Crisp authored pixel clusters, a few selectively placed dither pixels, 1990s 32-bit high-end game background sensibility, distinct color ramps, restrained lighting. No glossy sci-fi, city neon, modern vehicles, digital signage, typography, logos, lettering, UI or borders. Make a wide landscape image EXACTLY divided into a clean 2-by-2 grid of four equal rectangular pictures. Cell boundaries are at exactly half the canvas width and height. Each cell has its own fully independent horizontally framed scenery, edge to edge, no seams within a cell, no gaps or outlines between cells. Keep each scene's upper 75 percent of the cell important. These are backdrops behind player and geometry, use low contrast and clear dark negative space in the middle and lower thirds. Top left: outer view from a broken stone storehouse and its roof beams, soft moon glow filtering through a slit, subtle remnants of a timber roof. Top right: long old city street, steep irregular roof silhouettes, a little cloth canopy, mist between rows of tile rooftops. Bottom left: night checkpoint, brick and timber guard tower and an old slanted roof in the distance, one small amber wall lantern in the right distance, soft haze, subdued brick facade, upper sky. Bottom right: towering fortified inner city walls and stacked crenellations, faint hills, narrow cold shaft of light descending a breached tower, small accent of torch gold. No foreground characters; avoid textures strong enough to be mistaken for climbable play surfaces. True flat side-scrolling side elevation layered silhouettes, scene scale quite wide, detailed primarily in far scenery.
```

### 城外四房间

```text
Use case: stylized-concept. Asset type: four rural rooms in one parallax background atlas for a 2D game, production image. Original 2D side-scrolling pixel art for a Chinese-language story game about a soldier escorting a child out of a ruined mountain walled city before dawn. Old fictional stronghold, rough brick and timber, worn ochre canvas, muted slate-indigo moonlight, desaturated jade foliage, tiny parchment and amber highlights, rare muted cinnabar cloth. Crisp authored pixel clusters, a few selectively placed dither pixels, 1990s 32-bit high-end game background sensibility, distinct color ramps, restrained lighting. No glossy sci-fi, city neon, modern vehicles, digital signage, typography, logos, lettering, UI or borders. Make a wide landscape image EXACTLY divided into a clean 2-by-2 grid of four equal rectangular pictures. Cell boundaries are at exactly half the canvas width and height. Each cell has its own fully independent horizontally framed scenery, edge to edge with no gaps and no frame, even tone edge to edge. Keep the upper 75 percent important. Keep the mid and lower area low contrast for playable geometry drawn separately. Top left: outside city walls near a ravine, layered slate peaks in the far distance, receding walls, a slender moon in a deep blue-gray dawn sky. Top right: abandoned hill village, crumbling plaster houses with raised tiled eaves and one faded amber shutter, distant trees and ground haze. Bottom left: damp pine forest in a mountain valley, asymmetrical layered desaturated jade pines, little bluish fog in the gaps, visible night sky. Bottom right: lonely fortified stone bell tower on the north ridge against cool silver dawn, muted olive pines, warm single lantern at the bottom of the far tower, subtle mist. No characters, no drawn walkable platforms. True flat side-scrolling side elevation layered silhouettes.
```

### 基础角色姿势

```text
Use case: stylized-concept. Asset type: a transparent 4-column by 4-row isolated game sprite pose atlas with 16 sprite cels in separate equal square cells, production image. Original 2D side-scrolling pixel art for a Chinese-language story game about a soldier escorting a child out of a ruined mountain walled city before dawn. Old fictional stronghold, rough brick and timber, worn ochre canvas, muted slate-indigo moonlight, desaturated jade foliage, tiny parchment and amber highlights, rare muted cinnabar cloth. Crisp authored pixel clusters, a few selectively placed dither pixels, 1990s 32-bit high-end game background sensibility, distinct color ramps, restrained lighting. No glossy sci-fi, city neon, modern vehicles, digital signage, typography, logos, lettering, UI or borders. Canvas is genuinely transparent RGBA, no grid lines, no ground or shadows outside sprite shapes, no text. Exact regular grid, cel centers at 12.5%, 37.5%, 62.5%, 87.5% of canvas, extra empty gutter on each side of each sprite. Every pose aligned to a common foot baseline within the cell. True crisp pixel art designed to stay readable 32–44 logical pixels tall. Full-body side profile pointing right (inside game characters get mirrored), good silhouette separation, muted cream front light against dark dusk. Row 1 same soldier across all 4 cells: dark blue-gray low-brim cap, short quilted faded ink-blue coat with off-white scarf corner, brown waist belt and boots, black gloves, subtle warm skin on face. Left to right neutral ready, walking with feet apart, low compact forward roll posture, upright in cover with knees bent, one hand against edge. Row 2 same eight-year-old girl across 4 cells: blunt short dark hair, russet short coat, cream collar, brown cloth satchel, muted jade lower trousers. Left to right idle holding small brass compass pouch, running right, crouched under a low table, cowering with both hands over ears. Row 3 same enemy guards across 4 cells: flat-topped brown-gray cap, long straight hem tawny military coat, dark boots. Left to right waiting, right-facing aiming silhouette with a fictional long rifle, fallen horizontally, reeling hit. Small subtle red fabric strip helps tell from soldier. Row 4 same adult scavenger across 4 cells: olive-brown patched hooded coat, ochre shoulder piece, trousers, crooked belt bag. Left to right neutral, walking, startled turning head, leaning forward running. All 16 clean full sprites, constant identity within rows, isolated and separated, fully contained, none touching the divide. Aim for chunky clean pixel edges, fully transparent everywhere outside figures.
```

### 关键道具、猎犬和界面贴图

```text
Use case: stylized-concept. Asset type: transparent 4-column by 4-row collectible prop and effect pixel sprite atlas for 2D side-view gameplay. Original 2D side-scrolling pixel art for a Chinese-language story game about a soldier escorting a child out of a ruined mountain walled city before dawn. Old fictional stronghold, rough brick and timber, worn ochre canvas, muted slate-indigo moonlight, desaturated jade foliage, tiny parchment and amber highlights, rare muted cinnabar cloth. Crisp authored pixel clusters, a few selectively placed dither pixels, 1990s 32-bit high-end game background sensibility, distinct color ramps, restrained lighting. No glossy sci-fi, city neon, modern vehicles, digital signage, typography, logos, lettering, UI or borders. Exactly 16 cells in an even 4x4 square grid, cel centers exactly 12.5%, 37.5%, 62.5%, 87.5% across width and height. NO visible grid, all background genuinely transparent, clear padding in every cell. Assets isolated, large enough to read, entirely contained within cell. Flat SIDE ELEVATION for all the physical props, character dog oriented right, exact same dog in four poses. Row 1: rusty wood cart side-view with two spoked wheels and torn muted red cloth tied to its LEFT end; small wide glass brown-amber bottle; tall closed wooden gate with dark forged hinges in a stone tower door frame; tiny curved wood and iron lantern with warm amber flame. Row 2: dark slate-brown short-coated skinny hunting dog standing alert; same dog ears pricked; same dog running right; same dog head down nose sniffing. Row 3: battered rectangular piece of chipped gray-brown wall masonry side elevation; dense desaturated low green grass silhouette; low village wood table; tan fabric pouch with circular brass compass peeking out. Row 4: few specks of bright stone debris diagonally arcing; two concentric thin broken golden sound rings in flat top-down circle sprite; copper ornamental HUD corner bracket, blank; aged parchment sheet with corners and fold creases, blank no markings. No drop shadows, no thick borders or backgrounds, no letters, no captions, no inventory grid, no logos, no adjacent touching or connected shapes.
```

### 标题背景

```text
Use case: illustration-story. Asset type: original pixel art full-bleed opening menu backdrop for an original historic fantasy mountain-valley story game. Original 2D side-scrolling pixel art for a Chinese-language story game about a soldier escorting a child out of a ruined mountain walled city before dawn. Old fictional stronghold, rough brick and timber, worn ochre canvas, muted slate-indigo moonlight, desaturated jade foliage, tiny parchment and amber highlights, rare muted cinnabar cloth. Crisp authored pixel clusters, a few selectively placed dither pixels, 1990s 32-bit high-end game background sensibility, distinct color ramps, restrained lighting. No glossy sci-fi, city neon, modern vehicles, digital signage, typography, logos, lettering, UI or borders. Horizontal 16:9 composition, cinematic yet restrained. Upper-mid and left two thirds are quiet charcoal-indigo shadow or very subtle distant ruin silhouettes so light Chinese title and stacked left menu will read over it. On the right third the mountain path and distant tall stone north tower rise out of blue valley mist, sparse pine tops, a dim moon near the upper right, warm golden light visible from a narrow tower doorway. Foreground along lower right has small figure silhouettes of a low-cap soldier and child with short cloak from behind, markedly different height, both looking toward tower, the game UI will be separately drawn. One very small red cloth accent blowing on an old wooden cart. Dense hand-placed pixel art in lighted region, clean selective dither, readable silhouette in shadow, no lens effects, no blood, no letters or text. Keep right-side composition readable with the middle 80% of image height.
```

### 剧情动作与补帧

```text
Use case: identity-preserve. Asset type: revised new 4x4 sprite sheet of extra animation cels for the same exact original game characters. Input image: previously drawn sprite reference whose cap, scarf, short coat, dimensions, facial features, pixel technique, and colors should stay consistent. Remove all existing poses and redraw only the following complementary poses. Transparent empty background. Arrange exactly 16 full-body sprites in 4 equal columns and 4 equal rows, large transparent spacing. Every cell's figure is directed toward the RIGHT and is centered with feet on a consistent baseline. MUST depict ONLY the character silhouette in each cell, with no furniture, wall, door, support, floor, ambient shadow, or detached asset. Row 1 soldier in gray blue short coat and low cap: a tight half crouch against unseen cover with hand forward; walking with right leg taking weight and scarf flowing gently; leaning forward, both hands extended to push unseen cart handle; hands lifted to hold unseen heavy gate above head, weight braced. Row 2 same soldier: kneeling and extending right hand forward to offer small compass; crouching lightly tapping unseen wood with gloved right fist; one shoulder caving in and head down on taking a hit, standing recoil; aims and fires right with small old fictional wooden rifle held out, no muzzle blast. Row 3 same child girl with short dark hair, rust jacket, muted sage pants and pouch: crouch walking right plain cutout; moving right with one foot behind body and other forward (second stride); half in hiding facing right with her near hand raised above her head to touch an unseen low cabinet, looking upward with worried eyes; both hands in front of chest, one above the other holding unseen cart handle. Row 4 same girl: winding up a bottle throw with one arm behind and elbow bent; throwing with arm fully out front and a long lunge; one arm in front giving gentle knock with knuckles and other hand clutching pouch; offering the small brass compass pouch held in both hands in front at chest height. 16 isolated separate poses, no labels, no gridlines, no UI, no pseudo-text. Detailed but sharp-edged 2D colored AUTHORED pixel art with anti-halo, transparent background.
```

### 建筑、掩体和植被图块

```text
Use case: stylized-concept. Asset type: a transparent 3 by 3 atlas of nine side-view platformer assets for an original pre-electric fictional Chinese walled city under blue-gray moonlight. Crisp original pixel art, dark slate and muted warm wooden palettes, gold lantern light only on rare highlights. Transparent clean ground outside each cutout. Equal rectangular grid cells neatly registered, object centers at 1/6, 1/2, and 5/6 in x and y, large blank padding, no cell border or numbers. TOP ROW: 1 worn dark wooden cabinet lying on its side seen in side elevation, wide rectangle with LEVEL top and ground contact, chunky legible grain; 2 low rectangular barricade of pale weathered grey masonry with straight LEVEL top and flat base, an intact square rectangular collision silhouette, no angled outline; 3 low old timber queue fence with sparse posts and open gaps, natural growth and no lighting. MIDDLE ROW: 4 weathered rough slate gray stone wall area, rectangular edge-to-edge tile-like swatch with dark grout and subtle color variation; 5 slab horizontal platform side edge with flat tops and bases, wood and stone, span wide; 6 a narrow Chinese architectural tiled eave silhouette with two supports, dark textured moonlight and a missing rafter. BOTTOM ROW: 7 single tall pine side view cutout, branches sweeping sideways on only one side of trunk, deeply dark slate and pine greens; 8 old cast wood-and-metal gate winch wheel, orthographic straight side view, centered, eight chunky spokes and tiny rim bolts, worn, aged; 9 wide low cluster of three tufts of dark sage foreground shrub and grass, sparse peaks, translucent only outside the sprite. Side elevation, no faces or people, no arbitrary additional props, no modern technology or neon, no lettering, no UI. High clarity isolated silhouettes suited for downscaling.
```

## 明代角色和标题更新

角色帧依据[前端需求与联调验收](https://github.com/hxsx1016/dora-game/blob/4ed1a7f/docs/%E5%AE%88%E6%9C%9B-%E5%89%8D%E7%AB%AF%E9%9C%80%E6%B1%82.md)中的动作和脚底对齐要求制作。服装和阵营的方向参考明代沿海抗倭图像，角色、色彩和故事为游戏原创设计。 [中国国家博物馆《抗倭图》卷](https://www.chnmuseum.cn/zp/zpml/ysp/202012/t20201217_248560.shtml) · [东京大学史料编纂所《倭寇图卷》](https://www.hi.u-tokyo.ac.jp/collection/digitalgallery/wakozukan/static/about/)

内置 ImageGen 生成周戍、小满、倭寇和拾荒者的新图，以及持铳跑动、拉车和扶柜动作。猎犬取现有高分辨率源图重新采样。站姿周戍从 44 px 提到 66 px，小满从 32 px 提到 48 px，倭寇从 42 px 提到 63 px。角色仍以世界坐标中的脚底对齐，图集使用最近邻采样。

### 周戍

```text
Use case: stylized-concept. Asset type: transparent pose sheet for the same original player character called Zhou Shu.
Original game character sprites for 《向西守望》, a fictional 2D sidescroller set in a coastal walled town in mid-16th-century Ming China during the anti-Wokou campaigns. Use genuinely transparent RGBA, empty alpha outside each figure, absolutely no ground, shadows, scenery, lettering, visual aids or visible grid. Each individual cel contains one complete full body figure with head and feet and clear gutters, centered in its own cell. Keep each pose firmly on the given grid. Strict orthographic SIDE ELEVATION facing RIGHT, not front or three-quarter. Style: carefully authored higher resolution 2D pixel sprites, hard pixel edges, quiet adjacent colors and crisp material clusters, fine features. Silhouettes should read on a dark indigo background, not blacked out. Rich soft clay and aged cloth colors, legible brighter top-left lighting. Think 55–70 authored pixel clusters tall in a standing pose for adult humans; avoid giant chunky pixels, anti-aliased photorealistic blur, chibi or caricature. Maintain the same character, outfit, palette, face and scale in every pose. No modern clothing, army uniforms, military caps, camouflage, insignia, optical sights, detachable magazines, modern hardware, or video game references.
Make a WIDE rectangular 4-column by 3-row grid: all 12 cels have equal size, centers at x=12.5/37.5/62.5/87.5% and y=16.7/50/83.3%. Each has clear margins; keep each figure fully within its cell. In each row align actual feet at the same horizontal baseline near the bottom of the cell. Zhou Shu is a lean Ming-era town guard. Distinct cool desaturated teal BLUE cross-collar quilted coat with muted bands and dark overlapping short armor panels / brass rivets near the shoulders, powder-blue cloth at neck, small low rounded iron helmet and clearly visible single short cinnabar cord on top, tied dark blue fabric behind neck, plain wrapped calf cloth and cloth-soled ankle boots. Human, grounded. Weapon only as needed: a weathered slender dark-wood and iron Ming hand-held matchlock silhouette, discreet abstract prop, no modern fittings. Idle has it slung behind him, pushes and hands free poses have both hands available.
Read left to right. TOP: (1) wary idle upright and empty hands at belt (2) running long stride with weapon slung, right foot ahead (3) alternate run stride with left foot ahead (4) compact rolling body curled low near ground. MIDDLE: (5) semi-crouch with open palm near cover edge (6) grips and pushes an imaginary cart handle with both hands at belly level, leaning forward (7) holds up an imaginary heavy gate, both empty palms overhead, legs braced (8) low kneel to give a tiny brass compass pouch with both hands. BOTTOM: (9) low kneel reaching forward with one knuckle to knock on a board next to a child, other hand steady (10) reeling back, knees bent (11) firing pose holds slim wooden Ming matchlock pointing horizontally right, no muzzle effects (12) same grip and forward lean as 6, opposite boot ahead. Exactly 12 cel poses, fine resolution fabric clusters, restrained armor.
```

### 小满

```text
Use case: stylized-concept. Asset type: transparent atlas of player-character animation poses for the same small girl.
Original game character sprites for 《向西守望》, a fictional 2D sidescroller set in a coastal walled town in mid-16th-century Ming China during the anti-Wokou campaigns. Use genuinely transparent RGBA, empty alpha outside each figure, absolutely no ground, shadows, scenery, lettering, visual aids or visible grid. Each individual cel contains one complete full body figure with head and feet and clear gutters, centered in its own cell. Keep each pose firmly on the given grid. Strict orthographic SIDE ELEVATION facing RIGHT, not front or three-quarter. Style: carefully authored higher resolution 2D pixel sprites, hard pixel edges, quiet adjacent colors and crisp material clusters, fine features. Silhouettes should read on a dark indigo background, not blacked out. Rich soft clay and aged cloth colors, legible brighter top-left lighting. Think 55–70 authored pixel clusters tall in a standing pose for adult humans; avoid giant chunky pixels, anti-aliased photorealistic blur, chibi or caricature. Maintain the same character, outfit, palette, face and scale in every pose. No modern clothing, army uniforms, military caps, camouflage, insignia, optical sights, detachable magazines, modern hardware, or video game references.
WIDE rectangular 4-column by 3-row equally spaced grid, 12 strict separate cels with centers at x=12.5/37.5/62.5/87.5% and y=16.7/50/83.3%, feet/sole at same baseline per row, wide empty gutters. Xiao Man, a resourceful 8-year-old Ming-era Chinese girl, original costume: two small tied round hair knots and bangs, warm off-white cross-collar edge with RUST RED cotton jacket, tan sash, dark jade gray trousers with wrapped calf cloth, tiny brown shoulder satchel and straw slippers. Strong warm contrast from dark background. Consistent scale and costume. Body child-proportioned, no anime eyes. Detailed but clean finer pixel art (at least 48 discernible pixel clusters tall for standing girl). Arms and hands distinct silhouettes. Left to right TOP: (1) idle with satchel strap held at chest (2) runs to right, right leg forward (3) alternate stride, left leg forward (4) low scared huddle, hands over ears. MIDDLE: (5) very low profile four-limb crouch, crawling right, face downward (6) alternate low crawl, opposite hand and foot ahead (7) shy half crouch, peeking out with head higher, one hand reaching forward (8) upright leaning forward, both hands extended at lower chest level, holding unseen handle of a cart trailing behind; one foot forward. BOTTOM: (9) feet planted, holding small brown bottle cocked behind head in right throwing hand (10) throwing follow-through with one empty hand out front, left hand near body, no airborne bottle (11) upright one hand knocks toward imaginary door on right (12) two arms extending a small brass compass pouch to taller person, steady posture. No props other than bottle, satchel and compass pouch. Exactly twelve isolated full sprites with no text or extraneous shapes.
```

### 倭寇

```text
Use case: historical-scene. Asset type: transparent 2x2 animation sprite atlas, four different poses of the same original game antagonist, a Wokou coastal raider in 1550s East Asia.
Original game character sprites for 《向西守望》, a fictional 2D sidescroller set in a coastal walled town in mid-16th-century Ming China during the anti-Wokou campaigns. Use genuinely transparent RGBA, empty alpha outside each figure, absolutely no ground, shadows, scenery, lettering, visual aids or visible grid. Each individual cel contains one complete full body figure with head and feet and clear gutters, centered in its own cell. Keep each pose firmly on the given grid. Strict orthographic SIDE ELEVATION facing RIGHT, not front or three-quarter. Style: carefully authored higher resolution 2D pixel sprites, hard pixel edges, quiet adjacent colors and crisp material clusters, fine features. Silhouettes should read on a dark indigo background, not blacked out. Rich soft clay and aged cloth colors, legible brighter top-left lighting. Think 55–70 authored pixel clusters tall in a standing pose for adult humans; avoid giant chunky pixels, anti-aliased photorealistic blur, chibi or caricature. Maintain the same character, outfit, palette, face and scale in every pose. No modern clothing, army uniforms, military caps, camouflage, insignia, optical sights, detachable magazines, modern hardware, or video game references.
Square 2x2 grid, four equal large cells; wide empty gutters, four cel centers at x and y 25% and 75%, common ground baseline within each cell. This is an irregular seaborne raider: deliberately non-uniform clothing, physically grounded mid-16th-century. Broad shallow angular dark straw rain-hat above a worn ecru head cloth tied back, shaggy dark hair edge, crooked tobacco-brown and muted rust-red CROSSOVER coarse robe with fabric belt and uneven cloth shoulder flap. A few blackened or lacquered rectangular armor plates tied over one shoulder, calf wraps, straw sandals. No flag or crests. Make the broad woven conical hat, diagonal lapel, pale rope knot and rolled hem immediately readable. Slender bare dark-wood and iron early matchlock, held below shoulder or raised according to pose, painted only as period game prop. Short sheathed sword at sash if visible. Almost no gold; warm brown tones distinct from cool blue Ming guard. Pose order: TOP LEFT standing with weapon angled down; TOP RIGHT planted feet, clearly raised antique matchlock pointing horizontally right with both hands; BOTTOM LEFT defeated lying side-on with feet at left and head at right, no blood or separate objects, body elongated along ground; BOTTOM RIGHT stumbles backward in hit reaction still facing right. Distinct dynamic silhouette, no laser, fire or smoke drawn. Keep the garment shape and hat in all four poses, and keep all parts of each figure inside that cell.
```

### 拾荒者

```text
Use case: stylized-concept. Asset type: transparent 2x2 character animation atlas for a Ming-era villager picking through a ruined village, four poses of the same person.
Original game character sprites for 《向西守望》, a fictional 2D sidescroller set in a coastal walled town in mid-16th-century Ming China during the anti-Wokou campaigns. Use genuinely transparent RGBA, empty alpha outside each figure, absolutely no ground, shadows, scenery, lettering, visual aids or visible grid. Each individual cel contains one complete full body figure with head and feet and clear gutters, centered in its own cell. Keep each pose firmly on the given grid. Strict orthographic SIDE ELEVATION facing RIGHT, not front or three-quarter. Style: carefully authored higher resolution 2D pixel sprites, hard pixel edges, quiet adjacent colors and crisp material clusters, fine features. Silhouettes should read on a dark indigo background, not blacked out. Rich soft clay and aged cloth colors, legible brighter top-left lighting. Think 55–70 authored pixel clusters tall in a standing pose for adult humans; avoid giant chunky pixels, anti-aliased photorealistic blur, chibi or caricature. Maintain the same character, outfit, palette, face and scale in every pose. No modern clothing, army uniforms, military caps, camouflage, insignia, optical sights, detachable magazines, modern hardware, or video game references.
Square 2x2, four equal cells and wide empty gutters exactly. Adult male simple villager in staggered patched rough hemp wrap robe, soft taupe head cloth tied above ears over a hair knot, coarse moss-olive shoulders and chest, straw-brown calf wraps, old long woven shoulder sack, one side has an ochre patch. Period Chinese civilian. Less martial and greener than a brown armored raider, NO armor, weapon or pointed hat. Weathered silhouette with readable patched sleeves. First row: left neutral slightly hunched side facing right, right walking right with a clear wide stride. Second row: left stops and tilts his head toward a distant sound at right, right runs toward right with body leaned and rear heel lifted. Render tunic texture and head cloth clearly in clean authored finer pixel clusters. All four strict side views; no grid visible, labels or decorative content.
```

### 标题插画

```text
Use case: precise-object-edit. Asset type: existing landscape 16:9 pixel art title screen for 《向西守望》. Input image 1 is the asset to edit. Keep the exact 16:9 composition, character positions, old dirt path, ruined crenellated stone walls and Chinese style tiled watchtower, cart, moonlight, dark left half with blank negative space for the menu, restrained slate blue color and drawn higher-resolution vintage pixel art. Change the costumes of the two figures toward the right, seen from behind, into historically inspired mid-16th-century Ming clothing. The tall guard wears a simple low-domed dark iron helmet with short red cord at top, small cloth neck guard, padded desaturated TEAL blue cross-collar coat with small dark lamellar panels and brass spots, tied buff sash, wrapped calves and cloth-soled shoes. A plain sheathed saber at his belt can stay, no modern hardware. The girl beside him wears her RUST red Ming cross-collar jacket, cream inner edge, softly tied sash, dark teal gray trousers, wrapped calves, small brown cloth shoulder satchel, two tidy hair knots. Intimate two silhouettes clear enough to recognize at thumbnail size. They remain seen from behind walking toward tower, similar scale and location. Keep the rest of the original image extremely close. Never write title, text, seal, letters, emblems, or overlay. Export landscape 16:9 with a full-bleed background.
```

### 动作补帧

```text
Use case: identity-preserve. New supplemental game animation cel sheet for the EXACT SAME original characters in the input art. Input 1 shows Ming soldier Zhou Shu, input 2 shows Ming girl Xiao Man. Reproduce each character identity, pixel texture, proportions, palette, fabrics, helmet or hair and garments very closely. Make a square EXACT 2 by 2 transparent RGBA sheet, four separate full body sprites with gutters, centers 25% and 75% horizontally and vertically. Absolutely clear transparency everywhere outside the figures, no ground shadows, grids, text, borders, lettering, sparks, decorative props, no sci-fi. Strict right-facing locked side view camera as both inputs. TOP LEFT: Zhou Shu with upper body and Ming matchlock held EXACTLY like the firing cel at row 3 column 3 of input 1, but in a running stride with FRONT-side right boot reaching forward, back boot further left off ground behind him. TOP RIGHT: same Zhou Shu firing with same upper torso, same weapon position and same right-facing angle, stride swapped with the far-side left boot ahead and the other boot lifted back. He is agile, the arms and old wooden weapon stable, upper body slightly leaning forward, no modern fittings. BOTTOM LEFT: exact same right-facing Xiao Man as input 2 in same two-handed cart grip pose as row 2 column 4, arms and hand positions unchanged, swapped walking leg positions, one sandal plainly stepping in front of other. BOTTOM RIGHT: same Xiao Man in side view partially crouching with face showing and one palm pressed down to rest on an imaginary cabinet edge forward of her belly, eyes peeking above it, her other hand protects her little pouch. Four fine-detailed authored pixel costumes; dark teal coat and red helmet cord on soldier, warm red cross collar and two little hair knots on girl. Actual full head and feet in every cel; feet anchored vertically at three-quarters of each cell, roomy padding.
```

## 品牌标识与多端图标（`exp/brand-logo`）

围绕宋明清雅水墨色板（鸦青 `#0B0D13`、霜月素白 `#F4F2EC`、冷月玉青 `#9AB2BC`、微杏淡金 `#D6BA92`、暗胭脂朱砂 `#B63A38`）定稿全套品牌资产，使用 AI 图像生成辅助初稿并经人工逐字质检、线性反混色透明通道抠底（保留暖灯柔和光晕与飞白笔触）及多分辨率派生：

- **源图母版（`art-source/brand/`）**：
  - `game_logo_g2.png`（1376 × 768）：《向西守望》横版水墨题签主标（G2，含「守望」白文朱砂孤印、`WESTWARD WATCH` 与烟岚北塔红丝）
  - `game_logo_vertical.png`（896 × 1200）：《向西守望》竖版水墨题签主标（适配标题页左侧构图与竖版宣发）
  - `team_logo_t2_dark.png` / `team_logo_t2_light.png`（1376 × 768）：制作团队「局外人（OUTSIDER）」六边留口暖灯标（T2，暗底开机版 + 冷素宣纸浅底版）
  - `app_icon_i2_1024.png`（1024 × 1024）：无字 1:1 游戏应用图标母图（I2，暗夜明代北塔剪影 + 斜射西窗暖光 + 冷月红布）
  - `promo_banner_16x9.png`（1376 × 768）：基于实机 `assets/art/title.png` 与 G2 + T2 合成的 16:9 宣传 / README / B 站封面
- **多平台图标集（`art-source/brand/icons/`）**：
  - Windows：`WestwardWatch.ico`（16 / 24 / 32 / 48 / 64 / 128 / 256 多尺寸）
  - Android：`android/ic_launcher_512.png` 及 `mipmap-{mdpi,hdpi,xhdpi,xxhdpi,xxxhdpi}/ic_launcher.png`
  - Web：`web/favicon.ico`、`favicon-32x32.png`、`apple-touch-icon.png`、`icon-192.png`、`icon-512.png`
- **游戏运行时透明资产（`assets/art/brand/`）**：
  - `game_logo_h.png`、`game_logo_v.png`、`team_logo_dark.png`、`team_badge.png`（真 Alpha 透明通道，经 `assets.ts` 各向异性过滤加载，用于开机 Splash 与标题页）
  - `team_logo_light.png`、`app_icon.png`（512 × 512 运行时/跨端通用图标）

## 灰盒美术重制与全场景资产升级（Phase 1–3）

围绕明代沿海海防写实基调，全面淘汰早期纯色灰盒、线框几何块与占位符号，采用 AI 图像生成辅助初稿并经离线像素去底、连通域杂点清理、脚底基线对齐及 Dora `.clip` 图集打包产出以下三阶段运行时资产（全部存放于 `assets/art/`，遵循本项目原创视觉规范，零第三方商用素材）：

### Phase 1：2.5D 微缩场景 PBR-Lite 材质图集
- `tex_diorama_ming.png`（1024 × 512）+ `tex_diorama_ming.clip`：8 类无缝可平铺明代材质瓦片（青砖 `ming_brick`、夯土/湿石板 `ming_stone`、风化旧木 `ming_timber`、灰瓦屋脊 `ming_tile`、斑驳白灰墙 `ming_plaster`、深潭水面 `ming_water`、草苔溪岸 `ming_earth`、铁木城闸 `ming_iron_wood`），配合 Dora 原生 `Grid` 透视细分网格渲染。

### Phase 2：五大微缩场景手绘立牌与三大过场全幅 CG
- `diorama_cutouts.png` + `diorama_cutouts.clip`：村口桌底/铁盆/瓦砾/酒坛/破门、松树冠/林溪树桩/芦苇丛、北塔门檐/城门铁环等透视立牌组件。
- `cutscene_cuff_rig.png` + `cutscene_cuff_rig.clip`：贯穿 P03 / P05 / G05 / E02 / M03 的同源青布斜补线袖口与小满手部组件（`hand_zhoushu_reach`、`hand_xiaoman_reach`、`hand_zhoushu_cup`、`needle_pouch_compass`、`cuff_stitch_closeup`）。
- `cutscene_story_parts.png` + `cutscene_story_parts.clip`：共同序章 P01–P04 与北塔结局 F03/M03 组件（窗纸、父掌、滚碗、门栓、暖汤碗、登记簿、毛笔、柜门等）。
- `cutscene_well_museum.png` + `cutscene_well_museum.clip`：双通关水井反光（E01）与现代纪念展厅玻璃柜/黄铜西窗灯/指南针展品（E02）。
- `cg_g05_reunion.png`（960 × 540）：城门风台 G05 周戍脱险归来特写全幅 CG。
- `cg_tower_desk_cold.png` / `cg_tower_desk_warm.png`（960 × 540）：北塔值夜室 F03 寒窗空行 / M03 暖灯团圆成对全幅 CG。
- `bg_museum_hall.png`（1024 × 576）：现代海防纪念馆西厅高顶晨光全幅背景。

### Phase 3：2.5D 玩法道具、拓展角色帧、战斗特效与四大战役场景底图
- `props_ming.png`（1024 × 240）+ `props_ming.clip`：8 类明代场景道具（窗板 `window_board`、架设残盾 `braced_shield`、村口瓶架 `bottle_rack`、草束试射靶 `target_dummy`、卷落木帘 `curtain`、石井栏 `well_curb`、竹筐墙 `basket_wall`、军粮麻袋 `grain_sack`）与 8 类拾取图标（`pickup_wood` / `bell` / `scrap` / `wedge` / `ammo` / `shield` / `pass` / `quickbelt`）。
- `actors_extra.png`（1024 × 288）+ `actors_extra.clip`：三类精英倭寇正反态（藤盾手 `enemy_shield_*`、破障斧手 `enemy_breaker_*`、朱缨头领 `enemy_leader_*`）、北塔值夜守卒（`tower_guard_lantern` / `tower_guard_write`）以及周戍与小满合体精灵（牵手 `duo_hand_walk`、背负待机/奔跑/持铳射 `duo_carry_idle` / `run` / `fire`）。
- `vfx_craft_art.png`（1024 × 480）+ `vfx_craft_art.clip`：黑火药枪口爆焰 `vfx_muzzle_blast`、火药硝烟 `vfx_smoke_plume`、木石碎屑爆裂 `vfx_debris_burst`、安全工台改制鸟铳插画（`craft_lantern_gun` / `craft_echo_gun`）及换弹连线小满指路手 `reload_child_finger`。
- 四幅 640 × 360 专属战役场景底图：`bg_crossroad_drygoods.png`（十字街与布行）、`bg_archway_yard.png`（石牌楼与候检院）、`bg_granary.png`（军粮棚）、`bg_escort_ridge.png`（城外护送山道与远方北塔）。
## 明月绘卷 · 像素幻灯片与扩展像素图集（`feature/pixel-slideshow-overhaul`）

为全面消除过场动画、伪 3D 低模几何块及实机叠层中的生硬矢量几何绘图，本分支使用 AI 图像生成辅助绘制 32-bit 明代像素分镜底稿，并经离线脚本像素化重采样（`BOX` 锐利降采样 + 96 色限色调色板 + 品红抠底去溢色 + 手工像素粒子/纹章绘制 + Dora `.clip` 图集打包），全部以 `TextureFilter.Point` 渲染：

- **像素幻灯片分镜（`assets/art/slides/`，共 41 张 PNG，合计约 2.5 MB）**：
  - 共同序章（P01–P02）：`p01_01_curtain.png`、`p01_02_hand.png`、`p01_03_door.png`、`p02_01_shadows.png`、`p02_02_cut.png`、`p02_03_bowl_roll.png`、`p02_04_bowl_stop.png`、`p02_05_cabinet.png`（480 × 270）
  - 青布补线袖口三联特写（P03 / P05 / G05）：`cuff_p03_01..04.png`、`cuff_p05_01..04.png`、`cuff_g05_01..04.png`（480 × 270）
  - 城门 24 秒转场四阶段背景（G01–G03）：`gate_stage_01..04.png`（320 × 180）
  - 北塔双结局与实景值夜室（F03 / M03）：`tower_porch_{f03,m03}_{closed,open}.png`、`tower_room_{f03_cold,f03_lit,m03_warm}.png`、`tower_interior_live.png`（480 × 270）
  - 双通关古井匹配剪辑与现代纪念展厅（E01 / E02）：`e01_01_well.png`、`e01_02_compass.png`、`e01_03_vitrine.png`、`e02_window_dawn.png`、`e02_return_cabinet.png`（480 × 270）及 `e02_museum_hall.png`（640 × 360 展厅全景）
  - 实机叙事小特写：`f01_sewing_memory.png`（F01 缝布回忆）、`m02_handover_lantern.png` / `m02_handover_echo.png`（M02 试握递铳，480 × 270）
- **扩展像素精灵图集（`assets/art/sprites_fe.png` + `assets/art/sprites_fe.clip`，1024 × 256，62 帧，零修改原 `sprites.clip` 58 帧与 `ui_ink.clip` 15 帧）**：
  - 角色与过场部件：背负合体（`carry_idle`、`carry_walk_a/b`、`carry_reload`）、单膝蹲背（`soldier_kneel_mount`）、门后听声（`child_listen_door`）、牵手伸臂（`soldier_hand_hold`）、北塔提灯守卒（`tower_guard_lantern`）、执笔手（`tower_brush_hand`）、换弹手势（`reload_hand_tap/trace`）、桌上袖口/热汤碗/针套指南针/提灯特写
  - 场景道具与像素特效/地皮/前景：铁盆平放与倾斜、古井石栏、城外砖拱、稻草试射靶、明式木工案、木瓶架、木制残盾、引路灯铳与回声铳、灯柱木架、木纹筹/铃纹筹、藤盾、密林树根拱、暗渠石栅、3 帧风吹红布、枪口焰、命中火星、火药烟尘、热气、溪水倒影、3 枚换弹像素印章、砖地/软土/木柱/木梁/青石板地砖及桌下木沿/桌腿/垂松枝前景剪影。

## 高帧角色动作与暗黑像素场景动效升级（`feature/dev-261127-anim-fx`）

在保持既有主角精像素人物基准（`actors-hd.png` / `art-source/characters/zhoushu.png`、`xiaoman.png`）与全部静态场景底图不变的前提下，针对动作帧数偏低、状态跳变生硬及场景静态化问题，使用 AI 图像生成辅助绘制 16 组品红底（`#FF00FF`）高帧动作与暗黑像素特效原画（存放于 `art-source/anim_v2/`），并经自动化脚本 `tools/build_anim_atlases.py`（谷底切缝 + 通道差漫水抠底 + 边缘去溢色 + 统一基准站姿缩放与脚底重心对齐 + `<= 2048×2048` 紧凑打包）生成以下运行时图集：

- **5 套新增高帧动作与暗黑像素特效图集（`assets/art/`）**：
  - `actors_zhoushu_anim.png` + `.clip`（24 帧）：周戍呼吸待机 4 帧、起跳/滞空/下落/落地缓冲 4 帧、举铳射击后坐 4 帧、掩体呼吸 2 帧、受击硬直/踉跄 2 帧、推板车发力步态 4 帧、滑铲重制关键帧 4 帧。
  - `actors_xiaoman_anim.png` + `.clip`（16 帧）：小满呼吸眨眼待机 4 帧、跳跃起落 4 帧、潜行低姿爬行 4 帧、拉车过渡/投瓶出手/受惊微颤/探头呼吸补帧 4 帧。
  - `actors_duo_anim.png` + `.clip`（24 帧）：与主角同源精像素画风的兄妹合体动作——8 帧背负奔跑、4 帧背负呼吸待机、4 帧背负举铳（小满护耳后坐）、4 帧牵手同行、4 帧单膝蹲背攀爬。
  - `actors_enemies_anim.png` + `.clip`（36 帧）：普通倭寇火器手全状态 8 帧（待机/迈步/瞄准/开火/受击/倒地）、三类精英倭寇全状态 12 帧（藤盾手 / 破障斧手 / 朱缨头领，含受击与挥斧）、高清村口拾荒者 4 帧、高清森林猎犬 4 帧、北塔值夜守卒提灯与伏案书写 8 帧。
  - `vfx_ming_fx.png` + `.clip`（26 帧，参考《重生细胞》高对比暗黑像素风）：4 帧鸟铳枪口爆焰、4 帧黑火药硝烟、命中暗朱星芒、木石碎屑、2 帧脚步/滑铲扬尘、4 帧铁火盆烈焰、2 帧摇曳灯焰、2 帧雨滴落地水花、4 帧风吹破损暗红明军战旗、2 帧飘落松叶。
- **5 套重烘焙运动图集（保持 100% 既有网格与尺寸契约）**：
  - `zhoushu-run.png`（160 格）、`zhoushu-run-transition.png`（96 格）、`zhoushu-slide.png`（64 格）、`xiaoman-run.png`（160 格）、`xiaoman-run-transition.png`（96 格）全部改由全新手绘 8 帧跑步与 4 帧滑铲原画重建，消除旧版刚体部件拼贴导致的轮廓撕裂与拖影，并显著缩减包体体积。

## 硬核明代木刻暗黑漫画过场动画（`feature/dev-261127-cutscene-anim` · V100 MiniMax H3 图生视频步进重制 · 全 10 段 237 帧）

为彻底根治早期逐格多图拼贴产生的背景漂移、跨表瞬移与人物走形问题，本分支在局域网 GPU 主机 `ubuntu-ai`（Tesla V100-SXM2-16GB + ComfyUI + `MiniMax H3 FL2VA` 8-step Turbo LoRA + V100 FP16 精确补丁）上，以定稿明代木刻暗黑漫画关键帧为首帧 / 首尾帧锚点（`896×512`，24fps 连续时空一致视频），累计生成 **18 支独立锁机位镜头视频**，经逐片人工审看后按 **8–12 FPS 步进抽帧（拍三 / 拍二）+ 轻度木刻线稿锐化 + 单镜头共享 160 色 `MEDIANCUT` 无抖动量化**导出全 10 段 **237 帧** 运行时资产（`800×450`，`assets/art/cutscenes/` 总计 56 MB，同时完整保留初版 68 帧旧槽位与标志性单帧三色冲击/0px 同心漩涡帧）：

- **风格圣经母版（`art-source/comic_cutscenes/style_master_bible.png`）**：锁定周戍、小满、核心图腾暗靛五针补线袖口与明代真器物（指南针布套、明代粗陶平口油灯盏、木骨素纸提灯、缺口粗瓷碗，杜绝西式玻璃煤油灯穿帮）。
- **共同序章 P01 / P02（`p01_f01..f22` 22 帧、`p02_f01..f33` 33 帧）**：
  - P01（22 帧，4.00s）：暗室火光透帐 → 掀帐见火 → 父亲粗手压褥撑床沿（1.78s 与床板咯吱声咬合）→ 小满坐起望门；
  - P02（33 帧，4.50s 影戏 + 1.80s 入柜）：火光剪影迫近 → 挥刀残影与 1.55s 单帧三色木刻冲击（F07）→ 倒影火星 → 缺口粗瓷碗踹飞滚地、3.88s 撞槛爆裂特写/全景与贼足踏入（F13–F25）→ 入柜贼足掠过与双门对称收窄至 1% 一线冷月（F26–F33）。
- **四镜同源五针补线袖口三联（`p03_f01..f24` 24 帧、`p05_f01..f17` 17 帧、`g05_f01..f20` 20 帧）**：
  - P03 柜边相认（24 帧，3.00s，均速 8.0 fps、拂瓷峰值 11.4 fps）：伸指试探 → 五针青布袖口入画 → 拂落碎瓷爆发 → 抽袖翻掌 → 小手轻触 → 温情拢指护握；
  - P05 城门送别（17 帧，峰值 11 fps）：紧拽袖口 → 兄长轻捏回护 → 抽袖撤离 → 城闸骤降与 0.72 单帧三色落门冲击（F10）→ 尘烟震荡空手松指；
  - G05 风台重逢（20 帧，交互伸袖 8 帧 + 抬镜重逢 12 帧）：长按跟随伸袖合握 → 顺臂/肩/下颌连续抬镜至周戍露脸开口与暖笑点头。
- **城门 24 秒转景与非阻塞漫画插格（`gate_f01..f10` 10 阶、`f01_f01..f12` 12 帧、`m02_lantern_f01..f12` 12 帧、`m02_echo_f01..f11` 11 帧）**：
  - G01–G04（10 阶锁机位平滑叠化）：暗城门 → 月光斜束与雾漫青砖 → 临水栈桥与远山城墙显形 → 圆月破云与北望台远方暖灯点亮；
  - F01 缝布闪回（12 帧，1.50s = 8.0 fps）：明代粗陶油灯盏暖光下拇指压布、落针穿孔、顺滑拉线与抚平针脚；
  - M02 工台试握（引路灯铳 12 帧、回声铳 11 帧，1.80s）：全程锁右上方朝向递铳接手 → 举枪试重 → 木框油纸提灯燃亮 / 铸铜共鸣铃银白同心声波爆发 → 持铳就绪。
- **北塔双结局同机位配对与双通关古井/博物馆彩蛋（`f03_f01..f20` 20 帧、`m03_f01..f20` 20 帧、`e01_f01..f16` 16 帧、`e02_f01..f20` 20 帧）**：
  - F03 / M03 门廊配对（各 8 帧，1.50s）：严格同机位背影面向北塔钉木大门叩门、门缝透光、开门提灯、抬步跨槛；
  - F03 / M03 值夜室配对（各 12 帧）：F03 拂晓寒窗独端粗陶油灯盏上西窗 → 暖光渐染捧碗守望破晓；M03 暖室兄长报姓「周戍。」→ 小满放针线荷包 → 兄妹同框暖汤迎晨光（全程保持窗外冷青色至终帧破晓日出）；
  - E01 / E02 光学匹配剪辑与回柜（16 帧 + 20 帧）：E01 井水波纹 → 指南针落心 → 0px 光学中心配准（残差 `< 1.4px`）同心黑白涟漪闪切现代玻璃展柜；E02 现代西厅步至西窗 → 五针补线手转灯唤起破晓古井倒影 → 实木轻叩闭环切回明初厨柜缝五针补线袖口守望。

## 角色生物力学重构与打击手感升级（`feature/dev-261127-character-motion` · V3.1 14 关节精像素 + 3D 17 关节）

在完整兼容既有图集尺寸/步态契约与明代写实色调的前提下，彻底重制全角色 2D/3D 动作管线与操控体感（脚本真源：`tools/build_character_motion_v3.py`、`tools/build-xiaoman-character.py`、`tools/build-xiaoman-props.py`）：

- **14 关节生物力学精像素管线（`tools/build_character_motion_v3.py`）**：
  - 吸收 `48072a0` 的 `art-source/characters/zhoushu-hold.png` 与 `duo-poses.png`，全仓角色帧统一按适中精像素粒度（`step=2`，周戍约 99 逻辑像素高、小满约 72 逻辑像素高）重建 `actors-hd.png`、`actors_extra.png` 及全部动作序列，彻底消除跨图集清晰度与色调跳变。
  - 拆分头/颈/躯干/远近大臂小臂/远近大腿小腿/腰带/背囊/刀鞘共 14 关节，引入真交替步态相位（着地缓冲/蹬伸/滞空/收腿，零单腿前摆）、躯干微倾与头颈稳定补偿，并重烘焙 5 套高帧运动网格（`zhoushu-run.png` 160 格、`zhoushu-run-transition.png` 96 格、`zhoushu-slide.png` 64 格、`xiaoman-run.png` 160 格、`xiaoman-run-transition.png` 96 格，全部 `<= 2048×2048`）。
  - **周戍高帧动作与上下身分离多角度瞄准（`actors_zhoushu_anim.png` + `.clip`，42 帧）**：新增起跳蓄力（`zs_jump_antic`）、冲刺落地接跑（`zs_land_run`）、急停刹步 2 帧（`zs_brake_0..1`）、高速急转 2 帧（`zs_turn_0..1`）、站立/8 帧跑动下身（`zs_aim_stand_body` / `zs_aim_lower_0..7`，支持后退步倒播）与 3 款明式火器独立持铳上臂组件（鸟铳 `zs_aim_arms_musket`、引路灯铳 `zs_aim_arms_lantern`、回声铳 `zs_aim_arms_echo`），配合 `Script/watch/fe/renderer/cloth_ribbon.ts` 实时 Verlet 铁盔红缨与靛青抹额飘带。
  - **小满与兄妹双人合体（`actors_xiaoman_anim.png` 21 帧、`actors_duo_anim.png` 30 帧）**：小满潜行爬行扩充至 6 帧真手足交替（`xm_crawl_0..5`）并补齐 `xm_land_run` / `xm_brake_0` / `xm_turn_0` 与双髻红发带实时物理；双人合体升级至 8 帧真交替牵手同行（`duo_hand_walk_0..7`）、2 帧牵手待机、8 帧背负奔跑（`duo_carry_run_0..7`）、4 帧背负呼吸、4 帧背负举铳与 4 帧单膝蹲背。
  - **全敌兵与 NPC 生物力学扩帧（`actors_enemies_anim.png` + `.clip`，75 帧）**：火器手/藤盾手/破障斧手/朱缨头领/村口拾荒者均扩充为 4 帧真交替步伐与 2 帧递进倒地（`*_fall_0..1`），破障斧手升级为 4 阶段重劈（`windup` / `windup_peak` / `cleave` / `recover`），森林猎犬升级为 6 帧旋转奔袭（`dog_run_0..5`）与 4 帧巡逻步，北塔值夜守卒升级为 4 帧提灯与 4 帧伏案书写。
- **3D 纯体素角色与 NPC 升级（`assets/xiaoman3d/*.glb`）**：
  - `xiaoman.glb` 骨骼由 13 节点升级至 18 节点（含独立肘关节 `forearm_L/R`、膝关节 `shin_L/R`、独立惯性摇摆斜挎包 `satchel`，`hand_R_socket` 挂接于右前臂），完整保留 13 套命名动画并全部升级为高采样真实弯膝屈肘生物力学曲线（深蹲真弯膝 `< 0.44m`，彻底移除骨盆 Y 轴压扁），配合 `xiaoman3d_actor.ts` 弯道侧倾、加减速重心前倾与体积守恒起落弹簧。
  - `scavenger.glb`（新增肘膝关节）、`dog.glb`（4 拍巡逻与旋转奔袭脊柱屈伸）、`guard.glb` 同步完成 3D 动作重制。
