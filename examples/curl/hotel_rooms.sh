#!/usr/bin/env bash
# Despegar Room Offers API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./hotel_rooms.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/despegar/hotel/rooms" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.despegar.com.ar/accommodations/detail/4677991/2027-01-15/2027-01-16/2
