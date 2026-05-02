import puppeteer from "puppeteer";

const browser = await puppeteer.launch({ headless: "new" });
const page = await browser.newPage();
page.setViewport({ width: 1280, height: 1024 });

await page.goto("http://localhost:3000", { waitUntil: "networkidle0", timeout: 60000 });
await new Promise(r => setTimeout(r, 6000));

// Scroll to lights section
await page.evaluate(() => {
  const lightsSection = Array.from(document.querySelectorAll('h2')).find(h => h.textContent.includes('Experience the difference'));
  if (lightsSection) lightsSection.scrollIntoView({ behavior: 'smooth' });
});

await new Promise(r => setTimeout(r, 2000));
await page.screenshot({ path: "./temporary screenshots/screenshot-29-lights-loaded.png" });

browser.close();
