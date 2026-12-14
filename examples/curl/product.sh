#!/usr/bin/env bash
# Whatnot Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/whatnot/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.whatnot.com/listing/TGlzdGluZ05vZGU6MjcxNjExNzgxMQ==
