#!/bin/bash
# Levert de Authorization-header voor een MCP-server in .mcp.json.
#
# Claude Code draait dit script bij elke verbinding en verwacht een JSON-object met
# headers. De waarde komt uit .env in deze map (staat in .gitignore). Staat er geen
# .env, dan kijkt hij in je omgeving.
#
# Aanroep: mcp-headers.sh AGENTMAIL_API_KEY
set -u

VAR="${1:?geef de naam van de variabele mee}"
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [ -f "$REPO/.env" ]; then
  set -a
  # shellcheck disable=SC1091
  . "$REPO/.env"
  set +a
fi

value="${!VAR:-}"

# Geen waarde: een leeg object. Die ene koppeling verbindt dan niet, maar de sessie
# start gewoon.
if [ -z "$value" ]; then
  echo '{}'
  exit 0
fi

printf '{"Authorization": "Bearer %s"}\n' "$value"
