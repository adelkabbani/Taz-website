import puppeteer from "puppeteer";
const browser = await puppeteer.launch({ headless: "new" });
const page = await browser.newPage();
page.setViewport({ width: 1440, height: 900 });
await page.goto("http://localhost:3000", { waitUntil: "networkidle0", timeout: 60000 });
await new Promise(r => setTimeout(r, 6000));
await page.evaluate(() => window.scrollTo(0, 0));
await page.screenshot({ path: "./temporary screenshots/screenshot-42-top-position.png" });
await browser.close();
