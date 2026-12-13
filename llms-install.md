# Installing Peliscan (for AI agents)

Peliscan is a hosted MCP server. There is nothing to clone, build or run locally.

- Server URL: `https://peliscan.com/mcp`
- Transport: Streamable HTTP
- Sign-in: OAuth in the user's browser on first connect (no API key to paste). The free plan needs no card.

## Cline

Add this entry to `cline_mcp_settings.json` (MCP Servers → Configure → Remote Servers, or edit the file):

```json
{
  "mcpServers": {
    "peliscan": {
      "type": "streamableHttp",
      "url": "https://peliscan.com/mcp"
    }
  }
}
```

Then ask the user to finish the sign-in page that opens in their browser.

## Check that it works

Call `find_apis` with no arguments, or run the ready-made API `creator.nasa-houston.releases.v1` with `run_api`. Both return data without any learning step.

## Other clients

Claude Code, Cursor, VS Code, Claude and ChatGPT steps are in [README.md](README.md#install). The full agent guide is at https://peliscan.com/install.md.
