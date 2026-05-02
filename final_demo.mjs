import puppeteer from "puppeteer";

const browser = await puppeteer.launch({ headless: "new" });
const page = await browser.newPage();
page.setViewport({ width: 1280, height: 720 });

await page.goto("http://localhost:3000", { waitUntil: "networkidle0", timeout: 60000 });
await new Promise(r => setTimeout(r, 5000));

// Scroll to lights section and hover
await page.evaluate(() => {
  const lightsSection = Array.from(document.querySelectorAll('h2')).find(h => h.textContent.includes('Experience the difference'));
  if (lightsSection) lightsSection.scrollIntoView({ behavior: 'smooth' });
});
await new Promise(r => setTimeout(r, 1500));

const lightsCard = await page.$('.lights-card');
if (lightsCard) await lightsCard.hover();
await new Promise(r => setTimeout(r, 600));

await page.screenshot({ path: "./temporary screenshots/screenshot-32-final-demo.png" });
browser.close();
