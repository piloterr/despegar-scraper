<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=despegar-scraper"><img src="images/banner.png" alt="Despegar Scraper API by Piloterr – scrape Despegar data as JSON" width="100%"></a>
</p>

# Despegar Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=despegar-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Despegar Scraper API** lets you extract public data from Despegar as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Despegar Hotel Ad API** — Read one Despegar hotel page: name, address, description, guest rating, review count, facilities, photos and the displayed price, from a hotel detail URL.
- **Despegar Flight Search API** — Fares published on a Despegar flight route page: airline, price and currency, dates and stops of every card, from two IATA codes, city names or a URL.
- **Despegar Room Offers API** — Room offers for one Despegar hotel and one stay, from a detail URL or a hotel id with dates: room names, ids, prices, board and cancellation.
- **Despegar Location Search API** — Resolve a place name or a Despegar results URL into destination ids: city, airport, hotel or point of interest, with label, IATA code and coordinates.
- **Despegar Hotel Search API** — Search Despegar hotels by city name or results URL: one page of up to 21 hotels with name, stars, rating, photo and price, for the stay you choose.

Use it for price tracking, review and reputation monitoring, local market research or logistics tracking.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Despegar Hotel Ad API](#despegar-hotel-ad-api) | `/v2/despegar/ad` | 300 | Read one Despegar hotel page |
| [Despegar Flight Search API](#despegar-flight-search-api) | `/v2/despegar/flight/search` | 200 | Fares published on a Despegar flight route page |
| [Despegar Room Offers API](#despegar-room-offers-api) | `/v2/despegar/hotel/rooms` | 300 | Room offers for one Despegar hotel and one stay, from a detail URL or a hotel id with dates |
| [Despegar Location Search API](#despegar-location-search-api) | `/v2/despegar/location/search` | 100 | Resolve a place name or a Despegar results URL into destination ids |
| [Despegar Hotel Search API](#despegar-hotel-search-api) | `/v2/despegar/search` | 200 | Search Despegar hotels by city name or results URL |

## Table of contents

- [How it works](#how-it-works)
- [Despegar Hotel Ad API](#despegar-hotel-ad-api)
- [Despegar Flight Search API](#despegar-flight-search-api)
- [Despegar Room Offers API](#despegar-room-offers-api)
- [Despegar Location Search API](#despegar-location-search-api)
- [Despegar Hotel Search API](#despegar-hotel-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=despegar-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Despegar Hotel Ad API

Read one Despegar hotel page: name, address, description, guest rating, review count, facilities, photos and the displayed price, from a hotel detail URL.

`GET | POST https://api.piloterr.com/v2/despegar/ad` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Full URL of a hotel page on a Despegar or Decolar site. It must contain the /accommodations/detail/ path, with the hotel id, the check-in date, the check-out date and the guest count. The url values returned by Despegar … |
| `language` | string | — | Locale such as es-AR, es-MX, pt-BR or en-US; the two-letter aliases es, en, pt and ar are accepted, and an unknown value returns 400. The value is checked but does not change the answer: the hotel page is served in the l… |
| `currency` | string | — | Three-letter code used as the currency label when the page shows a price with a bare $ and no code. It never converts a price. |
| `country` | string | — | Two-letter Despegar market code, for example ar or br. An unknown code returns 400. The URL passed in query is used unchanged, so this parameter does not change the answer either. |
| `return_page_source` | boolean | — | true returns the raw HTML of the hotel page as {"result": html} instead of the parsed JSON. The default is false. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/despegar/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.despegar.com.ar/accommodations/detail/4677991/2027-01-15/2027-01-18/2",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type DespegarHotelAd = {
  url?: string;
  name?: string;
  address?: string;
  hotel_id?: string;
  review_count?: number;
  review_score?: number;
  description?: string;
  facilities?: string[];
  images?: string[];
  price?: number;
  currency?: string;
};

const params = new URLSearchParams({
  "query": "https://www.despegar.com.ar/accommodations/detail/4677991/2027-01-15/2027-01-18/2",
});

const response = await fetch(`https://api.piloterr.com/v2/despegar/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as DespegarHotelAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/despegar/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.despegar.com.ar/accommodations/detail/4677991/2027-01-15/2027-01-18/2"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://www.despegar.com.ar/accommodations/detail/4677991/2026-12-01/2026-12-02/2",
  "name": "Ferrol Apart Hotel",
  "address": "Funes, Argentina A 752 m del centro",
  "hotel_id": "4677991",
  "review_count": 58,
  "review_score": 9.2
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string | Detail URL of the hotel page that was read, without its fragment. |
| `name` | string | Name of the hotel, as shown in the heading of its page. |
| `address` | string | Location line of the hotel, with its distance from the centre when the page shows one. |
| `hotel_id` | string | Numeric Despegar id of the hotel, taken from the URL. |
| `review_count` | integer | Number of guest reviews of the hotel. |
| `review_score` | number | Guest rating of the hotel on a scale of 0 to 10. |
| `description` | string | Description text published on the hotel page. |
| `facilities` | string[] | Amenity labels shown on the page, in page order, at most 30 entries. |
| `images` | string[] | URLs of the hotel photos from the page gallery, at most 12 entries. |
| `price` | number | Lowest amount shown in the price box of the page for the stay named in the URL. |
| `currency` | string | Currency code of that price, for example ARS. |

## Despegar Flight Search API

Fares published on a Despegar flight route page: airline, price and currency, dates and stops of every card, from two IATA codes, city names or a URL.

`GET | POST https://api.piloterr.com/v2/despegar/flight/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | The route. Two IATA codes joined by a dash, two city names joined by a dash, or the URL of a Despegar flights page. City names are resolved to IATA codes on the selected site; a URL is fetched as it is. |
| `depart` | string | — | Departure date, written YYYY-MM-DD, today or later. It is checked and then left aside: the fares still come from the route page as published, not from a dated search. |
| `return_date` | string | — | Return date, written YYYY-MM-DD, after depart. Send it only together with depart; it is checked the same way and not applied either. |
| `adults` | number | — | Number of adults, 1 or more. The default is 1. It is checked as well; the route page does not filter by passenger count. |
| `language` | string | — | Locale used to resolve city names, such as es-AR, es-MX, pt-BR or en-US; the aliases es, en, pt and ar are accepted, and an unknown value returns 400. It does not change a page given as a URL. |
| `currency` | string | — | Three-letter code used as the currency label when a fare card shows a price with a bare $ and no code. Without it, the currency of the selected site is used. It never converts a price. |
| `country` | string | — | Two-letter market code that selects the Despegar site the route page is read from: ar despegar.com.ar, br decolar.com, cl despegar.cl, co despegar.com.co, mx despegar.com.mx, pe despegar.com.pe, uy despegar.com.uy, us de… |
| `return_page_source` | boolean | — | true returns the raw HTML of the rendered route page as {"result": html} instead of the JSON. The default is false. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/despegar/flight/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "BUE-SCL",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type DespegarFlightSearch = {
  results?: {
    url?: string;
    price?: number;
    airline?: string;
    currency?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "BUE-SCL",
});

const response = await fetch(`https://api.piloterr.com/v2/despegar/flight/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as DespegarFlightSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/despegar/flight/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "BUE-SCL"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://www.despegar.com.ar/shop/flights/results/roundtrip/BUE/MAD/",
      "price": 893,
      "airline": "Avianca",
      "currency": "USD",
      "price_display": "US$ 893"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 21,
    "total_pages": null,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Fare cards of the route page. Each card has airline, price, price_display, currency, origin, destination, depart_at, return_at, stops and url; a field the page  |
| `results[].url` | string |  |
| `results[].price` | integer |  |
| `results[].airline` | string |  |
| `results[].currency` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | Paging of the listing: page, per_page, total_results and total_pages (both stay null) and next, the URL of a next page or null when the page carries fewer than  |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | null |  |

## Despegar Room Offers API

Room offers for one Despegar hotel and one stay, from a detail URL or a hotel id with dates: room names, ids, prices, board and cancellation.

`GET | POST https://api.piloterr.com/v2/despegar/hotel/rooms` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | The accommodations detail URL of the hotel, carrying the hotel id, the check-in date, the check-out date and the guest count; or the numeric hotel id alone, used with check_in, check_out and adults. |
| `check_in` | string | — | First night of the stay, written YYYY-MM-DD, today or later. Required when query is a hotel id; with a detail URL, the URL carries the stay and this is ignored. |
| `check_out` | string | — | Departure day of the stay, the morning the guest leaves, written YYYY-MM-DD, after check_in: one night is a check_out the day after check_in. Required when query is a hotel id. |
| `adults` | number | — | Number of adults, 1 or more. The default is 2. Used when query is a hotel id; a detail URL already carries its guest count. |
| `country` | string | — | Two-letter Despegar market code that selects the site a hotel id is asked on: ar despegar.com.ar, br decolar.com, cl despegar.cl, co despegar.com.co, mx despegar.com.mx, pe despegar.com.pe, uy despegar.com.uy, us despega… |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/despegar/hotel/rooms",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.despegar.com.ar/accommodations/detail/4677991/2027-01-15/2027-01-16/2",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type DespegarRoomOffers = {
  rooms?: {
    offers?: {
      board?: string;
      price?: number;
      currency?: string;
      price_list?: number;
      refundable?: boolean;
      cancellation?: string;
      price_logged_in?: number;
    }[];
    room_id?: string;
    room_name?: string;
  }[];
  status?: string;
  check_in?: string;
  currency?: string;
  hotel_id?: string;
  check_out?: string;
};

const params = new URLSearchParams({
  "query": "https://www.despegar.com.ar/accommodations/detail/4677991/2027-01-15/2027-01-16/2",
});

const response = await fetch(`https://api.piloterr.com/v2/despegar/hotel/rooms?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as DespegarRoomOffers;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/despegar/hotel/rooms
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.despegar.com.ar/accommodations/detail/4677991/2027-01-15/2027-01-16/2"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "rooms": [
    {
      "offers": [
        {}
      ],
      "room_id": "38055",
      "room_name": "Habitación Doble Estándar"
    }
  ],
  "status": "ok",
  "check_in": "2026-12-25",
  "currency": "ARS",
  "hotel_id": "378632",
  "check_out": "2026-12-26"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `rooms[]` | object[] | Rooms of the grid that carry at least one offer, empty when the stay is sold out. Each room has room_name, room_id and offers; each offer has price, price_list, |
| `rooms[].offers[]` | object[] |  |
| `rooms[].room_id` | string |  |
| `rooms[].room_name` | string |  |
| `status` | string | ok when the grid offers rooms, no_availability when Despegar marks the stay as sold out. |
| `check_in` | string | First night of the stay, written YYYY-MM-DD. |
| `currency` | string | Currency of the offer amounts, ARS by default. |
| `hotel_id` | string | Numeric Despegar id of the hotel the room grid belongs to. |
| `check_out` | string | Departure day of the stay, written YYYY-MM-DD: the morning the guest leaves, the day after the last night. |

## Despegar Location Search API

Resolve a place name or a Despegar results URL into destination ids: city, airport, hotel or point of interest, with label, IATA code and coordinates.

`GET | POST https://api.piloterr.com/v2/despegar/location/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Place name, or the URL of a Despegar results page. A name is sent to the suggestion service of the selected site; a URL is reduced to the place id of its path, such as CIT_982, and resolved again. A detail URL whose path… |
| `language` | string | — | Locale of the suggestion request, such as es-AR, es-MX, pt-BR or en-US; the aliases es, en, pt and ar are accepted, and an unknown value returns 400. The default is es-AR, or the locale of the selected market. The labels… |
| `country` | string | — | Two-letter market code that selects the Despegar site the name is resolved on: ar despegar.com.ar, br decolar.com, cl despegar.cl, co despegar.com.co, mx despegar.com.mx, pe despegar.com.pe, uy despegar.com.uy, us despeg… |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/despegar/location/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "Bariloche",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type DespegarLocationSearch = {
  results?: {
    iata?: string;
    label?: string;
    country?: string;
    dest_id?: string;
    latitude?: number;
    dest_type?: string;
    longitude?: number;
  }[];
};

const params = new URLSearchParams({
  "query": "Bariloche",
});

const response = await fetch(`https://api.piloterr.com/v2/despegar/location/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as DespegarLocationSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/despegar/location/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "Bariloche"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "iata": "BUE",
      "label": "Buenos Aires, Ciudad de Buenos Aires, Argentina",
      "country": "Argentina",
      "dest_id": "CIT_982",
      "latitude": -34.60546,
      "dest_type": "city",
      "longitude": -58.38199
    }
  ]
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Places matching the query, up to 10, ordered by type: cities, airports, hotels, points of interest, then the rest. Each entry has dest_id, dest_type and label,  |
| `results[].iata` | string |  |
| `results[].label` | string |  |
| `results[].country` | string |  |
| `results[].dest_id` | string |  |
| `results[].latitude` | number |  |
| `results[].dest_type` | string |  |
| `results[].longitude` | number |  |

## Despegar Hotel Search API

Search Despegar hotels by city name or results URL: one page of up to 21 hotels with name, stars, rating, photo and price, for the stay you choose.

`GET | POST https://api.piloterr.com/v2/despegar/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | City name, or the full URL of a Despegar accommodations results page. A name is resolved to a place on the selected site; a URL is used as it is, with its own dates, guests and page. |
| `check_in` | string | — | First night of the stay, written YYYY-MM-DD, today or later. Send it only together with check_out. Without any date, the stay is three nights starting 21 days from today. |
| `check_out` | string | — | Departure day of the stay, the morning the guest leaves, written YYYY-MM-DD, after check_in: one night is a check_out the day after check_in. Send it only together with check_in. |
| `adults` | number | — | Number of adults travelling, 1 or more. The default is 2. A value that is not a whole number returns 400. |
| `children` | number | — | Number of children travelling, 0 or more. The default is 0. |
| `children_ages` | string | — | Ages of the children, comma-separated, one age per child, each 17 or less. When children is set and this is empty, every child is counted as 8. |
| `stars` | string | — | Keep only the hotels of the page whose star count is exactly this value, from 1 to 5. Empty keeps every hotel of the page. |
| `currency` | string | — | Three-letter code used as the currency label when a card shows a price with a bare $ and no code. It is not added to the URL and never converts a price. |
| `sort_by` | string | — | price sorts the page by price, cheapest first; review_score, score or rating sort it by guest rating, best first. Any other value keeps the order of the page. |
| `max_results` | number | — | Keep only the first N hotels of the page, after any filter and sort. Empty returns the full page of up to 21 hotels; a value that is not a number is ignored. |
| `page` | number | — | Page number to read, 1 or more. One page holds up to 21 hotels. The default is 1. |
| `language` | string | — | Locale used to resolve a place name, such as es-AR, es-MX, pt-BR or en-US; the aliases es, en, pt and ar are accepted, and an unknown value returns 400. It does not change a page given as a URL. |
| `country` | string | — | Two-letter market code that selects the Despegar site a place name is resolved on: ar despegar.com.ar, br decolar.com, cl despegar.cl, co despegar.com.co, mx despegar.com.mx, pe despegar.com.pe, uy despegar.com.uy, us de… |
| `return_page_source` | boolean | — | true returns the raw HTML of the rendered results page as {"result": html} instead of the JSON. The default is false. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/despegar/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "Mendoza",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type DespegarHotelSearch = {
  results?: Record<string, unknown>[];
  pagination?: Record<string, unknown>;
  destination?: Record<string, unknown>;
};

const params = new URLSearchParams({
  "query": "Mendoza",
});

const response = await fetch(`https://api.piloterr.com/v2/despegar/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as DespegarHotelSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/despegar/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "Mendoza"}
```
</details>

### Output example

Response shape with placeholder values — field names follow the API reference.

```json
{
  "results": [
    {}
  ],
  "pagination": {},
  "destination": {}
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results` | object[] | Hotels of the page, at most 21 entries. Each entry has name, url, hotel_id, address, stars, review_score, review_count, image, price, price_display and currency |
| `pagination` | object | Paging of the listing: page, per_page, total_results and total_pages (both stay null) and next, the URL of the next page or null on a short page. |
| `destination` | object | Place resolved from a name query, with dest_id, dest_type and label. Present only when query is a place name. |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Hotel Ad | Flight Search | Room Offers | Location Search | Hotel Search |
|---|---|---|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`flight-search`](examples/curl/flight_search.sh) | [`hotel-rooms`](examples/curl/hotel_rooms.sh) | [`location-search`](examples/curl/location_search.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`flight-search`](examples/php/flight_search.php) | [`hotel-rooms`](examples/php/hotel_rooms.php) | [`location-search`](examples/php/location_search.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`flight-search`](examples/csharp/FlightSearch.cs) | [`hotel-rooms`](examples/csharp/HotelRooms.cs) | [`location-search`](examples/csharp/LocationSearch.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`flight-search`](examples/go/flight_search.go) | [`hotel-rooms`](examples/go/hotel_rooms.go) | [`location-search`](examples/go/location_search.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`flight-search`](examples/java/FlightSearchExample.java) | [`hotel-rooms`](examples/java/HotelRoomsExample.java) | [`location-search`](examples/java/LocationSearchExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`flight-search`](examples/ruby/flight_search.rb) | [`hotel-rooms`](examples/ruby/hotel_rooms.rb) | [`location-search`](examples/ruby/location_search.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`flight-search`](examples/nodejs/flight_search.mjs) | [`hotel-rooms`](examples/nodejs/hotel_rooms.mjs) | [`location-search`](examples/nodejs/location_search.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Price tracking** — Monitor rates and offers over time.
- **Reputation monitoring** — Track ratings and reviews of venues and competitors.
- **Local market research** — Map businesses, venues and events by area.
- **Logistics visibility** — Follow shipments and statuses where available.
- **Travel products** — Power comparison tools and alerts with structured data.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Despegar plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=despegar-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Despegar?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/despegar/ad` **300**, `/v2/despegar/flight/search` **200**, `/v2/despegar/hotel/rooms` **300**, `/v2/despegar/location/search` **100**, `/v2/despegar/search` **200**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=despegar-scraper) for plans.

### What data does the Despegar API return?

Each endpoint returns structured JSON: **Despegar Hotel Ad** — `url`, `name`, `address`, `hotel_id`, `review_count`, `review_score`; **Despegar Flight Search** — `results[]`, `results[].url`, `results[].price`, `results[].airline`, `results[].currency`, `results[].price_display`; **Despegar Room Offers** — `rooms[]`, `rooms[].offers[]`, `rooms[].room_id`, `rooms[].room_name`, `status`, `check_in`; **Despegar Location Search** — `results[]`, `results[].iata`, `results[].label`, `results[].country`, `results[].dest_id`, `results[].latitude`.

### How do I paginate Despegar results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Can I target a specific country or language?

Yes, use `country`, `language` — see the parameter tables above for accepted values.

### Can I get the raw HTML instead of JSON?

Yes. Set `return_page_source=true` and the response becomes `{"result": "..."}` with the page source.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [AIDA Cruises Scraper API](https://github.com/piloterr/aida-scraper)
- [Auto Europe Scraper API](https://github.com/piloterr/autoeurope-scraper)
- [Booking Scraper API](https://github.com/piloterr/booking-scraper)
- [Carnival Cruise Line Scraper API](https://github.com/piloterr/carnival-scraper)
- [Celebrity Cruises Scraper API](https://github.com/piloterr/celebritycruises-scraper)
- [Costa Cruises Scraper API](https://github.com/piloterr/costacrociere-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=despegar-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=despegar-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=despegar-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=despegar-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Despegar is a trademark of its respective owner. This repository is not affiliated with or endorsed by Despegar. Examples are released under the MIT license.</sub>
