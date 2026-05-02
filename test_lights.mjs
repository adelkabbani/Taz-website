import puppeteer from "puppeteer";

const browser = await puppeteer.launch({ headless: "new" });
const page = await browser.newPage();
page.setViewport({ width: 1280, height: 720 });
await page.goto("http://localhost:3000", { waitUntil: "networkidle2" });

// Wait for all images to load
await new Promise(r => setTimeout(r, 4000));

// Scroll to lights section
await page.evaluate(() => {
  const lightsSection = Array.from(document.querySelectorAll('h2')).find(h => h.textContent.includes('Experience the difference'));
  if (lightsSection) lightsSection.scrollIntoView({ behavior: 'smooth' });
});

await new Promise(r => setTimeout(r, 1500));
await page.screenshot({ path: "./temporary screenshots/screenshot-27-lights-fixed.png" });

browser.close();
