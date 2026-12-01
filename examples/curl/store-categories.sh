#!/usr/bin/env bash
# Get a store's categories with the ScrapeBadger AliExpress Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/store-categories.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/aliexpress/stores-store-id-categories

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/aliexpress/stores/1101213261/categories" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
