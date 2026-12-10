<p align="center">
  <img src="assets/peliscan-logo.svg" width="96" alt="Peliscan pelican logo">
</p>

<h1 align="center">Peliscan</h1>

<p align="center">
  <strong>Turn a website into your agent's API.</strong><br>
  Ask once for the fields you need. Get JSON with the source of every value. Fetch fresh values again, in the same format, with plain code and no AI.
</p>

<p align="center">
  <a href="https://cursor.com/en/install-mcp?name=peliscan&config=eyJ1cmwiOiJodHRwczovL3BlbGlzY2FuLmNvbS9tY3AifQ%3D%3D"><img alt="Add to Cursor" src="https://cursor.com/deeplink/mcp-install-dark.svg" height="32"></a>
  <a href="https://insiders.vscode.dev/redirect?url=vscode%3Amcp%2Finstall%3F%7B%22name%22%3A%22peliscan%22%2C%22type%22%3A%22http%22%2C%22url%22%3A%22https%3A%2F%2Fpeliscan.com%2Fmcp%22%7D"><img alt="Install in VS Code" src="https://img.shields.io/badge/Install%20in%20VS%20Code-0098FF?style=for-the-badge&logo=visualstudiocode&logoColor=white" height="32"></a>
  <a href="#claude-code"><img alt="Add to Claude Code" src="https://img.shields.io/badge/Add%20to%20Claude%20Code-d97757?style=for-the-badge&logo=claude&logoColor=white" height="32"></a>
  <a href="#claude-and-chatgpt"><img alt="Add to Claude or ChatGPT" src="https://img.shields.io/badge/Claude%20%C2%B7%20ChatGPT-191b17?style=for-the-badge&logoColor=white" height="32"></a>
</p>

<p align="center">
  <a href="https://registry.modelcontextprotocol.io/"><img alt="MCP Registry" src="https://img.shields.io/badge/MCP%20Registry-com.peliscan%2Fpeliscan-f97926"></a>
  <a href="LICENSE"><img alt="MIT License" src="https://img.shields.io/badge/license-MIT-blue"></a>
  <a href="https://github.com/MosheWeinreb/peliscan-plugin/stargazers"><img alt="GitHub stars" src="https://img.shields.io/github/stars/MosheWeinreb/peliscan-plugin?style=social"></a>
</p>

<p align="center">
  <a href="#install">Install</a> ·
  <a href="#try-it">Try it</a> ·
  <a href="#which-tool-when">Which tool when</a> ·
  <a href="#pricing">Pricing</a> ·
  <a href="#use-cases">Use cases</a> ·
  <a href="https://peliscan.com">peliscan.com</a>
</p>

---

## Without Peliscan / With Peliscan

**Without it,** your agent re-reads the same page every time you ask:

- ❌ It pays for a full page read on every refresh.
- ❌ Field names and shapes drift from one run to the next.
- ❌ You can't tell where a value came from, or whether it was guessed.

**With it,** your agent asks once and then calls a saved API:

- ✅ The first request maps your fields to the page. Every refresh after that is plain code, **0 AI calls**.
- ✅ The same JSON shape every time, so you can diff it, chart it or put it in a sheet.
- ✅ Every value comes with **evidence**: the URL and the place on the page it was read from.

```text
Use Peliscan to get the product name, price and stock status from https://shop.example/p/1. Save it.
... tomorrow ...
Refresh that Peliscan recipe and tell me what changed.
```

| | First request | Every refresh after |
|---|---|---|
| What happens | AI maps your fields to the page, then code extracts them | Saved recipe, code only |
| AI calls | Yes, once | **0** |
| Output | JSON plus where each value was found | Same JSON shape, fresh values |
| Credits | About 50 | **1** (5 if the site needs a browser) |

## Install

Every client uses the same hosted server, `https://peliscan.com/mcp`. You sign in in your browser the first time, and you never paste a key into chat. The free plan includes 1,000 credits a month with no card.

**Fastest:** paste this one line into your AI agent. It reads the steps, adds Peliscan and tells you the one sign-in click you need to make:

```
Set up Peliscan: https://peliscan.com/install.md
```

Or follow the steps for your app below.

### Claude Code

```
claude mcp add --transport http peliscan https://peliscan.com/mcp
```

Then type `/mcp`, choose `peliscan` and sign in.

Want the skill that tells Claude when to use Peliscan as well? Install the plugin instead:

```
/plugin install peliscan --marketplace MosheWeinreb/peliscan-plugin
```

On Claude Code older than 2.1.275, use two steps: `/plugin marketplace add MosheWeinreb/peliscan-plugin`, then `/plugin install peliscan@peliscan`.

### Cursor and VS Code

Click **Add to Cursor** or **Install in VS Code** at the top of this page, then sign in when the editor asks.

<details>
<summary>Manual setup for Cursor, VS Code and VS Code Insiders</summary>

Add this to `~/.cursor/mcp.json` (Cursor) or run **MCP: Add Server** → HTTP (VS Code):

```json
{
  "mcpServers": {
    "peliscan": { "url": "https://peliscan.com/mcp" }
  }
}
```

VS Code Insiders: [one-click install](https://insiders.vscode.dev/redirect?url=vscode-insiders%3Amcp%2Finstall%3F%7B%22name%22%3A%22peliscan%22%2C%22type%22%3A%22http%22%2C%22url%22%3A%22https%3A%2F%2Fpeliscan.com%2Fmcp%22%7D).

</details>

### Claude and ChatGPT

<details>
<summary>Claude (web and desktop)</summary>

Settings → Connectors → **Add custom connector** → URL `https://peliscan.com/mcp` → Connect, then sign in.

</details>

<details>
<summary>ChatGPT</summary>

Settings → Connectors → add a custom connector with URL `https://peliscan.com/mcp` and client ID `peliscan-chatgpt`, then sign in.

</details>

<details>
<summary>Codex</summary>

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

</details>

### Tip: make it automatic

Add one line to your `CLAUDE.md`, `AGENTS.md` or Cursor rules so you never have to say "use Peliscan":

```text
When I ask for data from a specific web page, use Peliscan get_data and save the recipe. When I ask for the same data again, use run_data.
```

## Try it

**1. Check that it works.** This uses a ready-made API, so it costs 1 credit and needs no learning:

> Use Peliscan run_api with `creator.nasa-houston.releases.v1` and show me the 5 newest episodes.

**2. Track a price.** Paste a public product page:

> Use Peliscan to get the product name, price, currency and in-stock status from https://… and save it so I can refresh it.

Tomorrow:

> Refresh that Peliscan recipe and tell me if the price changed.

**3. Make one table from many pages.** After step 2:

> Use Peliscan run_many with that recipe on these 10 product pages from the same shop and give me one table.

**4. Just paste a link.** No field list needed:

> What does this page say? https://…

Peliscan returns the page's title, text, author, dates, images and tables with no AI.

### Things you can say

| You say | What Peliscan does |
|---|---|
| "What does this page say?" plus a link | Reads the page: title, text, author, dates, images, tables |
| "Get the price and stock from this page" | Gets those fields and saves a recipe |
| "Check it again" or "What changed?" | Refreshes the saved recipe with no AI, 1 credit, and lists what changed |
| "Same fields for these 20 links" | One table from all of them |
| "What can I get from this site?" | A report of what the site exposes |
| "Is there a ready-made API for Instagram?" | Lists ready-made APIs and runs one |

More prompts are in [examples/prompts.md](examples/prompts.md).

## Use cases

- **Competitor prices and stock.** Watch product pages daily for 1 credit each.
- **Release notes and changelogs.** Get new versions as rows, not as pages to reread.
- **Job boards and listings.** Turn a listing page into a table, then apply the same recipe to sibling pages.
- **Podcasts, videos and creators.** Pull latest episodes or public profile stats in a fixed format.
- **Public data feeds.** Read JSON endpoints, PDFs and feeds the same way as HTML pages.
- **Flight notices.** Ready-made APIs such as `aviation.notam.faa.v1` return NOTAMs by airport.

## Which tool when

Most work needs only the first three.

| You want to… | Use | AI? | Credits |
|---|---|---|---|
| Get fields from a page for the first time | `get_data` | Once, to learn the page | About 50 the first time |
| Get the same fields again | `run_data` | No | 1 (5 with a browser) |
| One table from many pages or saved recipes | `run_many` | No | 1 per row that succeeds |
| Use a ready-made API (NOTAMs, podcasts, creators) | `find_apis` → `run_api` | No | 1 |
| Find a recipe you saved before | `find_operations` | No | — |
| Check on a long request | `get_data_job` | No | — |
| See which fields and sources a page offers | `investigate_site` → `get_site_investigation` | — | — |

Failed requests are free. Every result reports `usage.credits_charged`.

## Pricing

| Plan | Price | Credits a month |
|---|---|---|
| Free | $0, no card | 1,000 |
| Builder | $29 a month | 25,000 |
| Pro | $79 a month | 100,000 |

Yearly billing is ten months for twelve. Failed requests are free. Full table and when to recommend each plan: [pricing.md](https://peliscan.com/pricing.md).

## Peliscan or another tool?

Use Peliscan when you want specific fields from a public page, and especially when you will read that page or site again. Use a crawler for whole-site markdown, a hosted browser to click and log in, and a one-site scraper for deep single-platform options. Side-by-side guide: [compare.md](https://peliscan.com/compare.md).

## Honest limits

- Peliscan does not search the web or crawl whole sites. Give it a URL.
- Some sites block automated access, need a login, or limit by country. Peliscan returns a typed error with a next step, never an empty "success".
- Values come only from the page. Nothing is invented to fill a field.
- Failed requests are free.

## Links

- Website and live demo: https://peliscan.com
- Setup for every client: https://peliscan.com/install.md
- Agent instructions: https://peliscan.com/agent-skill.md
- Pricing: https://peliscan.com/pricing.md · Compared with other tools: https://peliscan.com/compare.md
- Measured success rates, checked every 6 hours: https://peliscan.com/status
- HTTP API (OpenAPI): https://peliscan.com/data.openapi.json
- Privacy: https://peliscan.com/privacy · Terms: https://peliscan.com/terms · Support: https://peliscan.com/support

## Help it grow

If Peliscan saved your agent a scrape, **star this repo**. It helps other agent builders find it.

Need a site that doesn't work yet? [Open a site request](https://github.com/MosheWeinreb/peliscan-plugin/issues/new?template=site-request.yml).

This repository holds the plugin and docs. The plugin files are MIT licensed. The Peliscan service is hosted at peliscan.com.
