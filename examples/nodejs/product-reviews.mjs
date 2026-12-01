// Get product reviews with the ScrapeBadger AliExpress Scraper API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/product-reviews.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/aliexpress/products-product-id-reviews

const productId = '3256811364781533';

const response = await fetch(`https://scrapebadger.com/v1/aliexpress/products/${encodeURIComponent(productId)}/reviews`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
