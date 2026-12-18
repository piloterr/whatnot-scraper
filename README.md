<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Whatnot Scraper API by Piloterr – scrape Whatnot data as JSON" width="100%"></a>
</p>

# Whatnot Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Whatnot Scraper API** lets you extract public data from Whatnot as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Whatnot Product API** — Get one Whatnot listing, including price, seller, and the created date when the page prints one.
- **Whatnot Search API** — List Whatnot live shows and product listings for a keyword.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Whatnot Product API](#whatnot-product-api) | `/v2/whatnot/product` | 100 | Get one Whatnot listing, including price, seller, and the created date when the page prints one. |
| [Whatnot Search API](#whatnot-search-api) | `/v2/whatnot/search` | 100 | List Whatnot live shows and product listings for a keyword. |

## Table of contents

- [How it works](#how-it-works)
- [Whatnot Product API](#whatnot-product-api)
- [Whatnot Search API](#whatnot-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Whatnot Product API

Get one Whatnot listing, including price, seller, and the created date when the page prints one.

`GET | POST https://api.piloterr.com/v2/whatnot/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Listing URL or listing id. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/whatnot/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.whatnot.com/listing/TGlzdGluZ05vZGU6MjcxNjExNzgxMQ==",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type WhatnotProduct = {
  id?: string;
  url?: string;
  name?: string;
  image?: string;
  price?: number;
  images?: string[];
  seller?: {
    bio?: string;
    url?: string;
    rating?: number;
    username?: string;
    sold_count?: number;
    review_count?: number;
    follower_count?: number;
    following_count?: number;
    average_ship_days?: number;
  };
  currency?: string;
  quantity?: number;
  created_at?: string;
  description?: string;
  price_display?: string;
  shipping_note?: string;
  similar_listings?: {
    id?: string;
    url?: string;
    kind?: string;
    name?: string;
    image?: string;
    price?: number;
    currency?: string;
    quantity?: number;
    price_display?: string;
  }[];
};

const params = new URLSearchParams({
  "query": "https://www.whatnot.com/listing/TGlzdGluZ05vZGU6MjcxNjExNzgxMQ==",
});

const response = await fetch(`https://api.piloterr.com/v2/whatnot/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as WhatnotProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/whatnot/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.whatnot.com/listing/TGlzdGluZ05vZGU6MjcxNjExNzgxMQ=="}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "TGlzdGluZ05vZGU6MjcxNjExNzgxMQ==",
  "url": "https://www.whatnot.com/listing/TGlzdGluZ05vZGU6MjcxNjExNzgxMQ==",
  "name": "Upc noctali 30 ans pokemon",
  "image": "https://images.whatnot.com/fit-in/3840x0/filters:format(webp)/listings%2F0-47564838-65be-455e-b355-f889a60a8409-8d7b7792-e1c9-4e31-aaf6-c…",
  "price": 550,
  "images": [
    "https://images.whatnot.com/fit-in/3840x0/filters:format(webp)/listings%2F0-47564838-65be-455e-b355-f889a60a8409-8d7b7792-e1c9-4e31-aaf6-c…"
  ],
  "seller": {
    "bio": "example",
    "url": "example",
    "rating": 0,
    "username": "example",
    "sold_count": 0,
    "review_count": 0,
    "follower_count": 0,
    "following_count": 0,
    "average_ship_days": 0
  },
  "currency": "EUR",
  "quantity": 1,
  "created_at": "2026-12-05",
  "description": "Upc noctali 30 ans , envoie rapide et bien protégé",
  "price_display": "€550.00",
  "shipping_note": "+ shipping + taxes",
  "similar_listings": [
    {
      "id": "TGlzdGluZ05vZGU6MjcxNjExMTY0Mg==",
      "url": "https://www.whatnot.com/listing/TGlzdGluZ05vZGU6MjcxNjExMTY0Mg==",
      "kind": "product",
      "name": "UPC mentali 30 ans",
      "image": "https://images.whatnot.com/fit-in/3840x0/filters:format(webp)/listings%2F0-fa72a35c-8fb6-44d5-8f37-fa543e073637-92738760-5127-4f26-bdcb-4…",
      "price": 550,
      "currency": "EUR",
      "quantity": 2,
      "price_display": "€550"
    }
  ]
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `name` | string |  |
| `image` | string |  |
| `price` | integer |  |
| `images` | string[] |  |
| `seller` | object |  |
| `seller.bio` | string |  |
| `seller.url` | string |  |
| `seller.rating` | number |  |
| `seller.username` | string |  |
| `seller.sold_count` | integer |  |
| `seller.review_count` | integer |  |
| `seller.follower_count` | integer |  |
| `seller.following_count` | integer |  |
| `seller.average_ship_days` | integer |  |
| `currency` | string |  |
| `quantity` | integer |  |
| `created_at` | string |  |
| `description` | string |  |
| `price_display` | string |  |
| `shipping_note` | string |  |
| `similar_listings[]` | object[] |  |
| `similar_listings[].id` | string |  |
| `similar_listings[].url` | string |  |

## Whatnot Search API

List Whatnot live shows and product listings for a keyword.

`GET | POST https://api.piloterr.com/v2/whatnot/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or a Whatnot search URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/whatnot/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "pokemon",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type WhatnotSearch = {
  results?: {
    id?: string;
    url?: string;
    kind?: string;
    name?: string;
    image?: string;
    price?: number;
    currency?: string;
    seller_url?: string;
    price_display?: string;
    seller_username?: string;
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
  "query": "pokemon",
});

const response = await fetch(`https://api.piloterr.com/v2/whatnot/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as WhatnotSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/whatnot/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "pokemon"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "TGlzdGluZ05vZGU6MjcxNjExNzgxMQ==",
      "url": "https://www.whatnot.com/listing/TGlzdGluZ05vZGU6MjcxNjExNzgxMQ==",
      "kind": "product",
      "name": "Upc noctali 30 ans pokemon",
      "image": "https://images.whatnot.com/fit-in/3840x0/filters:format(webp)/listings%2F0-47564838-65be-455e-b355-f889a60a8409-8d7b7792-e1c9-4e31-aaf6-c…",
      "price": 550,
      "currency": "EUR",
      "seller_url": "https://www.whatnot.com/user/jijik13",
      "price_display": "€550",
      "seller_username": "jijik13"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 22,
    "total_pages": null,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].kind` | string |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].currency` | string |  |
| `results[].seller_url` | string |  |
| `results[].price_display` | string |  |
| `results[].seller_username` | string |  |
| `pagination` | object |  |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | null |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Product | Search |
|---|---|---|
| cURL (Bash) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Whatnot plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Whatnot?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/whatnot/product` **100**, `/v2/whatnot/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Whatnot API return?

Each endpoint returns structured JSON: **Whatnot Product** — `id`, `url`, `name`, `image`, `price`, `images`; **Whatnot Search** — `results[]`, `results[].id`, `results[].url`, `results[].kind`, `results[].name`, `results[].image`.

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

- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Automobile.tn Scraper API](https://github.com/piloterr/automobiletn-scraper)
- [Autoplius Scraper API](https://github.com/piloterr/autoplius-scraper)
- [AutoScout24 Scraper API](https://github.com/piloterr/autoscout24-scraper)
- [Autotalli Scraper API](https://github.com/piloterr/autotalli-scraper)
- [Autotrader Scraper API](https://github.com/piloterr/autotrader-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Whatnot is a trademark of its respective owner. This repository is not affiliated with or endorsed by Whatnot. Examples are released under the MIT license.</sub>
