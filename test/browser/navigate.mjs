// Clicks through every page of an Atelier app in the sidebar, in every theme, light and dark,
// and fails on JavaScript errors or pages that show "This view failed to load". Pages are
// reached by navigation on purpose: content inserted after the first load takes another
// code path in Bonito than the initial HTML.
//
//     node navigate.mjs http://127.0.0.1:8080/
import { chromium } from 'playwright-core';

const url = process.argv[2] ?? 'http://127.0.0.1:8080/';
const settle = Number(process.env.SETTLE_MS ?? 2000);
const browser = await chromium.launch({ channel: 'chrome', headless: process.env.HEADED !== '1' });
const page = await (await browser.newContext({ viewport: { width: 1440, height: 900 } })).newPage();
let errors = [];
page.on('console', m => { if (m.type() === 'error' && !/404 \(Not Found\)/.test(m.text())) errors.push(m.text().slice(0, 200)); });
page.on('pageerror', e => errors.push('pageerror: ' + e.message.slice(0, 200)));

await page.goto(url);
await page.waitForSelector('.nav-item');
await page.waitForTimeout(settle);
const pages = (await page.locator('.nav-item').allInnerTexts()).map(s => s.trim());
const themeButtons = page.locator('.theme-switch button');
const themes = (await themeButtons.count()) ? (await themeButtons.allInnerTexts()).map(s => s.trim()) : [null];
const hasToggle = (await page.locator('.mode-toggle').count()) > 0;

let failures = 0;
for (const theme of themes) {
  if (theme) { await themeButtons.filter({ hasText: theme }).first().click(); await page.waitForTimeout(500); }
  for (const mode of hasToggle ? ['light', 'dark'] : ['light']) {
    for (const name of pages) {
      errors = [];
      await page.locator('.nav-item', { hasText: name }).first().click();
      await page.waitForTimeout(settle);
      const broken = await page.getByText('This view failed to load').count();
      const ok = errors.length === 0 && broken === 0;
      failures += ok ? 0 : 1;
      console.log(`${ok ? 'ok  ' : 'FAIL'} ${(theme ?? '-').padEnd(8)} ${mode.padEnd(5)} ${name}` +
                  (ok ? '' : `\n     ${broken ? 'view failed to load; ' : ''}${errors.join('\n     ')}`));
    }
    if (hasToggle) { await page.locator('.mode-toggle').click(); await page.waitForTimeout(500); }
  }
}
await browser.close();
console.log(failures ? `${failures} failure(s)` : 'all pages fine');
process.exit(failures ? 1 : 0);
