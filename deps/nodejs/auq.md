# nodejs/auq

Installs the `auq` command via npm so questions can be asked and answered interactively.

## Key Commands

| Command | Description |
|---------|-------------|
| `npm` | Node.js package manager; provides `npx` and global installs. |
| `auq` | Wrapper that sets `TMPDIR` then runs `auq-mcp-server`; use for asking (`server`) and answering (`answer <sessionId>`) questions. |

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
