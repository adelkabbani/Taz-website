import puppeteer from "puppeteer";

const browser = await puppeteer.launch({ headless: "new" });
const page = await browser.newPage();
page.setViewport({ width: 1600, height: 900 });

await page.goto("http://localhost:3000", { waitUntil: "networkidle0", timeout: 60000 });
await new Promise(r => setTimeout(r, 6000));

// Take multiple scrolled screenshots
const screenshots = [0, 1, 2];
for (let i = 0; i < screenshots.length; i++) {
  await page.evaluate(() => window.scrollTo(0, 0));
  await new Promise(r => setTimeout(r, 300));
  await page.screenshot({ path: `./temporary screenshots/screenshot-37-fullpage-${i}.png` });
  if (i < screenshots.length - 1) {
    await page.evaluate(() => window.scrollBy(0, 800));
    await new Promise(r => setTimeout(r, 500));
  }
}

browser.close();
console.log("Screenshots captured!");
