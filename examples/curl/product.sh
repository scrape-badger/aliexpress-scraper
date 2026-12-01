#!/usr/bin/env bash
# Get product details with the ScrapeBadger AliExpress Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/product.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/aliexpress/products-product-id

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/aliexpress/products/3256811364781533" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
