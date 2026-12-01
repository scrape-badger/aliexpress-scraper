// Get a store's categories with the ScrapeBadger AliExpress Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/store-categories.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/aliexpress/stores-store-id-categories

const storeId = '1101213261';

const response = await fetch(`https://scrapebadger.com/v1/aliexpress/stores/${encodeURIComponent(storeId)}/categories`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
