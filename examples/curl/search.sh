#!/usr/bin/env bash
# Search AliExpress products with the ScrapeBadger AliExpress Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/aliexpress/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/aliexpress/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=usb c charger'
