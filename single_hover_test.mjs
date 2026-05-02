import puppeteer from "puppeteer";

const browser = await puppeteer.launch({ headless: "new" });
const page = await browser.newPage();
page.setViewport({ width: 1400, height: 900 });

await page.goto("http://localhost:3000", { waitUntil: "networkidle0", timeout: 60000 });
await new Promise(r => setTimeout(r, 6000));

// Hover over lights card
const lightsCard = await page.$('.lights-card');
if (lightsCard) {
  await lightsCard.hover();
  await new Promise(r => setTimeout(r, 700));
}

await page.screenshot({ path: "./temporary screenshots/screenshot-39-single-hover.png" });
browser.close();
