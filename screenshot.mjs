import { chromium } from 'playwright';

const url = process.argv[2] || 'http://localhost:3100';

async function scrollAndCapture(page, path) {
  await page.goto(url, { waitUntil: 'networkidle' });

  const totalHeight = await page.evaluate(() => document.body.scrollHeight);

  let scrollY = 0;
  while (scrollY < totalHeight) {
    scrollY += 400;
    await page.evaluate(y => window.scrollTo(0, y), scrollY);
    await page.waitForTimeout(80);
  }

  await page.evaluate(() => window.scrollTo(0, 0));
  await page.waitForTimeout(400);

  await page.screenshot({ path, fullPage: true });
  console.log('OK ' + path);
}

const browser = await chromium.launch();
const page = await browser.newPage();

await page.setViewportSize({ width: 1280, height: 900 });
await scrollAndCapture(page, 'screenshot-desktop.png');

await page.setViewportSize({ width: 390, height: 844 });
await scrollAndCapture(page, 'screenshot-mobile.png');

const errors = [];
page.on('pageerror', e => errors.push('pageerror: ' + e.message));
page.on('console', m => { if (m.type() === 'error') errors.push('console.error: ' + m.text()); });

await page.goto(url, { waitUntil: 'networkidle' });
await page.waitForTimeout(500);

if (errors.length) {
  console.log('CONSOLE_ERRORS:');
  errors.forEach(e => console.log('  ' + e));
} else {
  console.log('CONSOLE_ERRORS: none');
}

const linkCheck = await page.evaluate(() => {
  const anchors = ['#flow', '#quickstart', '#package', '#features', '#download', '#top'];
  return anchors.map(a => ({ a, exists: !!document.querySelector(a) }));
});
console.log('ANCHORS:', JSON.stringify(linkCheck));

await browser.close();
