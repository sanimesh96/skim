#!/usr/bin/env bash
# Install skim as a user-level Claude Code subagent.
# Run from the repo root: ./install.sh

set -euo pipefail

AGENT_DIR="${HOME}/.claude/agents"
SRC="agents/skim.md"
DEST="${AGENT_DIR}/skim.md"

if [[ ! -f "${SRC}" ]]; then
  echo "Error: ${SRC} not found. Run this script from the repo root." >&2
  exit 1
fi

mkdir -p "${AGENT_DIR}"

if [[ -f "${DEST}" ]]; then
  echo "An existing skim agent is already installed at:"
  echo "  ${DEST}"
  read -r -p "Overwrite? [y/N] " reply
  if [[ ! "${reply}" =~ ^[Yy]$ ]]; then
    echo "Aborted."
    exit 0
  fi
fi

cp "${SRC}" "${DEST}"
echo "Installed skim to ${DEST}"
echo ""
echo "Next steps:"
echo "  1. Make sure the Gmail MCP connector is enabled in Claude Code."
echo "     See: https://support.anthropic.com/en/articles/11175166-getting-started-with-custom-connectors-using-remote-mcp"
echo "  2. Restart Claude Code so it picks up the new agent."
echo "  3. In any session, ask:"
echo "       \"run skim\""
echo "       \"skim my inbox for yesterday\""
echo "       \"what's in my inbox today\""
