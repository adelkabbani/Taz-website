import puppeteer from "puppeteer";

const browser = await puppeteer.launch({ headless: "new" });
const page = await browser.newPage();
page.setViewport({ width: 1600, height: 900 });

await page.goto("http://localhost:3000", { waitUntil: "networkidle0", timeout: 60000 });
await new Promise(r => setTimeout(r, 6000));

// Scroll to top to see full hero
await page.evaluate(() => window.scrollTo(0, 0));
await new Promise(r => setTimeout(r, 500));

await page.screenshot({ path: "./temporary screenshots/screenshot-35-split-hero.png" });
browser.close();
