// 用全新浏览器上下文分别启动静态部署包和解压后的离线包。
const { chromium } = require("playwright-core");
const fs = require("node:fs");
const os = require("node:os");
const { basename, join, resolve } = require("node:path");
const { pathToFileURL } = require("node:url");

async function start(page, url, name) {
    await page.goto(url, { waitUntil: "domcontentloaded" });
    await page.waitForFunction(
        () => ["running", "faulted"].includes(document.documentElement.dataset.doraState),
        undefined, { timeout: 90000 },
    );
    if (await page.locator("html").getAttribute("data-dora-state") !== "running") {
        throw new Error(name + " 启动失败：" + await page.locator("#status-message").innerText());
    }
}

// 只读查询，避免验收脚本主动刷盘，掩盖关页丢档。
async function waitForStoredFile(page, mount, expected) {
    const deadline = Date.now() + 15000;
    while (Date.now() < deadline) {
        const value = await page.evaluate(async mount => {
            const open = indexedDB.open(mount);
            const db = await new Promise((resolve, reject) => {
                open.onsuccess = () => resolve(open.result);
                open.onerror = () => reject(open.error);
            });
            try {
                const store = db.transaction("FILE_DATA", "readonly").objectStore("FILE_DATA");
                const request = store.get(mount + "/saves/web-smoke.txt");
                const record = await new Promise((resolve, reject) => {
                    request.onsuccess = () => resolve(request.result);
                    request.onerror = () => reject(request.error);
                });
                return record ? new TextDecoder().decode(record.contents) : null;
            } finally {
                db.close();
            }
        }, mount);
        if (value === expected) return;
        await new Promise(resolve => setTimeout(resolve, 100));
    }
    throw new Error("IndexedDB 未同步存档" + (expected === null ? "删除" : "写入"));
}

async function check(browser, name, url) {
    const context = await browser.newContext();
    try {
        const page = await context.newPage();
        page.on("console", message => {
            if (message.type() === "error" || message.text().includes("[error]")) {
                console.error(name, message.text());
            }
        });
        await start(page, url, name);
        const mount = await page.evaluate(() => {
            const fs = Module.FS;
            fs.writeFile("/user/saves/web-smoke.tmp", "守望");
            fs.rename("/user/saves/web-smoke.tmp", "/user/saves/web-smoke.txt");
            return fs.lookupPath("/user", { follow: true }).node.mount.mountpoint;
        });
        await waitForStoredFile(page, mount, "守望");
        await page.close();
        const reopened = await context.newPage();
        await start(reopened, url, name);
        await reopened.evaluate(() => {
            const path = "/user/saves/web-smoke.txt";
            if (Module.FS.readFile(path, { encoding: "utf8" }) !== "守望") throw new Error("重新打开后存档内容不一致");
            Module.FS.unlink(path);
        });
        await waitForStoredFile(reopened, mount, null);
        // 校验常见桌面浏览器宽扁可视区（~2.13:1）下 canvas 尺寸随视口平滑同步且无崩溃
        await reopened.setViewportSize({ width: 1280, height: 600 });
        await reopened.waitForTimeout(250);
        const canvasInfo = await reopened.evaluate(() => {
            const c = document.getElementById("canvas");
            const r = c ? c.getBoundingClientRect() : null;
            return {
                state: document.documentElement.dataset.doraState,
                cw: c ? c.width : 0,
                ch: c ? c.height : 0,
                rw: r ? Math.round(r.width) : 0,
                rh: r ? Math.round(r.height) : 0,
            };
        });
        if (canvasInfo.state !== "running" || canvasInfo.rw !== 1280 || canvasInfo.rh !== 600 || canvasInfo.cw <= 0 || canvasInfo.ch <= 0) {
            throw new Error(name + " 宽视口缩放状态异常: " + JSON.stringify(canvasInfo));
        }
        console.log(name + " 启动、关页续读、删除存档和宽视口自适应通过");
    } finally {
        await context.close();
    }
}

async function checkUnextractedOfflineHint(browser, offlineEntryPath) {
    const tmpDir = fs.mkdtempSync(join(os.tmpdir(), "dora-web-unextracted-"));
    const isolatedEntry = join(tmpDir, basename(offlineEntryPath));
    fs.copyFileSync(offlineEntryPath, isolatedEntry);
    const context = await browser.newContext();
    try {
        const page = await context.newPage();
        await page.goto(pathToFileURL(isolatedEntry).href, { waitUntil: "domcontentloaded" });
        await page.waitForFunction(
            () => document.documentElement.dataset.doraState === "faulted",
            undefined, { timeout: 15000 },
        );
        const message = await page.locator("#status-message").innerText();
        if (!message.includes("runtime") || !message.includes("完整解压")) {
            throw new Error("未解压提示不符合预期: " + message);
        }
        console.log("Web 离线包未解压兜底提示通过");
    } finally {
        await context.close();
        fs.rmSync(tmpDir, { recursive: true, force: true });
    }
}

async function main() {
    const [serverUrl, offlineEntry] = process.argv.slice(2);
    if (!serverUrl || !offlineEntry) {
        throw new Error("用法：node tools/verify-web-startup.cjs <静态包 URL> <离线包 WestwardWatch.html>");
    }
    const resolvedOfflineEntry = resolve(offlineEntry);
    const browser = await chromium.launch({ channel: "chrome", args: ["--enable-unsafe-swiftshader"] });
    try {
        await check(browser, "Web 静态包", serverUrl);
        await check(browser, "Web 离线包", pathToFileURL(resolvedOfflineEntry).href);
        await checkUnextractedOfflineHint(browser, resolvedOfflineEntry);
    } finally {
        await browser.close();
    }
}

main().catch(error => {
    console.error(error);
    process.exitCode = 1;
});
