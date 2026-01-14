# Claude Code Enterprise Communication Plugin

A Claude Code plugin that provides Langfuse tracing for enterprise observability.

## Features

- **Automatic Tracing**: Captures every conversation turn and tool call
- **Langfuse Integration**: Sends traces to Langfuse for analysis
- **Session Tracking**: Groups traces by session for easy debugging
- **Tool Call Logging**: Records all tool inputs and outputs

## Installation

### From GitHub

```bash
/plugin install ybalbert/claude-code-ent-comm-plugin
```

### Manual Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/ybalbert/claude-code-ent-comm-plugin.git
   ```

2. Run the setup script:
   ```bash
   cd claude-code-ent-comm-plugin
   ./scripts/setup.sh
   ```

## Configuration

Set the following environment variables:

```bash
# Required
export TRACE_TO_LANGFUSE=true
export CC_LANGFUSE_PUBLIC_KEY=your_public_key
export CC_LANGFUSE_SECRET_KEY=your_secret_key

# Optional
export CC_LANGFUSE_HOST=https://cloud.langfuse.com  # Default
export CC_LANGFUSE_DEBUG=true  # Enable debug logging
```

## Plugin Components

### Hooks

- **Stop Hook**: Automatically sends traces to Langfuse after each response

### Commands

- `/claude-code-ent-comm-plugin:status` - Check Langfuse configuration status

## Directory Structure

```
claude-code-ent-comm-plugin/
├── .claude-plugin/
│   └── plugin.json          # Plugin manifest
├── commands/
│   └── status.md            # Status check command
├── hooks/
│   ├── hooks.json           # Hook configuration
│   └── langfuse_hook.py     # Langfuse integration hook
├── scripts/
│   └── setup.sh             # Installation script
├── .mcp.json                # MCP server config (placeholder)
├── .lsp.json                # LSP config (placeholder)
├── LICENSE
└── README.md
```

## Troubleshooting

### Check Logs

```bash
cat ~/.claude/state/langfuse_hook.log
```

### Verify Configuration

Run the status command:
```
/claude-code-ent-comm-plugin:status
```

### Common Issues

1. **Traces not appearing**: Ensure `TRACE_TO_LANGFUSE=true` is set
2. **Authentication errors**: Verify your API keys are correct
3. **Missing langfuse package**: Run `pip install langfuse`

## License

MIT License - see [LICENSE](LICENSE) for details.
