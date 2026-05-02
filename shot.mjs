import puppeteer from "puppeteer";
const b = await puppeteer.launch({ headless: "new" });
const p = await b.newPage();
p.setViewport({ width: 1440, height: 900 });
await p.goto("http://localhost:3000", { waitUntil: "networkidle0", timeout: 60000 });
await new Promise(r => setTimeout(r, 6000));
await p.evaluate(() => window.scrollTo(0, 0));
await p.screenshot({ path: "./temporary screenshots/screenshot-47-nudge-down.png" });
await b.close();
