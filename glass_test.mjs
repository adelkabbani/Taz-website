import puppeteer from "puppeteer";
const browser = await puppeteer.launch({ headless: "new" });
const page = await browser.newPage();
page.setViewport({ width: 1440, height: 900 });

await page.goto("http://localhost:3000", { waitUntil: "networkidle0", timeout: 60000 });
await new Promise(r => setTimeout(r, 5000));

// Test nav dropdown (Our services)
await page.click('#nav-services');
await new Promise(r => setTimeout(r, 300));
await page.screenshot({ path: "./temporary screenshots/screenshot-43-glass-nav.png" });

// Test language dropdown
await page.click('#nav-services'); // close first
await new Promise(r => setTimeout(r, 200));
await page.click('#nav-lang');
await new Promise(r => setTimeout(r, 300));
await page.screenshot({ path: "./temporary screenshots/screenshot-44-glass-lang.png" });

// Test calendar picker
await page.click('#nav-lang'); // close
await new Promise(r => setTimeout(r, 200));
await page.click('#date-trigger');
await new Promise(r => setTimeout(r, 300));
await page.screenshot({ path: "./temporary screenshots/screenshot-45-glass-cal.png" });

await browser.close();
