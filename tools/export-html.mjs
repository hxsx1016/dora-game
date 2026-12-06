#!/usr/bin/env node
/**
 * 《向西守望》Dora SSR Web 导出与打包工具（零私有 bundle 依赖，跨 Linux / macOS / CI 通用）。
 *
 * 目录布局参考 Windows 便携包（tools/make-windows-pack.sh）：根目录保持极简清晰，引擎、分片资产、
 * 品牌图标与第三方许可统一收拢在 runtime/ 子目录中：
 *   1. server（默认）：静态网站部署包（根目录仅留 index.html、.nojekyll、site.webmanifest、
 *      README.md、LICENSE、LICENSE-ASSETS.md 与 runtime/，适用于 GitHub Pages / 任意 HTTPS 静态站点）；
 *   2. html：离线游玩包（ZIP 解压即得单层目录 WestwardWatch-Web/，根目录仅留 WestwardWatch.html、
 *      README.md、LICENSE、LICENSE-ASSETS.md 与 runtime/，双击 WestwardWatch.html 即可离线启动）；
 *   3. both：同时导出 server 与 html 两个目录及对应 ZIP。
 *
 * 统一品牌图标：自动从 art-source/brand/icons/web/ 注入至 runtime/icons/（favicon.ico、
 * favicon-32x32.png、apple-touch-icon.png、icon-192.png、icon-512.png），并在 server 模式生成
 * 根目录 PWA site.webmanifest。
 *
 * 用法：
 *   node tools/export-html.mjs [选项]
 *     --mode server|html|both     导出模式（默认 server）
 *     --out-dir <dir>             输出根目录（默认 $BUILD_SCRATCH_ROOT/2026gamejam/web-dist）
 *     --runtime-dir <dir>         显式指定 Dora web-player 目录（亦可设 DORA_WEB_RUNTIME_DIR / DORA_APP）
 *     --version <ver>             版本标识（默认取 git describe 或 dev）
 *     --no-zip                    只组装目录，不生成 ZIP
 */

import crypto from "node:crypto";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import zlib from "node:zlib";
import { execFileSync } from "node:child_process";
import { fileURLToPath } from "node:url";

const PROJECT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "..");

const RUNTIME_DIR = "runtime";
const HTML_PACK_FOLDER = "WestwardWatch-Web";
const HTML_ENTRY_FILE = "WestwardWatch.html";
const SERVER_ENTRY_FILE = "index.html";

const RUNTIME_BINARY_NAMES = [
    "dora-player-runtime.js",
    "dora-player-runtime.wasm",
    "dora-player-runtime.data",
    "dora-web-features.json",
    "audio-worklet.js",
    "dora-audio-mixer.wasm",
];

const RUNTIME_LICENSE_NAMES = [
    "LICENSE-Dora.txt",
    "LICENSES.3rdparty.md",
    "NOTICE.txt",
];

// 与上游 runtime.json 逐项校验的完整核心清单（dora-logo.png 仅作上游完整性校验，不随包分发）
const RUNTIME_CORE_NAMES = [
    ...RUNTIME_BINARY_NAMES,
    "dora-logo.png",
    "runtime.json",
    ...RUNTIME_LICENSE_NAMES,
];

const WEB_BRAND_ICON_NAMES = [
    "favicon.ico",
    "favicon-32x32.png",
    "apple-touch-icon.png",
    "icon-192.png",
    "icon-512.png",
];

const SERVER_ALLOWED_ROOT_ENTRIES = [
    SERVER_ENTRY_FILE,
    ".nojekyll",
    "site.webmanifest",
    "README.md",
    "LICENSE",
    "LICENSE-ASSETS.md",
    RUNTIME_DIR,
];

const HTML_ALLOWED_ROOT_ENTRIES = [
    HTML_ENTRY_FILE,
    "README.md",
    "LICENSE",
    "LICENSE-ASSETS.md",
    RUNTIME_DIR,
];

const enc = (str) => new Uint8Array(Buffer.from(str, "utf8"));
const dec = (bytes) => Buffer.from(bytes).toString("utf8");
const sha256 = (bytes) => crypto.createHash("sha256").update(bytes).digest("hex");

function defaultOutDir() {
    const scratchRoot = process.env.BUILD_SCRATCH_ROOT || path.join(os.homedir(), ".build");
    return path.join(scratchRoot, "2026gamejam", "web-dist");
}

function optionValue(arg, value) {
    if (!value?.trim() || value.startsWith("--") || value === "-h") {
        throw new Error(`参数 ${arg} 缺少值`);
    }
    return value;
}

function parseArgs(argv) {
    const opts = {
        mode: "server",
        outDir: defaultOutDir(),
        runtimeDir: "",
        version: "",
        zip: true,
    };
    for (let i = 0; i < argv.length; i++) {
        const arg = argv[i];
        if (arg === "--mode") {
            opts.mode = optionValue(arg, argv[++i]);
        } else if (arg === "--out-dir") {
            opts.outDir = path.resolve(optionValue(arg, argv[++i]));
        } else if (arg === "--runtime-dir") {
            opts.runtimeDir = path.resolve(optionValue(arg, argv[++i]));
        } else if (arg === "--version") {
            opts.version = optionValue(arg, argv[++i]);
        } else if (arg === "--no-zip") {
            opts.zip = false;
        } else if (arg === "-h" || arg === "--help") {
            console.log(
                "用法: node tools/export-html.mjs [--mode server|html|both] [--out-dir <dir>] [--runtime-dir <dir>] [--version <ver>] [--no-zip]",
            );
            process.exit(0);
        } else {
            throw new Error(`未知参数: ${arg}`);
        }
    }
    if (!["server", "html", "both"].includes(opts.mode)) {
        throw new Error(`不支持的 --mode: ${opts.mode}（可选 server | html | both）`);
    }
    if (!opts.version) {
        try {
            opts.version = execFileSync("git", ["-C", PROJECT, "describe", "--tags", "--always"], {
                encoding: "utf8",
                stdio: ["ignore", "pipe", "ignore"],
            }).trim();
        } catch {
            opts.version = "dev";
        }
    }
    if (/[/\\]/.test(opts.version)) {
        throw new Error(`版本标识不能包含路径分隔符: ${opts.version}`);
    }
    return opts;
}

function hasRuntimeMarker(dir) {
    if (!dir || !fs.existsSync(dir)) return false;
    return (
        fs.existsSync(path.join(dir, "runtime.json")) ||
        fs.existsSync(path.join(dir, "runtime.json.gz"))
    );
}

function resolveRuntimeDir(explicitDir) {
    if (explicitDir) {
        if (!hasRuntimeMarker(explicitDir)) {
            throw new Error(`指定的 --runtime-dir 中找不到 Dora Web 运行时清单: ${explicitDir}`);
        }
        return explicitDir;
    }
    const home = process.env.HOME ?? "";
    const doraApp = process.env.DORA_APP ?? "";
    const candidates = [
        process.env.DORA_WEB_RUNTIME_DIR,
        doraApp ? path.join(doraApp, "Contents/Resources/www/web-player") : "",
        doraApp ? path.join(doraApp, "usr/share/dora-ssr/Assets/www/web-player") : "",
        doraApp ? path.join(doraApp, "www/web-player") : "",
        doraApp ? path.join(doraApp, "web-player") : "",
        doraApp,
        path.join(home, ".local/opt/dora-ssr/squashfs-root/usr/share/dora-ssr/Assets/www/web-player"),
        "/usr/share/dora-ssr/Assets/www/web-player",
        "/Applications/Dora.app/Contents/Resources/www/web-player",
        "/Applications/Dora SSR.app/Contents/Resources/www/web-player",
        path.join(home, "Applications/Dora.app/Contents/Resources/www/web-player"),
    ].filter(Boolean);

    for (const dir of candidates) {
        if (hasRuntimeMarker(dir)) {
            return dir;
        }
    }
    throw new Error(
        "找不到 Dora SSR web-player 运行时目录。请通过 --runtime-dir 或环境变量 DORA_WEB_RUNTIME_DIR / DORA_APP 指定。",
    );
}

function readRuntimeFile(runtimeDir, name) {
    const plain = path.join(runtimeDir, name);
    const gz = plain + ".gz";
    if (fs.existsSync(plain)) {
        return new Uint8Array(fs.readFileSync(plain));
    }
    if (fs.existsSync(gz)) {
        return new Uint8Array(zlib.gunzipSync(fs.readFileSync(gz)));
    }
    throw new Error(`缺少 Dora Web 运行时文件: ${name}（目录: ${runtimeDir}）`);
}

function loadAndVerifyRuntime(runtimeDir) {
    const files = {};
    for (const name of RUNTIME_CORE_NAMES) {
        files[name] = readRuntimeFile(runtimeDir, name);
    }
    const runtimeIndex = JSON.parse(dec(files["runtime.json"]));
    for (const [name, data] of Object.entries(files)) {
        if (name === "runtime.json") continue;
        const meta = runtimeIndex.files?.[name];
        if (!meta) {
            throw new Error(`运行时清单缺少文件记录: ${name}`);
        }
        if (data.length !== meta.size) {
            throw new Error(`运行时文件大小不符 ${name}: ${data.length} != ${meta.size}`);
        }
        const actualSha = sha256(data);
        if (actualSha !== meta.sha256) {
            throw new Error(`运行时文件 SHA-256 校验失败 ${name}: ${actualSha} != ${meta.sha256}`);
        }
    }
    const features = JSON.parse(dec(files["dora-web-features.json"]));
    if (features.activeProfile !== "dora-preset") {
        throw new Error(`Web 运行时 profile 必须为 dora-preset，当前为: ${features.activeProfile}`);
    }
    return { files, runtimeIndex };
}

/**
 * 裁剪 Web Player 运行时自带的引擎默认字体（/builtin/Font/*，约 16.6 MiB）。
 *
 * 游戏全部文字使用 assets/font 下自有字库（Windows 便携包同样物理删除引擎 Font/），
 * 该字体只作引擎兜底，占用 dora-player-runtime.data 的 96%。这里在运行时清单校验通过后、
 * 重新分包前移除对应字节段，并同步重写 loadPackage 的文件偏移表与包尺寸。
 * 返回释放的原始字节数；如运行时格式变化则直接报错，避免静默产出坏包。
 */
function trimRuntimeBuiltinFonts(runtimeFiles) {
    const dataName = "dora-player-runtime.data";
    const runtimeName = "dora-player-runtime.js";
    const data = runtimeFiles[dataName];
    const runtimeText = dec(runtimeFiles[runtimeName]);
    const match = runtimeText.match(/loadPackage\(\{files:\[(.*?)\],remote_package_size:(\d+)\}\)/s);
    if (!match) {
        throw new Error("dora-player-runtime.js 缺少可识别的 loadPackage 文件表，无法裁剪内置字体");
    }
    const items = [...match[1].matchAll(/\{filename:"([^"]+)",start:(\d+),end:(\d+)\}/g)].map((m) => ({
        filename: m[1],
        start: Number(m[2]),
        end: Number(m[3]),
    }));
    const kept = items.filter((item) => !item.filename.startsWith("/builtin/Font/"));
    const removed = items.filter((item) => item.filename.startsWith("/builtin/Font/"));
    if (removed.length === 0 || kept.length === 0) {
        throw new Error("Web Player 运行时内置字体结构与预期不符，拒绝裁剪");
    }
    if (data.length !== Number(match[2])) {
        throw new Error(`dora-player-runtime.data 尺寸与清单不一致: ${data.length} != ${match[2]}`);
    }
    const removedBytes = removed.reduce((sum, item) => sum + (item.end - item.start), 0);
    const rebuilt = new Uint8Array(data.length - removedBytes);
    const newItems = [];
    let cursor = 0;
    for (const item of kept) {
        const chunk = data.subarray(item.start, item.end);
        rebuilt.set(chunk, cursor);
        newItems.push({ filename: item.filename, start: cursor, end: cursor + chunk.length });
        cursor += chunk.length;
    }
    const newBody = newItems
        .map((item) => `{filename:${JSON.stringify(item.filename)},start:${item.start},end:${item.end}}`)
        .join(",");
    const newRuntime =
        runtimeText.slice(0, match.index) +
        `loadPackage({files:[${newBody}],remote_package_size:${rebuilt.length}})` +
        runtimeText.slice(match.index + match[0].length);
    runtimeFiles[dataName] = rebuilt;
    runtimeFiles[runtimeName] = enc(newRuntime);
    return removedBytes;
}

function loadWebBrandIcons() {
    const iconDir = path.join(PROJECT, "art-source", "brand", "icons", "web");
    const icons = {};
    for (const name of WEB_BRAND_ICON_NAMES) {
        const abs = path.join(iconDir, name);
        if (!fs.existsSync(abs)) {
            throw new Error(`缺少统一 Web 品牌图标: art-source/brand/icons/web/${name}`);
        }
        icons[`${RUNTIME_DIR}/icons/${name}`] = new Uint8Array(fs.readFileSync(abs));
    }
    const manifestBytes = enc(
        JSON.stringify(
            {
                name: "向西守望",
                short_name: "向西守望",
                description: "明初温州宁村所双线叙事游戏 · 局外人出品",
                start_url: "./",
                display: "fullscreen",
                background_color: "#0a0c12",
                theme_color: "#0a0c12",
                icons: [
                    { src: `${RUNTIME_DIR}/icons/icon-192.png`, sizes: "192x192", type: "image/png" },
                    { src: `${RUNTIME_DIR}/icons/icon-512.png`, sizes: "512x512", type: "image/png" },
                ],
            },
            null,
            2,
        ) + "\n",
    );
    return { icons, manifestBytes };
}

function loadWebPackReadme() {
    const readmePath = path.join(PROJECT, "tools", "web-pack-README.md");
    if (!fs.existsSync(readmePath)) {
        throw new Error("缺少网页包说明模板: tools/web-pack-README.md");
    }
    return new Uint8Array(fs.readFileSync(readmePath));
}

function resolveGitCommitShort() {
    try {
        return execFileSync("git", ["-C", PROJECT, "rev-parse", "--short", "HEAD"], {
            encoding: "utf8",
            stdio: ["ignore", "pipe", "ignore"],
        }).trim() || "unknown";
    } catch {
        return "unknown";
    }
}

function buildVersionTxt(format, version, runtimeIndex, commit) {
    return [
        version,
        "target=web",
        `format=${format}`,
        `engine=Dora SSR v${runtimeIndex.engineVersion}`,
        "layout=entry-runtime",
        `commit=${commit}`,
        "",
    ].join("\n");
}

/**
 * 严格白名单收集游戏运行时文件（与 tools/make-windows-pack.sh / tools/make-android-pack.sh 对齐）：
 * - init.lua
 * - Script/watch/**\/*.lua（排除调试用 testdrive.lua）
 * - assets/**（排除隐藏文件、macOS AppleDouble 与说明文档 *.md）
 */
function collectGameFiles() {
    const out = {};

    const initPath = path.join(PROJECT, "init.lua");
    if (!fs.existsSync(initPath)) {
        throw new Error("缺少 init.lua：请先执行 Dora TS 编译（Dora cli build --lang ts）。");
    }
    out["init.lua"] = new Uint8Array(fs.readFileSync(initPath));

    const excludedTargetDirs = new Set([
        "Script/watch/targets/windows",
        "Script/watch/targets/android",
        "Script/watch/targets/handheld",
    ]);

    function walkLua(dir, relPrefix) {
        for (const ent of fs.readdirSync(dir, { withFileTypes: true })) {
            if (ent.name.startsWith(".")) continue;
            const abs = path.join(dir, ent.name);
            const rel = `${relPrefix}/${ent.name}`;
            if (ent.isDirectory()) {
                if (excludedTargetDirs.has(rel)) continue;
                walkLua(abs, rel);
            } else if (ent.isFile() && ent.name.endsWith(".lua")) {
                if (rel === "Script/watch/testdrive.lua") continue;
                out[rel] = new Uint8Array(fs.readFileSync(abs));
            }
        }
    }

    function walkAssets(dir, relPrefix) {
        for (const ent of fs.readdirSync(dir, { withFileTypes: true })) {
            if (ent.name.startsWith(".") || ent.name === "Thumbs.db") continue;
            const abs = path.join(dir, ent.name);
            const rel = `${relPrefix}/${ent.name}`;
            if (ent.isDirectory()) {
                walkAssets(abs, rel);
            } else if (ent.isFile()) {
                if (ent.name.toLowerCase().endsWith(".md")) continue;
                if (rel === "assets/xiaoman3d/manifest.json") continue;
                out[rel] = new Uint8Array(fs.readFileSync(abs));
            }
        }
    }

    const watchDir = path.join(PROJECT, "Script", "watch");
    const assetsDir = path.join(PROJECT, "assets");
    if (!fs.existsSync(watchDir) || !fs.existsSync(assetsDir)) {
        throw new Error("项目结构不完整：缺少 Script/watch 或 assets 目录。");
    }
    walkLua(watchDir, "Script/watch");
    walkAssets(assetsDir, "assets");

    // 静态绑定 Web 全包含目标，避免运行时动态字符串拼接与无用端分支
    out["Script/watch/target.lua"] = enc(
        [
            "local ____exports = {}",
            "local ____target",
            "function ____exports.resolveTargetId()",
            '\treturn "web"',
            "end",
            "function ____exports.resetActiveTarget()",
            "end",
            "function ____exports.getActiveTarget()",
            "\tif not ____target then",
            '\t\t____target = require("Script.watch.targets.web.index").TARGET',
            "\tend",
            "\treturn ____target",
            "end",
            "return ____exports",
            "",
        ].join("\n"),
    );

    for (const required of [
        "init.lua",
        "Script/watch/app.lua",
        "Script/watch/npc_nav.lua",
        "Script/watch/target.lua",
        "Script/watch/target_types.lua",
        "Script/watch/platform.lua",
        "Script/watch/platform_mobile.lua",
        "Script/watch/controls_config.lua",
        "Script/watch/input.lua",
        "Script/watch/input/input_seq.lua",
        "Script/watch/input/tri_mode_arbiter.lua",
        "Script/watch/input/tri_mode_driver.lua",
        "Script/watch/input/kbm_core.lua",
        "Script/watch/input/aim_assist.lua",
        "Script/watch/input/gamepad_core.lua",
        "Script/watch/input/touch_core.lua",
        "Script/watch/input/touch_interact_meta.lua",
        "Script/watch/input/touch_hud_landscape.lua",
        "Script/watch/input/touch_hud_portrait.lua",
        "Script/watch/targets/web/index.lua",
        "Script/watch/fe/frontend.lua",
        "Script/watch/fe/renderer/anim_controller.lua",
        "Script/watch/fe/renderer/cloth_ribbon.lua",
        "Script/watch/fe/renderer/scene_fx.lua",
        "Script/watch/fe/scenes/dark_pixel_assets.lua",
        "Script/watch/fe/scenes/xiaoman3d.lua",
        "Script/watch/fe/scenes/xiaoman3d_actor.lua",
        "Script/watch/fe/scenes/xiaoman3d_camera.lua",
        "Script/watch/fe/scenes/xiaoman3d_entities.lua",
        "Script/watch/fe/scenes/xiaoman3d_tower.lua",
        "Script/watch/fe/scenes/xiaoman3d_vfx.lua",
        "assets/xiaoman3d/gate.glb",
        "assets/xiaoman3d/outside.glb",
        "assets/xiaoman3d/village.glb",
        "assets/xiaoman3d/forest.glb",
        "assets/xiaoman3d/tower.glb",
        "assets/xiaoman3d/xm_world_0.glb",
        "assets/xiaoman3d/xm_world_1.glb",
        "assets/xiaoman3d/xm_world_2.glb",
        "assets/xiaoman3d/xm_world_3.glb",
        "assets/xiaoman3d/xm_world_4.glb",
        "assets/xiaoman3d/xiaoman.glb",
        "assets/xiaoman3d/scavenger.glb",
        "assets/xiaoman3d/dog.glb",
        "assets/xiaoman3d/guard.glb",
        "assets/xiaoman3d/cart.glb",
        "assets/xiaoman3d/bottle.glb",
        "assets/xiaoman3d/basin.glb",
        "assets/xiaoman3d/door.glb",
        "assets/xiaoman3d/door_ext.glb",
        "assets/xiaoman3d/lantern.glb",
        "assets/xiaoman3d/ledger.glb",
        "assets/xiaoman3d/pouch.glb",
        "assets/xiaoman3d/brush.glb",
        "assets/xiaoman3d/bowl.glb",
        "assets/xiaoman3d/gate_door.glb",
        "assets/xiaoman3d/gate_cloth.glb",
        "assets/xiaoman3d/latch.glb",
        "assets/xiaoman3d/grass.glb",
        "assets/xiaoman3d/twig.glb",
        "assets/xiaoman3d/bough.glb",
        "assets/xiaoman3d/sky_backdrop.glb",
        "assets/xiaoman3d/distant_tower.glb",
        "assets/xiaoman3d/vfx_orb.glb",
        "assets/xiaoman3d/vfx_ring.glb",
        "assets/xiaoman3d/vfx_shard.glb",
        "assets/art/title.png",
        "assets/art/tex_diorama_ming.clip",
        "assets/art/tex_diorama_ming.png",
        "assets/art/diorama_cutouts.clip",
        "assets/art/diorama_cutouts.png",
        "assets/art/cutscene_cuff_rig.clip",
        "assets/art/cutscene_cuff_rig.png",
        "assets/art/props_ming.clip",
        "assets/art/props_ming.png",
        "assets/art/actors_extra.clip",
        "assets/art/actors_extra.png",
        "assets/art/vfx_craft_art.clip",
        "assets/art/vfx_craft_art.png",
        "assets/art/bg_escort_ridge.png",
        "assets/art/props_second_half.clip",
        "assets/art/props_second_half.png",
        "assets/art/scene_dark_pixel.clip",
        "assets/art/scene_dark_pixel.png",
        "assets/art/actors_zhoushu_anim.clip",
        "assets/art/actors_zhoushu_anim.png",
        "assets/art/actors_xiaoman_anim.clip",
        "assets/art/actors_xiaoman_anim.png",
        "assets/art/actors_duo_anim.clip",
        "assets/art/actors_duo_anim.png",
        "assets/art/actors_enemies_anim.clip",
        "assets/art/actors_enemies_anim.png",
        "assets/art/vfx_ming_fx.clip",
        "assets/art/vfx_ming_fx.png",
        "assets/art/brand/app_icon.png",
        "assets/art/brand/game_logo_h.png",
        "assets/art/brand/game_logo_v.png",
        "assets/art/brand/team_logo_dark.png",
        "assets/font/lxgw-neo-zhisong.ttf",
    ]) {
        if (!out[required]) {
            throw new Error(`白名单产物缺少关键运行文件: ${required}`);
        }
    }
    for (const key of Object.keys(out)) {
        if (
            key.startsWith("Script/watch/targets/windows/") ||
            key.startsWith("Script/watch/targets/android/") ||
            key.startsWith("Script/watch/targets/handheld/")
        ) {
            throw new Error(`Web 白名单意外包含非 Web 目标文件: ${key}`);
        }
    }
    return out;
}

/** 生成兼容 Dora SSR Web Player 契约的宋明水墨响屏壳页面（兼顾键鼠、手柄与多点触屏）。 */
function buildIndexHtml(format, version) {
    const isHtml = format === "html";
    const loaderScript = isHtml ? `${RUNTIME_DIR}/html-loader.js` : `${RUNTIME_DIR}/dora-player-runtime.js`;
    const entryFileName = isHtml ? HTML_ENTRY_FILE : SERVER_ENTRY_FILE;
    const escapedVersion = String(version).replace(/[<>&"]/g, "");
    const manifestLink = isHtml ? "" : '\n\t<link rel="manifest" href="site.webmanifest">';
    const serverModuleConfig = isHtml
        ? ""
        : `\n\t\t\tdoraManifestUrl: "${RUNTIME_DIR}/dora-web-manifest.json",\n\t\t\tlocateFile: function(file, prefix) {\n\t\t\t\treturn new URL(file, prefix || runtimeBase).href;\n\t\t\t},`;
    const loaderErrorMessage = JSON.stringify(
        isHtml
            ? `未找到完整的游戏运行文件（${RUNTIME_DIR} 目录缺失或不完整）。请先将压缩包完整解压到本地文件夹，再双击 ${entryFileName} 启动游戏。`
            : `无法载入游戏运行时（${RUNTIME_DIR}/dora-player-runtime.js），请检查静态站点部署文件是否完整并刷新重试。`,
    );
    return `<!doctype html>
<html lang="zh-CN" data-dora-state="booting">
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width,initial-scale=1,maximum-scale=1,user-scalable=no,viewport-fit=cover">
	<meta name="theme-color" content="#0a0c12">
	<meta name="apple-mobile-web-app-capable" content="yes">
	<meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">
	<link rel="icon" href="${RUNTIME_DIR}/icons/favicon.ico" sizes="any">
	<link rel="icon" type="image/png" sizes="32x32" href="${RUNTIME_DIR}/icons/favicon-32x32.png">
	<link rel="apple-touch-icon" href="${RUNTIME_DIR}/icons/apple-touch-icon.png">${manifestLink}
	<title>向西守望 · 网页版</title>
	<style>
		html, body {
			width: 100%;
			height: 100%;
			height: 100dvh;
			margin: 0;
			padding: 0;
			box-sizing: border-box;
			overflow: hidden;
			background: #0a0c12;
			overscroll-behavior: none;
			touch-action: none;
			user-select: none;
			-webkit-user-select: none;
			-webkit-touch-callout: none;
			-webkit-tap-highlight-color: transparent;
		}
		body {
			padding: env(safe-area-inset-top, 0px) env(safe-area-inset-right, 0px) env(safe-area-inset-bottom, 0px) env(safe-area-inset-left, 0px);
		}
		canvas {
			display: block;
			width: 100%;
			height: 100%;
			touch-action: none;
			outline: none;
		}
		canvas:focus {
			outline: none;
		}
		#status {
			position: fixed;
			inset: 0;
			display: grid;
			place-items: center;
			padding: env(safe-area-inset-top, 16px) env(safe-area-inset-right, 16px) env(safe-area-inset-bottom, 16px) env(safe-area-inset-left, 16px);
			color: #ece6d8;
			background: radial-gradient(circle at 50% 38%, #161b28 0%, #0b0d14 72%, #07080d 100%);
			font: 14px "LXGW WenKai", "Noto Serif SC", "Songti SC", "STSong", Georgia, serif;
		}
		#status-content {
			width: min(360px, calc(100% - 40px));
			text-align: center;
		}
		#engine-brand {
			display: flex;
			flex-direction: column;
			align-items: center;
			gap: 10px;
			margin-bottom: 22px;
		}
		#engine-logo {
			display: block;
			width: 80px;
			height: 80px;
			object-fit: contain;
			border-radius: 16px;
			box-shadow: 0 8px 26px rgba(0, 0, 0, 0.45);
		}
		#game-title {
			margin: 0;
			font-size: 30px;
			font-weight: 500;
			letter-spacing: 0.36em;
			text-indent: 0.36em;
			color: #f3ede0;
		}
		#game-sub {
			margin: 0;
			font-size: 12px;
			letter-spacing: 0.14em;
			color: #9ba3b4;
		}
		#status-message {
			min-height: 1.5em;
			font-size: 12px;
			line-height: 1.6;
			color: #b7becb;
			overflow-wrap: anywhere;
		}
		[hidden] { display: none !important; }
		#storage-wait { margin-top: 16px; line-height: 1.6; font-size: 12px; color: #cbd1dc; }
		#storage-wait button {
			margin: 6px 4px 0;
			padding: 8px 14px;
			border: 1px solid rgba(216, 171, 92, 0.55);
			border-radius: 4px;
			background: rgba(20, 24, 34, 0.92);
			color: #f3ede0;
			cursor: pointer;
		}
		#progress-track {
			height: 4px;
			margin-top: 14px;
			overflow: hidden;
			border-radius: 2px;
			background: rgba(255, 255, 255, 0.12);
		}
		#progress-bar {
			width: 100%;
			height: 100%;
			border-radius: inherit;
			background: linear-gradient(90deg, #b83a38 0%, #d8ab5c 100%);
			transform: scaleX(0);
			transform-origin: left;
			transition: transform 120ms ease-out;
		}
		#game-meta {
			margin-top: 16px;
			font-size: 11px;
			color: rgba(164, 173, 190, 0.72);
			letter-spacing: 0.08em;
		}
		html[data-dora-progress="indeterminate"] #progress-bar {
			width: 38%;
			animation: dora-progress 1.15s ease-in-out infinite;
		}
		html[data-dora-state="faulted"] #progress-track { display: none; }
		html[data-dora-state="running"] #status,
		html[data-dora-state="stopped"] #status { display: none; }
		@keyframes dora-progress {
			from { transform: translateX(-105%); }
			to { transform: translateX(365%); }
		}
		@media (max-height: 420px) {
			#engine-brand { margin-bottom: 10px; gap: 6px; }
			#engine-logo { width: 52px; height: 52px; border-radius: 10px; }
			#game-title { font-size: 22px; }
		}
		@media (prefers-reduced-motion: reduce) {
			#progress-bar { transition: none; }
			html[data-dora-progress="indeterminate"] #progress-bar { animation-duration: 2.3s; }
		}
	</style>
</head>
<body>
	<canvas id="canvas" tabindex="0"></canvas>
	<div id="status" role="status">
		<div id="status-content">
			<div id="engine-brand">
				<img id="engine-logo" src="${RUNTIME_DIR}/icons/icon-192.png" alt="向西守望" width="80" height="80" onerror="this.hidden=true">
				<h1 id="game-title">向西守望</h1>
				<p id="game-sub">键鼠 · 触屏 · 手柄全支持 · 横竖屏自适应</p>
			</div>
			<div id="status-message">正在载入《向西守望》…</div>
			<div id="storage-wait" hidden>
				<p>本地存档正在同步，若另一标签页占用了存档请稍候或刷新页面。</p>
				<button id="storage-continue" type="button">继续等待</button>
				<button id="storage-reload" type="button">刷新页面</button>
			</div>
			<div id="progress-track"><div id="progress-bar" role="progressbar" aria-label="Loading game resources"></div></div>
			<div id="game-meta">Powered by Dora SSR · ${escapedVersion}</div>
		</div>
	</div>
	<script>
		performance.mark("dora-shell-ready");
		(function() {
			const canvas = document.getElementById("canvas");
			const focusCanvas = function() {
				try { canvas.focus({ preventScroll: true }); } catch (_) { canvas.focus(); }
			};
			canvas.addEventListener("contextmenu", function(e) { e.preventDefault(); });
			if (typeof window.PointerEvent === "function") {
				// 捕获期屏蔽移动端浏览器在 touchend 后合成的延迟兼容 mouse 事件（300ms 点击延迟等），
				// 避免 SDL2 Emscripten 误把它们当成真实鼠标从而把触屏玩家踢回键鼠；
				// 真实鼠标的 pointermove/pointerdown 会先于 mouse 事件到达并立即放行（0ms 切回键鼠）。
				const activeTouchIds = new Set();
				let lastPointerType = "";
				let lastTouchEndAt = 0;
				const COMPAT_MOUSE_GUARD_MS = 500;
				const isCompatMouseFromTouch = function(e) {
					if (e.sourceCapabilities && e.sourceCapabilities.firesTouchEvents) return true;
					if (lastPointerType === "touch") {
						if (activeTouchIds.size > 0) return true;
						if ((performance.now() - lastTouchEndAt) < COMPAT_MOUSE_GUARD_MS) return true;
					}
					return false;
				};
				canvas.addEventListener("pointerdown", function(e) {
					lastPointerType = e.pointerType || "";
					if (e.pointerType === "touch") activeTouchIds.add(e.pointerId);
					focusCanvas();
				}, { capture: true, passive: true });
				canvas.addEventListener("pointermove", function(e) {
					if (e.pointerType === "mouse" && activeTouchIds.size === 0) {
						lastPointerType = "mouse";
					}
				}, { capture: true, passive: true });
				const releaseTouchPointer = function(e) {
					if (e.pointerType === "touch") {
						activeTouchIds.delete(e.pointerId);
						lastTouchEndAt = performance.now();
					}
				};
				window.addEventListener("pointerup", releaseTouchPointer, { capture: true, passive: true });
				window.addEventListener("pointercancel", releaseTouchPointer, { capture: true, passive: true });
				window.addEventListener("blur", function() { activeTouchIds.clear(); }, { passive: true });
				for (const mouseEvt of ["mousedown", "mouseup", "mousemove"]) {
					canvas.addEventListener(mouseEvt, function(e) {
						if (isCompatMouseFromTouch(e)) {
							e.stopImmediatePropagation();
						}
					}, { capture: true });
				}
				canvas.addEventListener("touchstart", focusCanvas, { passive: true });
			} else {
				canvas.addEventListener("pointerdown", focusCanvas, { passive: true });
				canvas.addEventListener("touchstart", focusCanvas, { passive: true });
			}
			window.addEventListener("keydown", function(e) {
				if (e.code === "Space" || e.code === "ArrowUp" || e.code === "ArrowDown" || e.code === "ArrowLeft" || e.code === "ArrowRight") {
					if (document.activeElement !== canvas) focusCanvas();
				}
			});
			let resizeQueued = false;
			const syncViewportResize = function() {
				if (resizeQueued) return;
				resizeQueued = true;
				requestAnimationFrame(function() {
					resizeQueued = false;
					window.dispatchEvent(new Event("resize"));
				});
			};
			if (window.visualViewport) {
				window.visualViewport.addEventListener("resize", syncViewportResize);
			}
			window.addEventListener("orientationchange", syncViewportResize);
			document.addEventListener("fullscreenchange", syncViewportResize);
		})();
		window.doraSetProgress = function(value, detail) {
			const root = document.documentElement;
			const bar = document.getElementById("progress-bar");
			const message = document.getElementById("status-message");
			if (root.dataset.doraState === "faulted") return;
			if (detail) message.textContent = detail;
			if (!Number.isFinite(value)) {
				root.dataset.doraProgress = "indeterminate";
				bar.removeAttribute("aria-valuenow");
				return;
			}
			const progress = Math.max(0, Math.min(1, value));
			root.dataset.doraProgress = "determinate";
			bar.style.transform = "scaleX(" + progress + ")";
			bar.setAttribute("aria-valuemin", "0");
			bar.setAttribute("aria-valuemax", "100");
			bar.setAttribute("aria-valuenow", String(Math.round(progress * 100)));
		};
		window.doraSetState = function(state, detail) {
			performance.mark("dora-state-" + state);
			if (document.documentElement.dataset.doraState === "faulted") return;
			if (state === "faulted") {
				console.error("[DoraWeb] Runtime failed:", detail || "Dora SSR failed to start.");
				if (typeof Module !== "undefined") Module.doraStartupFailed = true;
			}
			if (state === "faulted" || state === "running" || state === "stopped") {
				document.getElementById("storage-wait").hidden = true;
			}
			document.documentElement.dataset.doraState = state;
			const message = document.getElementById("status-message");
			if (state === "faulted") message.textContent = detail || "引擎启动失败，请刷新或更换现代浏览器重试。";
			else if (state === "stopping") message.textContent = "正在停止引擎…";
			else if (state === "ready") window.doraSetProgress(1, "正在展开卷轴…");
			else if (state === "running") {
				try { document.getElementById("canvas").focus({ preventScroll: true }); } catch (_) {}
			}
			window.dispatchEvent(new CustomEvent("dora-statechange", { detail: { state, message: detail || "" } }));
			if (state === "running" && new URLSearchParams(location.search).has("dora-test-stop")) {
				setTimeout(function() { window.doraStop(); }, 0);
			}
		};
		window.addEventListener("dora-storage-wait", function(event) {
			const state = document.documentElement.dataset.doraState;
			document.getElementById("storage-wait").hidden = event.detail?.state !== "slow"
				|| (state !== "booting" && state !== "ready");
		});
		document.getElementById("storage-continue").addEventListener("click", function() {
			window.dispatchEvent(new Event("dora-storage-wait-continue"));
		});
		document.getElementById("storage-reload").addEventListener("click", function() {
			window.location.reload();
		});
		const runtimeBase = new URL("${RUNTIME_DIR}/", document.baseURI);
		const startupError = function(event) {
			const state = document.documentElement.dataset.doraState;
			if (state !== "booting" && state !== "ready") return;
			if (event.filename !== new URL("dora-player-runtime.js", runtimeBase).href) return;
			const error = event.error;
			window.doraSetState("faulted", String(error?.message || error || event.message || "Dora SSR failed to start."));
		};
		window.addEventListener("error", startupError);
		window.doraHandleLoaderError = function() {
			window.doraSetState("faulted", ${loaderErrorMessage});
		};
		var Module = {
			doraGodotEnabled: false,${serverModuleConfig}
			canvas: document.getElementById("canvas"),
			setStatus: function(status) {
				const match = /\\((\\d+)\\/(\\d+)\\)/.exec(status || "");
				if (match && Number(match[2]) > 0) window.doraSetProgress((Number(match[1]) / Number(match[2])) * 0.5, "正在载入引擎运行时…");
				else if (status && status !== "Running...") window.doraSetProgress(NaN, status);
			},
			doraReportProgress: function(loaded, total, detail) {
				window.doraSetProgress(total > 0 ? 0.5 + (loaded / total) * 0.48 : NaN, detail || "正在载入水墨资源…");
			},
			onRuntimeInitialized: function() { window.doraSetState("ready"); },
			onAbort: function(reason) { window.doraSetState("faulted", String(reason || "Runtime aborted")); },
			onExit: function(status) {
				if (status !== 0 && document.documentElement.dataset.doraState !== "faulted") {
					window.doraSetState("faulted", "Dora SSR exited with code " + status);
				}
			}
		};
		window.doraSetProgress(0, "正在载入引擎运行时…");
		window.doraStop = function() {
			if (document.documentElement.dataset.doraState !== "running") return false;
			window.doraSetState("stopping");
			window.DoraWebPlatform?.dispose();
			Module.ccall("dora_web_stop", null, [], []);
			return true;
		};
		window.addEventListener("dora-stop-request", window.doraStop);
	</script>
	<script src="${loaderScript}" onerror="window.doraHandleLoaderError()"></script>
</body>
</html>
`;
}

/** 游戏用 Dora Content 写文件；让两个 Web 包的用户目录在写入、改名及删除后自动同步。 */
function enableSavePersistence(bytes) {
    const runtime = dec(bytes);
    const mount = "fileSystem.mount(module.IDBFS,{},";
    if (runtime.split(mount).length !== 3) {
        throw new Error("Dora Web 运行时的静态包与离线包存档挂载点已变化");
    }
    return enc(runtime.replaceAll(mount, "fileSystem.mount(module.IDBFS,{autoPersist:true},"));
}

/** 适配离线 HTML 模式的 dora-player-runtime.js 音频路径定位钩子（与 Dora Web IDE 官方一致）。 */
function patchRuntimeForHtml(bytes) {
    let text = dec(bytes);
    for (const assetName of ["dora-audio-mixer.wasm", "audio-worklet.js"]) {
        const needle = `new URL("${assetName}",base)`;
        if (text.split(needle).length !== 2) {
            throw new Error(`dora-player-runtime.js 缺少预期定位片段: ${needle}`);
        }
        text = text.replace(needle, `Module.locateFile("${assetName}")`);
    }
    return enc(text);
}

/** 离线 HTML 引导器（与 Dora SSR v1.10.2 Web IDE 官方 html-loader.js 契约完全一致，支持 runtime/ 子目录收拢）。 */
const HTML_LOADER_FN = `async function(config) {
  'use strict';
  const root = new URL('.', document.baseURI);
  const runtimeRoot = new URL('${RUNTIME_DIR}/', root);
  const blobs = [];
  const pending = new Map();
  const queue = [];
  const cancelLoads = new Set();
  const optionalAudio = new Set(['dora-audio-mixer.wasm', 'audio-worklet.js']);
  let failure = null;
  let clearResources = () => {};
  let active = 0, loaded = 0;
  const total = Object.values(config.records).reduce((sum, file) => sum + file.size, 0);
  const checksum = async bytes => Array.from(new Uint8Array(await crypto.subtle.digest('SHA-256', bytes)), byte => byte.toString(16).padStart(2, '0')).join('');
  const fail = error => {
    if (failure) return;
    failure = error;
    for (const job of queue.splice(0)) job.reject(error);
    for (const cancel of Array.from(cancelLoads)) cancel(error);
    clearResources();
    release();
    console.error(error);
    window.doraSetState('faulted', error.message || String(error));
  };
  const release = () => { for (const url of blobs) URL.revokeObjectURL(url); blobs.length = 0; };
  window.addEventListener('pagehide', event => { if (!event.persisted) { clearResources(); release(); } });
  function pump() {
    while (!failure && active < 4 && queue.length) {
      const {name, resolve, reject} = queue.shift();
      const record = config.records[name];
      const script = document.createElement('script');
      active++;
      let delivered = false, finished = false;
      const finish = () => {
        if (finished) return;
        finished = true;
        clearTimeout(timer);
        script.remove();
        pending.delete(name);
        cancelLoads.delete(cancel);
        active--;
        pump();
      };
      const cancel = error => { reject(error); finish(); };
      const timer = setTimeout(() => { reject(new Error('Timed out loading ' + record.script)); finish(); }, optionalAudio.has(name) ? 15000 : 120000);
      cancelLoads.add(cancel);
      const decodeBase64 = encoded => {
        const raw = atob(encoded);
        if (raw.length !== record.size) throw new Error('HTML asset size mismatch: ' + name);
        const out = new Uint8Array(raw.length);
        for (let index = 0; index < raw.length; index++) out[index] = raw.charCodeAt(index);
        return out;
      };
      pending.set(name, encoded => {
        if (delivered) return;
        delivered = true;
        let bytes = null;
        try {
          bytes = decodeBase64(encoded);
        } catch (err) {
          reject(err);
          finish();
          return;
        }
        encoded = null;
        (async () => {
          if (await checksum(bytes) !== record.sha256) throw new Error('HTML asset checksum mismatch: ' + name);
          if (record.gzip) {
            if (typeof DecompressionStream !== 'function') {
              throw new Error('当前浏览器不支持 DecompressionStream，请升级浏览器后重试');
            }
            const stream = new Blob([bytes]).stream().pipeThrough(new DecompressionStream('gzip'));
            bytes = null;
            bytes = new Uint8Array(await new Response(stream).arrayBuffer());
          }
          if (failure) return;
          loaded += record.size;
          window.doraSetProgress(0.5 * loaded / total, '正在载入水墨资源…');
          resolve(bytes);
        })().catch(reject).finally(finish);
      });
      script.onload = () => { if (!delivered) { reject(new Error('Invalid HTML asset: ' + record.script)); finish(); } };
      script.onerror = () => { reject(new Error('无法加载 ' + record.script + '。请先将压缩包完整解压到本地文件夹，并保持 ${HTML_ENTRY_FILE} 与 ${RUNTIME_DIR}/ 目录在同一文件夹内。')); finish(); };
      script.src = new URL(record.script, root).href;
      document.body.appendChild(script);
    }
  }
  function read(name) {
    if (failure) return Promise.reject(failure);
    if (!Object.hasOwn(config.records, name)) return Promise.reject(new Error('Unknown HTML asset: ' + name));
    return new Promise((resolve, reject) => { queue.push({name, resolve, reject}); pump(); });
  }
  window.DoraHtmlPackage = Object.freeze({deliver: (name, encoded) => pending.get(name)?.(encoded)});
  try {
    if (!window.WebAssembly || !window.crypto?.subtle) throw new Error('Please use a modern browser with WebAssembly and Web Crypto support.');
    const names = Object.keys(config.records);
    const values = await Promise.all(names.map(name => read(name).catch(error => {
      if (!optionalAudio.has(name)) throw error;
      Module.doraAudioWorklet = false;
      console.warn('[DoraAudio] Optional worklet resource unavailable; trying legacy audio:', name, error);
      return null;
    })));
    const files = new Map(names.flatMap((name, index) => values[index] ? [[name, values[index]]] : []));
    window.DoraHtmlPackage = Object.freeze({deliver() {}});
    let preload = files.get('dora-player-runtime.data').buffer;
    clearResources = () => {
      preload = null;
      delete Module.doraSnapshot;
      delete Module.wasmBinary;
      delete Module.getPreloadedPackage;
      files.clear();
      values.length = 0;
    };
    Module.wasmBinary = files.get('dora-player-runtime.wasm');
    Module.getPreloadedPackage = () => { const bytes = preload; preload = null; return bytes; };
    Module.doraSnapshot = {manifest: config.manifest, files: config.manifest.files.map(file => ({path: file.path, bytes: files.get(decodeURIComponent(file.url))}))};
    Module.doraStorageId = 'html-' + await checksum(new TextEncoder().encode(root.href));
    const audio = new Map();
    for (const [name, type] of [['dora-audio-mixer.wasm', 'application/wasm'], ['audio-worklet.js', 'text/javascript']]) {
      if (!files.has(name)) continue;
      if (name === 'audio-worklet.js') {
        let source = '';
        for (const byte of files.get(name)) source += String.fromCharCode(byte);
        audio.set(name, 'data:text/javascript;base64,' + btoa(source));
        continue;
      }
      const url = URL.createObjectURL(new Blob([files.get(name)], {type}));
      audio.set(name, url);
      blobs.push(url);
    }
    Module.locateFile = (name, prefix = '') => audio.get(name) || new URL(name, prefix || runtimeRoot).href;
    const initialized = Module.onRuntimeInitialized;
    Module.onRuntimeInitialized = function() {
      clearResources();
      initialized?.();
    };
    const aborted = Module.onAbort;
    Module.onAbort = function(reason) {
      fail(new Error(String(reason || 'Runtime aborted')));
      aborted?.(reason);
    };
    const script = document.createElement('script');
    script.src = new URL('dora-player-runtime.js', runtimeRoot).href;
    script.onerror = () => fail(new Error('无法加载引擎运行时（${RUNTIME_DIR}/dora-player-runtime.js）。请先将压缩包完整解压到本地文件夹，再双击 ${HTML_ENTRY_FILE} 启动游戏。'));
    document.body.appendChild(script);
  } catch (error) { fail(error); }
}`;

function assertPackageLayout(format, files) {
    const allowedRoot = new Set(format === "html" ? HTML_ALLOWED_ROOT_ENTRIES : SERVER_ALLOWED_ROOT_ENTRIES);
    const actualRoot = new Set(Object.keys(files).map((rel) => rel.split("/")[0]));

    for (const entry of actualRoot) {
        if (!allowedRoot.has(entry)) {
            throw new Error(`打包自检失败（${format}）：根目录存在未授权文件/目录 ${entry}`);
        }
    }
    for (const entry of allowedRoot) {
        if (!actualRoot.has(entry)) {
            throw new Error(`打包自检失败（${format}）：根目录缺少必要项 ${entry}`);
        }
    }

    const forbidden = [
        "dora-logo.png",
        `${RUNTIME_DIR}/dora-logo.png`,
        "README-Web.txt",
        ...(format === "html"
            ? [SERVER_ENTRY_FILE, ".nojekyll", "site.webmanifest", `${RUNTIME_DIR}/dora-web-manifest.json`]
            : [HTML_ENTRY_FILE, `${RUNTIME_DIR}/html-loader.js`]),
    ];
    for (const bad of forbidden) {
        if (Object.hasOwn(files, bad)) {
            throw new Error(`打包自检失败（${format}）：发现不应包含的冗余产物 ${bad}`);
        }
    }

    const required = [
        format === "html" ? HTML_ENTRY_FILE : SERVER_ENTRY_FILE,
        "README.md",
        "LICENSE",
        "LICENSE-ASSETS.md",
        `${RUNTIME_DIR}/dora-player-runtime.js`,
        `${RUNTIME_DIR}/dora-web-features.json`,
        `${RUNTIME_DIR}/VERSION.txt`,
        `${RUNTIME_DIR}/runtime.json`,
        ...WEB_BRAND_ICON_NAMES.map((name) => `${RUNTIME_DIR}/icons/${name}`),
        ...RUNTIME_LICENSE_NAMES.map((name) => `${RUNTIME_DIR}/LICENSES/${name}`),
        ...(format === "html"
            ? [`${RUNTIME_DIR}/html-loader.js`, `${RUNTIME_DIR}/html-assets/0.js`]
            : [
                  ".nojekyll",
                  "site.webmanifest",
                  `${RUNTIME_DIR}/dora-player-runtime.wasm`,
                  `${RUNTIME_DIR}/dora-player-runtime.data`,
                  `${RUNTIME_DIR}/audio-worklet.js`,
                  `${RUNTIME_DIR}/dora-audio-mixer.wasm`,
                  `${RUNTIME_DIR}/dora-web-manifest.json`,
              ]),
    ];
    for (const req of required) {
        const bytes = files[req];
        if (!bytes || (req !== ".nojekyll" && bytes.length === 0)) {
            throw new Error(`打包自检失败（${format}）：缺少必要产物 ${req}`);
        }
    }
}

function assembleServerPackage(runtimeFiles, runtimeIndex, brandIcons, packReadme, gameFiles, version, commit) {
    const files = { ...brandIcons.icons };

    for (const name of RUNTIME_BINARY_NAMES) {
        files[`${RUNTIME_DIR}/${name}`] =
            name === "dora-player-runtime.js"
                ? enableSavePersistence(runtimeFiles[name])
                : runtimeFiles[name];
    }
    for (const name of RUNTIME_LICENSE_NAMES) {
        files[`${RUNTIME_DIR}/LICENSES/${name}`] = runtimeFiles[name];
    }

    files[SERVER_ENTRY_FILE] = enc(buildIndexHtml("server", version));
    files[".nojekyll"] = enc("");
    files["site.webmanifest"] = brandIcons.manifestBytes;
    files["README.md"] = packReadme;
    files["LICENSE"] = new Uint8Array(fs.readFileSync(path.join(PROJECT, "LICENSE")));
    files["LICENSE-ASSETS.md"] = new Uint8Array(fs.readFileSync(path.join(PROJECT, "LICENSE-ASSETS.md")));
    files[`${RUNTIME_DIR}/VERSION.txt`] = enc(buildVersionTxt("server", version, runtimeIndex, commit));

    const manifestFiles = [];
    let gameBytes = 0;
    for (const rel of Object.keys(gameFiles).sort()) {
        const data = gameFiles[rel];
        gameBytes += data.length;
        const hash = sha256(data);
        const assetRel = `assets/${hash}/${rel}`;
        const serverKey = `${RUNTIME_DIR}/${assetRel}`;
        files[serverKey] = data;
        manifestFiles.push({
            path: rel,
            url: assetRel.split("/").map(encodeURIComponent).join("/"),
            size: data.length,
            sha256: hash,
            startup: true,
        });
    }

    const manifest = {
        format: "dora-web-game",
        version: 1,
        engineVersion: runtimeIndex.engineVersion,
        profile: "dora-preset",
        entry: "init.lua",
        files: manifestFiles,
    };
    files[`${RUNTIME_DIR}/dora-web-manifest.json`] = enc(JSON.stringify(manifest, null, 2));
    files[`${RUNTIME_DIR}/runtime.json`] = enc(
        JSON.stringify({
            ...runtimeIndex,
            format: "server",
            files: Object.fromEntries(
                Object.entries(files)
                    .filter(([k]) => k !== `${RUNTIME_DIR}/runtime.json` && k !== ".nojekyll")
                    .map(([k, v]) => [k, { size: v.length, sha256: sha256(v) }]),
            ),
        }),
    );

    assertPackageLayout("server", files);
    return { files, gameBytes, manifest };
}

function convertToHtmlPackage(serverFiles, runtimeIndex, manifest, version, commit) {
    const out = { ...serverFiles };
    delete out[".nojekyll"];
    delete out["site.webmanifest"];
    delete out[SERVER_ENTRY_FILE];
    delete out[`${RUNTIME_DIR}/dora-web-manifest.json`];
    delete out[`${RUNTIME_DIR}/runtime.json`];

    out[HTML_ENTRY_FILE] = enc(buildIndexHtml("html", version));
    out[`${RUNTIME_DIR}/dora-player-runtime.js`] = patchRuntimeForHtml(
        serverFiles[`${RUNTIME_DIR}/dora-player-runtime.js`],
    );
    out[`${RUNTIME_DIR}/VERSION.txt`] = enc(buildVersionTxt("html", version, runtimeIndex, commit));

    const records = Object.create(null);
    const wrappedSpecs = [
        { key: "dora-player-runtime.wasm", srcKey: `${RUNTIME_DIR}/dora-player-runtime.wasm` },
        { key: "dora-player-runtime.data", srcKey: `${RUNTIME_DIR}/dora-player-runtime.data` },
        { key: "dora-audio-mixer.wasm", srcKey: `${RUNTIME_DIR}/dora-audio-mixer.wasm` },
        { key: "audio-worklet.js", srcKey: `${RUNTIME_DIR}/audio-worklet.js` },
        ...manifest.files.map((f) => {
            const urlKey = decodeURIComponent(f.url);
            return { key: urlKey, srcKey: `${RUNTIME_DIR}/${urlKey}` };
        }),
    ];

    for (let idx = 0; idx < wrappedSpecs.length; idx++) {
        const { key, srcKey } = wrappedSpecs[idx];
        let data = out[srcKey];
        if (!data) {
            throw new Error(`离线 HTML 封装缺少资源: ${srcKey}`);
        }
        // 引擎 wasm 体积大且可无损 gzip；离线包内先压缩再 base64，减少约 1/4 分片体积。
        // 其他资源已是压缩格式（ogg/png/glb）或体积极小，不重复压缩。
        const useGzip = key === "dora-player-runtime.wasm";
        if (useGzip) {
            data = zlib.gzipSync(data, { level: 9 });
        }
        const scriptRel = `${RUNTIME_DIR}/html-assets/${idx}.js`;
        records[key] = {
            script: scriptRel,
            size: data.length,
            sha256: sha256(data),
            ...(useGzip ? { gzip: true } : {}),
        };
        const b64 = Buffer.from(data).toString("base64");
        out[scriptRel] = enc(`DoraHtmlPackage.deliver(${JSON.stringify(key)},"${b64}");\n`);
        delete out[srcKey];
    }

    out[`${RUNTIME_DIR}/html-loader.js`] = enc(
        `(${HTML_LOADER_FN})(${JSON.stringify({ manifest, records })});\n`,
    );
    out[`${RUNTIME_DIR}/runtime.json`] = enc(
        JSON.stringify({
            ...runtimeIndex,
            format: "html",
            files: Object.fromEntries(
                Object.entries(out)
                    .filter(([k]) => k !== `${RUNTIME_DIR}/runtime.json`)
                    .map(([k, v]) => [k, { size: v.length, sha256: sha256(v) }]),
            ),
        }),
    );

    assertPackageLayout("html", out);
    return out;
}

function writeTree(dir, files) {
    fs.rmSync(dir, { recursive: true, force: true });
    let totalBytes = 0;
    for (const [rel, data] of Object.entries(files)) {
        const dest = path.join(dir, rel);
        fs.mkdirSync(path.dirname(dest), { recursive: true });
        fs.writeFileSync(dest, data);
        totalBytes += data.length;
    }
    return totalBytes;
}

function makeZip(cwd, target, zipPath) {
    fs.rmSync(zipPath, { force: true });
    execFileSync(
        "zip",
        ["-q", "-r", zipPath, target, "-x", "*.DS_Store", "*__MACOSX*", "*/._*"],
        { cwd },
    );
    return fs.statSync(zipPath).size;
}

function formatMB(bytes) {
    return `${(bytes / (1024 * 1024)).toFixed(2)} MB`;
}

function main() {
    const opts = parseArgs(process.argv.slice(2));
    const runtimeDir = resolveRuntimeDir(opts.runtimeDir);
    const { files: runtimeFiles, runtimeIndex } = loadAndVerifyRuntime(runtimeDir);
    const trimmedBuiltinBytes = trimRuntimeBuiltinFonts(runtimeFiles);
    console.log(`[export-web] 裁剪 Web Player 内置引擎字体: ${formatMB(trimmedBuiltinBytes)}`);
    const brandIcons = loadWebBrandIcons();
    const packReadme = loadWebPackReadme();
    const gameFiles = collectGameFiles();
    const commit = resolveGitCommitShort();

    fs.mkdirSync(opts.outDir, { recursive: true });
    const { files: serverFiles, gameBytes, manifest } = assembleServerPackage(
        runtimeFiles,
        runtimeIndex,
        brandIcons,
        packReadme,
        gameFiles,
        opts.version,
        commit,
    );

    console.log(
        `[export-web] 运行时: ${runtimeDir} (Dora ${runtimeIndex.engineVersion}, profile=dora-preset)`,
    );
    console.log(
        `[export-web] 游戏白名单资源: ${manifest.files.length} 个文件，共 ${formatMB(gameBytes)}`,
    );

    if (opts.mode === "server" || opts.mode === "both") {
        const serverDir = path.join(opts.outDir, "web-server");
        const bytes = writeTree(serverDir, serverFiles);
        console.log(
            `[export-web] server 目录: ${serverDir}（${Object.keys(serverFiles).length} 个文件，共 ${formatMB(bytes)}）`,
        );
        if (opts.zip) {
            const zipPath = path.join(opts.outDir, `WestwardWatch-${opts.version}-web-server.zip`);
            const zSize = makeZip(serverDir, ".", zipPath);
            console.log(`[export-web] server ZIP: ${zipPath}（${formatMB(zSize)}）`);
        }
    }

    if (opts.mode === "html" || opts.mode === "both") {
        const htmlFiles = convertToHtmlPackage(
            serverFiles,
            runtimeIndex,
            manifest,
            opts.version,
            commit,
        );
        const htmlStageRoot = path.join(opts.outDir, "web-html");
        const htmlPackDir = path.join(htmlStageRoot, HTML_PACK_FOLDER);
        fs.rmSync(htmlStageRoot, { recursive: true, force: true });
        const bytes = writeTree(htmlPackDir, htmlFiles);
        console.log(
            `[export-web] html 目录: ${htmlPackDir}（${Object.keys(htmlFiles).length} 个文件，共 ${formatMB(bytes)}）`,
        );
        if (opts.zip) {
            const zipPath = path.join(opts.outDir, `WestwardWatch-${opts.version}-web-html.zip`);
            const zSize = makeZip(htmlStageRoot, HTML_PACK_FOLDER, zipPath);
            console.log(`[export-web] html ZIP: ${zipPath}（${formatMB(zSize)}）`);
        }
    }
}

main();
