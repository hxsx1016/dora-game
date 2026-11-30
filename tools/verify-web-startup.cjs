// 用全新浏览器上下文分别启动静态部署包和解压后的离线包。
const { chromium } = require("playwright-core");
const { resolve } = require("node:path");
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
        console.log(name + " 启动、关页续读和删除存档通过");
    } finally {
        await context.close();
    }
}

async function main() {
    const [serverUrl, offlineIndex] = process.argv.slice(2);
    if (!serverUrl || !offlineIndex) {
        throw new Error("用法：node tools/verify-web-startup.cjs <静态包 URL> <离线包 index.html>");
    }
    const browser = await chromium.launch({ channel: "chrome", args: ["--enable-unsafe-swiftshader"] });
    try {
        await check(browser, "Web 静态包", serverUrl);
        await check(browser, "Web 离线包", pathToFileURL(resolve(offlineIndex)).href);
    } finally {
        await browser.close();
    }
}

main().catch(error => {
    console.error(error);
    process.exitCode = 1;
});
