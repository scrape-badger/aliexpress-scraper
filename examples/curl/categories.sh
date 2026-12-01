#!/usr/bin/env bash
# List categories with the ScrapeBadger AliExpress Scraper API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/categories.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/aliexpress/categories

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/aliexpress/categories" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY"
