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

Install the plugin:

```text
/plugin marketplace add Lane-Technologies-Inc/lane-wallet-mcp
/plugin install lane-wallet@getonlane
```

Or connect the server alone:

```bash
claude mcp add --transport http lane-wallet https://mcp.getonlane.com/mcp
```

Either way, run `/mcp` in Claude Code, pick the Lane server and choose Authenticate. You need only one of the two. If you already added the server with `claude mcp add`, Claude Code keeps that connection and skips the plugin's copy, so you won't get two.

**Purchase hint (Claude Code plugin, off by default)**

The plugin has one option, "Purchase hint". When it's on, a small script checks each message you send for shopping words, such as "buy me", "order more coffee pods" or "book a table for 4". On a match, it adds one note for Claude: the message looks like a purchase, and Lane's `get_account` tool is the place to start if you want to shop, book, reorder or pay. Claude still decides what to do. Coding messages such as "git checkout main" or "fix the shopping cart reducer" don't match.

It's off unless you turn it on. To turn it on, open `/plugin`, pick `lane-wallet` and set Purchase hint to on, or install with:

```bash
claude plugin install lane-wallet@getonlane --config purchase_gate=true
```

The script runs on your computer. It reads only the text of each message, writes nothing and sends nothing anywhere. It needs `sh`, `sed` and `grep`, so on Windows it runs only under Git Bash or WSL.

**Claude Desktop and claude.ai**

Open Customize > Connectors > Add custom connector. Name it "Lane Wallet" and enter `https://mcp.getonlane.com/mcp`.

**Other MCP clients**

Add a remote Streamable HTTP server with the URL above. [mcp.json](mcp.json) has the entry in the common format. Lane accepts sign-in only from clients it recognizes, so some clients cannot connect yet.

To check the connection, ask your agent "Which Lane Wallet am I connected to?"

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
