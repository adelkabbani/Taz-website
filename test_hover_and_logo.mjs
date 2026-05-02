import puppeteer from "puppeteer";

const browser = await puppeteer.launch({ headless: "new" });
const page = await browser.newPage();
page.setViewport({ width: 1280, height: 1024 });

// Test 1: Logo animation during initial load
console.log("Testing logo animation...");
await page.goto("http://localhost:3000", { waitUntil: "load" });
await new Promise(r => setTimeout(r, 500)); // Wait a bit then capture
await page.screenshot({ path: "./temporary screenshots/screenshot-30-logo-animation.png" });

// Test 2: Hover effect on lights
console.log("Testing hover effect...");
await page.goto("http://localhost:3000", { waitUntil: "networkidle0", timeout: 60000 });
await new Promise(r => setTimeout(r, 6000));

// Scroll to lights
await page.evaluate(() => {
  const lightsSection = Array.from(document.querySelectorAll('h2')).find(h => h.textContent.includes('Experience the difference'));
  if (lightsSection) lightsSection.scrollIntoView({ behavior: 'smooth' });
});
await new Promise(r => setTimeout(r, 1500));

// Hover over the image
const lightsCard = await page.$('.lights-card');
if (lightsCard) {
  await lightsCard.hover();
  await new Promise(r => setTimeout(r, 600)); // Wait for animation
}

await page.screenshot({ path: "./temporary screenshots/screenshot-31-lights-hover.png" });

browser.close();
console.log("Tests complete!");
