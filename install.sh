#!/usr/bin/env bash
# Install Skim as a user-level Claude Code subagent.
#
# Two ways to run:
#   1. From a local clone:  ./install.sh
#   2. One-liner from anywhere:
#        curl -fsSL https://raw.githubusercontent.com/sanimesh96/skim/main/install.sh | bash
#
# Non-interactive: overwrites any existing skim agent without prompting.
# Backups: if a file exists at the destination, it's saved to ${DEST}.bak first.

set -euo pipefail

AGENT_DIR="${HOME}/.claude/agents"
AGENT_FILE="skim.md"
DEST="${AGENT_DIR}/${AGENT_FILE}"
LOCAL_SRC="agents/${AGENT_FILE}"
REMOTE_URL="https://raw.githubusercontent.com/sanimesh96/skim/main/agents/${AGENT_FILE}"

mkdir -p "${AGENT_DIR}"

# Back up any existing install so users don't lose customizations
if [[ -f "${DEST}" ]]; then
  cp "${DEST}" "${DEST}.bak"
  echo "Backed up existing agent to ${DEST}.bak"
fi

# Source the agent from local checkout if available, otherwise fetch from GitHub
if [[ -f "${LOCAL_SRC}" ]]; then
  cp "${LOCAL_SRC}" "${DEST}"
  echo "Installed Skim from local checkout."
elif command -v curl >/dev/null 2>&1; then
  curl -fsSL "${REMOTE_URL}" -o "${DEST}"
  echo "Installed Skim from GitHub."
else
  echo "Error: need either a local checkout (agents/${AGENT_FILE}) or curl on PATH." >&2
  exit 1
fi

cat <<EOF

Installed to: ${DEST}

Next steps:
  1. Enable the Gmail MCP connector in Claude Code (one-time setup):
     https://support.anthropic.com/en/articles/11175166-getting-started-with-custom-connectors-using-remote-mcp
  2. Restart Claude Code so it picks up the new agent.
  3. In any session, say: "run skim"
EOF
