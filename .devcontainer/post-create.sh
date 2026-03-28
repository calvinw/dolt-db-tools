#!/bin/bash
set -e

mkdir -p ~/.ssh && ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519 -N '' 2>/dev/null || true
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc

DOLT_MCP_URL="https://bus-mgmt-databases.mcp.mathplosion.com/mcp-dolt-database/sse"

# ─── 1. Claude Code ───────────────────────────────────────────────────────────
claude mcp add --scope project --transport sse dolt "$DOLT_MCP_URL"

# ─── 2. GitHub Copilot CLI ────────────────────────────────────────────────────
mkdir -p ~/.copilot
cat > ~/.copilot/mcp-config.json << 'EOF'
{
  "mcpServers": {
    "dolt": {
      "type": "sse",
      "url": "https://bus-mgmt-databases.mcp.mathplosion.com/mcp-dolt-database/sse"
    }
  }
}
EOF

# ─── 3. OpenCode ──────────────────────────────────────────────────────────────
opencode mcp add --transport sse dolt "$DOLT_MCP_URL"

# ─── 4. Gemini CLI ────────────────────────────────────────────────────────────
mkdir -p ~/.gemini
cat > ~/.gemini/settings.json << 'EOF'
{
  "mcpServers": {
    "dolt": {
      "type": "sse",
      "url": "https://bus-mgmt-databases.mcp.mathplosion.com/mcp-dolt-database/sse"
    }
  }
}
EOF

# ─── 5. Crush ─────────────────────────────────────────────────────────────────
mkdir -p ~/.config/crush
cat > ~/.config/crush/config.json << 'EOF'
{
  "$schema": "https://charm.land/crush.json",
  "mcp": {
    "dolt": {
      "type": "sse",
      "url": "https://bus-mgmt-databases.mcp.mathplosion.com/mcp-dolt-database/sse"
    }
  }
}
EOF
