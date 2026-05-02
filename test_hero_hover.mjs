import puppeteer from "puppeteer";

const browser = await puppeteer.launch({ headless: "new" });
const page = await browser.newPage();
page.setViewport({ width: 1280, height: 1400 });

await page.goto("http://localhost:3000", { waitUntil: "networkidle0", timeout: 60000 });
await new Promise(r => setTimeout(r, 5000));

// Hover over lights card in hero
const lightsCard = await page.$('.lights-card');
if (lightsCard) {
  await lightsCard.hover();
  await new Promise(r => setTimeout(r, 600));
}

await page.screenshot({ path: "./temporary screenshots/screenshot-34-hero-hover.png" });
browser.close();
