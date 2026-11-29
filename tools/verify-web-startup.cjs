// 用全新浏览器上下文分别启动静态部署包和解压后的离线包。
const { chromium } = require("playwright-core");
const { resolve } = require("node:path");
const { pathToFileURL } = require("node:url");

async function check(browser, name, url) {
    const context = await browser.newContext();
    try {
        const page = await context.newPage();
        page.on("console", message => {
            if (message.type() === "error" || message.text().includes("[error]")) {
                console.error(name, message.text());
            }
        });
        await page.goto(url, { waitUntil: "domcontentloaded" });
        await page.waitForFunction(
            () => ["running", "faulted"].includes(document.documentElement.dataset.doraState),
            undefined, { timeout: 90000 },
        );
        const state = await page.locator("html").getAttribute("data-dora-state");
        if (state !== "running") {
            throw new Error(name + " 启动失败：" + await page.locator("#status-message").innerText());
        }
        console.log(name + " 启动通过");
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
