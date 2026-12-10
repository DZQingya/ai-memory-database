{
  "mcpServers": {
    "unified-memory": {
      "type": "stdio",
      "command": "{{PYTHON}}",
      "args": [
        "{{MCP_SERVER}}"
      ],
      "env": {
        "UNIFIED_MEMORY_URL": "{{MEMORY_URL}}",
        "UNIFIED_MEMORY_AGENT": "{{AGENT}}",
        "UNIFIED_MEMORY_TIMEOUT": "120"
      }
    }
  }
}