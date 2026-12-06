const puppeteer = require('puppeteer-core');
const fs = require('fs');
const path = require('path');

const chrome =
  process.env.CHROME_PATH ||
  'C:\\Program Files\\Google\\Chrome\\Application\\chrome.exe';
const base = process.env.BASE_URL || 'http://localhost:8061/proof/';

const routes = [
  ['welcome', ''],
  ['today', '#/today'],
  ['starter', '#/starter'],
  ['formula', '#/formula'],
  ['timeline', '#/timeline'],
  ['bake', '#/bake'],
  ['log', '#/log'],
  ['journal', '#/journal'],
  ['recap', '#/recap'],
  ['learn', '#/learn'],
  ['pantry', '#/pantry'],
  ['you', '#/you'],
];

(async () => {
  const browser = await puppeteer.launch({
    executablePath: chrome,
    headless: 'new',
    args: ['--no-sandbox', '--disable-gpu', '--hide-scrollbars'],
  });
  const page = await browser.newPage();
  await page.setViewport({
    width: 430,
    height: 932,
    deviceScaleFactor: 2,
    isMobile: true,
    hasTouch: true,
  });

  const outDir = path.resolve(__dirname, '..', 'qa', 'screens');
  fs.mkdirSync(outDir, { recursive: true });

  page.on('console', (msg) => {
    if (msg.type() === 'error') console.log('console error:', msg.text());
  });
  page.on('pageerror', (error) => console.log('page error:', error.message));

  await page.goto(base, { waitUntil: 'networkidle0', timeout: 120000 });

  for (const [name, route] of routes) {
    await page.goto(base + route, {
      waitUntil: 'networkidle0',
      timeout: 120000,
    });
    await new Promise((resolve) => setTimeout(resolve, 1800));
    const info = await page.evaluate(() => ({
      innerWidth: window.innerWidth,
      innerHeight: window.innerHeight,
      bodyScrollWidth: document.body.scrollWidth,
      bodyScrollHeight: document.body.scrollHeight,
      dpr: window.devicePixelRatio,
      title: document.title,
    }));
    console.log(name, JSON.stringify(info));
    await page.screenshot({ path: path.join(outDir, `${name}.png`) });
  }

  await browser.close();
})();
