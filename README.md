<p align="center">
  <img src="assets/peliscan-logo.png" width="96" alt="Peliscan pelican logo">
</p>

<h1 align="center">Peliscan</h1>

<p align="center">
  <strong>Turn any public web page into an API your agent can call again.</strong><br>
  Ask once for the fields you need. Get JSON with source evidence. Refresh it later with plain code and no AI.
</p>

<p align="center">
  <a href="https://registry.modelcontextprotocol.io/"><img alt="MCP Registry" src="https://img.shields.io/badge/MCP%20Registry-com.peliscan%2Fpeliscan-0f766e"></a>
  <a href="#claude-code-plugin"><img alt="Claude Code plugin" src="https://img.shields.io/badge/Claude%20Code-plugin-d97757"></a>
  <a href="LICENSE"><img alt="MIT License" src="https://img.shields.io/badge/license-MIT-blue"></a>
  <a href="https://github.com/MosheWeinreb/peliscan-plugin/stargazers"><img alt="GitHub stars" src="https://img.shields.io/github/stars/MosheWeinreb/peliscan-plugin?style=social"></a>
</p>

<p align="center">
  <a href="#install-in-30-seconds">Install</a> ·
  <a href="#try-it">Try it</a> ·
  <a href="#use-cases">Use cases</a> ·
  <a href="#tools">Tools</a> ·
  <a href="https://peliscan.com">peliscan.com</a>
</p>

---

## Why Peliscan

Agents are good at reading one page once. They are slow and expensive at reading the same page every day.

Peliscan learns a page **once**, saves the mapping as a recipe, and replays it with plain code. Your agent gets the same fields, in the same shape, every time.

| | First request | Every refresh after |
|---|---|---|
| What happens | AI maps your fields to the page, then code extracts them | Saved recipe, code only |
| AI calls | Yes, once | **0** |
| Output | JSON plus where each value was found | Same JSON shape, fresh values |
| Cost | About 50 credits | **1 credit** (5 if the site needs a browser) |
| Speed (measured on a simple page) | About 2.8 s | **About 0.24 s p50** |

Speed numbers come from [Peliscan's published measurements](https://peliscan.com/data-proof.json). Heavier or protected sites take longer.

## Install in 30 seconds

Every client uses the same hosted server, `https://peliscan.com/mcp`. You sign in in your browser the first time, and you never paste a key into chat. The free plan includes 1,000 credits a month with no card.

### Claude Code plugin

```
/plugin install peliscan --marketplace MosheWeinreb/peliscan-plugin
```

On Claude Code older than 2.1.275, use two steps: `/plugin marketplace add MosheWeinreb/peliscan-plugin`, then `/plugin install peliscan@peliscan`.

Then type `/mcp` and sign in to Peliscan. The plugin adds the MCP server and a skill that tells Claude when to use it.

Prefer no plugin? One line does it:

```
claude mcp add --transport http peliscan https://peliscan.com/mcp
```

### Claude (web and desktop)

Settings → Connectors → **Add custom connector** → URL `https://peliscan.com/mcp` → Connect, then sign in.

### ChatGPT

Settings → Connectors → add a custom connector with URL `https://peliscan.com/mcp` and client ID `peliscan-chatgpt`, then sign in.

### Cursor

[Add Peliscan to Cursor](cursor://anysphere.cursor-deeplink/mcp/install?name=peliscan&config=eyJ1cmwiOiJodHRwczovL3BlbGlzY2FuLmNvbS9tY3AifQ==), then sign in when Cursor asks.

### VS Code

Command Palette → **MCP: Add Server** → HTTP → `https://peliscan.com/mcp` → name it `peliscan`, start it and sign in.

### Codex

Add this to your Codex config, then run `codex mcp login peliscan`:

```toml
[mcp_servers.peliscan]
url = "https://peliscan.com/mcp"
oauth_resource = "https://peliscan.com/mcp"
scopes = ["service:resolve", "service:articles:read"]
tool_timeout_sec = 120

[mcp_servers.peliscan.oauth]
client_id = "peliscan-codex"
callback_url = "http://127.0.0.1:43127/callback"
callback_port = 43127
```

## Try it

**1. Check that it works.** This uses a ready-made API, so it costs 1 credit and needs no learning:

> Use Peliscan run_api with `creator.nasa-houston.releases.v1` and show me the 5 newest episodes.

**2. Track a price.** Paste any public product page:

> Use Peliscan to get the product name, price, currency and in-stock status from https://… and save it so I can refresh it.

Tomorrow:

> Refresh that Peliscan recipe and tell me if the price changed.

**3. Make one table from many pages.** After step 2:

> Use Peliscan run_many with that recipe on these 10 product pages from the same shop and give me one table.

More prompts are in [examples/prompts.md](examples/prompts.md).

## Use cases

- **Competitor prices and stock.** Watch product pages daily for 1 credit each.
- **Release notes and changelogs.** Get new versions as rows, not as pages to reread.
- **Job boards and listings.** Turn a listing page into a table, then apply the same recipe to sibling pages.
- **Podcasts, videos and creators.** Pull latest episodes or public profile stats in a fixed format.
- **Public data feeds.** Read JSON endpoints, PDFs and feeds the same way as HTML pages.
- **Flight notices.** Ready-made APIs such as `aviation.notam.faa.v1` return NOTAMs by airport.

## Tools

Most work needs only the first three.

| Tool | What it does |
|---|---|
| `get_data` | New URL plus the fields you want. Returns JSON with evidence and saves a `recipe_id`. |
| `run_data` | Same fields again from a saved recipe. No AI. |
| `run_many` | One table from up to 25 recipes, or one recipe across up to 25 pages of the same site. |
| `find_apis` / `run_api` | Find and run ready-made APIs by name. |
| `find_operations` | Find a recipe you saved before. |
| `get_data_job` | Check on a long-running request. |
| `investigate_site` / `get_site_investigation` | Report which fields and sources a public page exposes. |

## Honest limits

- Peliscan does not search the web or crawl whole sites. Give it a URL.
- Some sites block automated access, need a login, or limit by country. Peliscan returns a typed error with a next step, never an empty "success".
- Values come only from the page. Nothing is invented to fill a field.
- Failed requests are free.

## Links

- Website and live demo: https://peliscan.com
- Setup for every client: https://peliscan.com/install.md
- Agent instructions: https://peliscan.com/agent-skill.md
- HTTP API (OpenAPI): https://peliscan.com/data.openapi.json
- Privacy: https://peliscan.com/privacy · Terms: https://peliscan.com/terms · Support: https://peliscan.com/support

## Help it grow

If Peliscan saved your agent a scrape, **star this repo**. It helps other agent builders find it.

Need a site that doesn't work yet? [Open a site request](https://github.com/MosheWeinreb/peliscan-plugin/issues/new?template=site-request.yml).

This repository holds the plugin and docs. The plugin files are MIT licensed. The Peliscan service is hosted at peliscan.com.
