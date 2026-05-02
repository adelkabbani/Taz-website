import puppeteer from 'puppeteer';
import { existsSync, mkdirSync, readdirSync } from 'fs';
import { join } from 'path';
import { fileURLToPath } from 'url';
import { homedir } from 'os';

const __dirname = fileURLToPath(new URL('.', import.meta.url));
const screenshotsDir = join(__dirname, 'temporary screenshots');
if (!existsSync(screenshotsDir)) mkdirSync(screenshotsDir, { recursive: true });

const url = process.argv[2] || 'http://localhost:3000';
const label = process.argv[3] || '';

const existing = existsSync(screenshotsDir) ? readdirSync(screenshotsDir) : [];
const nums = existing.map(f => parseInt(f.match(/screenshot-(\d+)/)?.[1])).filter(n => !isNaN(n));
const nextNum = nums.length ? Math.max(...nums) + 1 : 1;
const filename = label ? `screenshot-${nextNum}-${label}.png` : `screenshot-${nextNum}.png`;
const outputPath = join(screenshotsDir, filename);

// Candidate Chrome paths
const home = homedir();
const candidates = [
  join(home, '.cache/puppeteer/chrome/win64-131.0.6778.204/chrome-win64/chrome.exe'),
  join(home, '.cache/puppeteer/chrome/win64-132.0.6834.83/chrome-win64/chrome.exe'),
  'C:/Users/nateh/.cache/puppeteer/chrome/win64-131.0.6778.204/chrome-win64/chrome.exe',
  'C:/Program Files/Google/Chrome/Application/chrome.exe',
  'C:/Program Files (x86)/Google/Chrome/Application/chrome.exe',
];

// Find puppeteer cache dir and scan for any chrome version
const puppeteerCache = join(home, '.cache/puppeteer/chrome');
if (existsSync(puppeteerCache)) {
  try {
    for (const ver of readdirSync(puppeteerCache)) {
      const p = join(puppeteerCache, ver, 'chrome-win64', 'chrome.exe');
      if (!candidates.includes(p)) candidates.unshift(p);
    }
  } catch {}
}

const executablePath = candidates.find(p => existsSync(p));
if (!executablePath) {
  console.error('Chrome not found. Checked:', candidates);
  process.exit(1);
}

const browser = await puppeteer.launch({
  executablePath,
  args: ['--no-sandbox', '--disable-setuid-sandbox'],
});

const page = await browser.newPage();
await page.setViewport({ width: 1440, height: 900 });
await page.goto(url, { waitUntil: 'networkidle2', timeout: 30000 });
await page.screenshot({ path: outputPath, fullPage: true });
await browser.close();
console.log(`Screenshot saved: ${outputPath}`);
