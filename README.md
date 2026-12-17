# Lane Wallet MCP

Lane Wallet lets your AI agent buy from online stores with a card you saved in Lane. You approve each purchase on Lane before anything is charged.

This repository holds the connection details for the hosted server. The server runs at Lane, so there is nothing to install.

| | |
| --- | --- |
| Server URL | `https://mcp.getonlane.com/mcp` |
| Transport | Streamable HTTP |
| Sign-in | OAuth in your browser. No API key. |

## Connect

**Claude Code**

```bash
claude mcp add --transport http lane-wallet https://mcp.getonlane.com/mcp
```

Run `/mcp` in Claude Code, pick `lane-wallet` and choose Authenticate.

**Claude Desktop and claude.ai**

Open Customize > Connectors > Add custom connector. Name it "Lane Wallet" and enter `https://mcp.getonlane.com/mcp`.

**Other MCP clients**

Add a remote Streamable HTTP server with the URL above. This is the entry in the common format:

```json
{
  "mcpServers": {
    "lane-wallet": {
      "type": "http",
      "url": "https://mcp.getonlane.com/mcp"
    }
  }
}
```

Lane accepts sign-in only from clients it recognizes, so some clients cannot connect yet.

To check the connection, ask your agent "Which Lane Wallet am I connected to?"

**Agent Plugins**

This repository is an [Agent Plugin](https://agent-plugins.org/specification). [plugin.json](plugin.json) names the plugin, and [mcp.json](mcp.json) declares the Lane Wallet MCP server.

## How a purchase works

1. Your agent sends Lane the item, the store and the most it can cost.
2. Lane gives you a link. You review the purchase and approve or decline it on Lane.
3. After you approve, your agent gets a one-time Visa token for that purchase, or Lane pays the store directly if the store accepts Lane Payments. The agent never gets the number on your card.

You need a Lane account and a saved card to buy. A purchase at a store that does not accept Lane Payments needs a Visa.

## Example prompts

- "What's in my Lane Wallet?"
- "Buy this with Lane, up to $30 total: <product link>"
- "Show my recent Lane purchases."

## Help

- Setup guide: https://www.getonlane.com/agents/wallet
- Support: help@getonlane.com
- Security reports: security@getonlane.com
- [Privacy policy](https://www.getonlane.com/privacy) and [terms](https://www.getonlane.com/terms-and-conditions)

## License

The files in this repository are under the [MIT License](LICENSE). The Lane service is covered by Lane's terms.
