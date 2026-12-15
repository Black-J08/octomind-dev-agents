# nodejs/npm

Installs Node.js and npm so `npx` can run MCP servers such as `auq-mcp-server`.

## Key Commands

| Command | Description |
|---------|-------------|
| `npm` | Node.js package manager; provides `npx` to run MCP servers without a global install. |
| `npx` | Runs a package binary (for example `npx -y auq-mcp-server@3.4.0 server`) without installing it globally. |

## Common Usage

```bash
# Ask questions via the MCP server (handled by the capability)
npx -y auq-mcp-server@3.4.0 server

# Answer questions via the CLI (wrapper sets TMPDIR automatically)
auq answer <sessionId>

# Interactive TUI
auq
```

## Links

- [Homepage](https://nodejs.org/)
- [Documentation](https://docs.npmjs.com/)
