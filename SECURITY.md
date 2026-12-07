# Security policy

## Reporting a vulnerability

Please report security problems privately. Do not open a public issue.

- Use GitHub's **Report a vulnerability** button on the [Security tab](https://github.com/MosheWeinreb/peliscan-plugin/security) of this repository, or
- contact us through https://peliscan.com/support and say it is a security report.

We will confirm receipt and keep you updated while we fix it.

## What this plugin contains

This repository only holds the Claude Code plugin files. The plugin connects to the hosted Peliscan MCP server at `https://peliscan.com/mcp`, which uses OAuth sign-in in your browser.

- The plugin never asks for, stores or sends API keys or passwords.
- Never paste a Peliscan API key or token into a chat, an issue or a pull request.
- You can revoke a connection at any time by disconnecting Peliscan in your MCP client.
