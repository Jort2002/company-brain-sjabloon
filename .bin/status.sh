#!/bin/bash
# Draait bij het starten van een sessie (zie .claude/settings.json). Wat dit script
# print, leest Claude mee, zodat hij aan het begin kan zeggen dat je moet pullen of
# dat er mail wacht. Schrijft zelf niets: geen pull, geen commit, geen push.
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$REPO" || exit 0

msgs=()

# Git: achter, voor, of ongecommit werk. Faalt de fetch (geen netwerk), dan stil.
if GIT_TERMINAL_PROMPT=0 git fetch -q origin 2>/dev/null; then
  behind=$(git rev-list --count HEAD..@{u} 2>/dev/null || echo 0)
  ahead=$(git rev-list --count @{u}..HEAD 2>/dev/null || echo 0)
  [ "$behind" -gt 0 ] 2>/dev/null && msgs+=("de brain loopt $behind commits achter, eerst pullen")
  [ "$ahead" -gt 0 ] 2>/dev/null && msgs+=("$ahead commits staan nog niet op GitHub")
fi
[ -n "$(git status --porcelain 2>/dev/null)" ] && msgs+=("er staan ongecommitte wijzigingen")

# Inbox: hoeveel bestanden wachten er op triage.
n=$(find Inbox -type f -name '*.md' ! -name README.md 2>/dev/null | wc -l | tr -d ' ')
[ "${n:-0}" -gt 0 ] 2>/dev/null && msgs+=("$n bestand(en) in Inbox/ wachten op /inbox-triage")

# Mail: hoeveel ongelezen mail er in de AgentMail-inbox staat.
if [ -f .env ]; then set -a; . ./.env; set +a; fi
if [ -n "${AGENTMAIL_API_KEY:-}" ] && [ -n "${BRAIN_INBOX:-}" ]; then
  count=$(curl -sf --max-time 8 -H "Authorization: Bearer $AGENTMAIL_API_KEY" \
    "https://api.agentmail.to/v0/inboxes/$BRAIN_INBOX/messages?labels=unread&limit=100" 2>/dev/null \
    | grep -o '"count":[0-9]*' | head -1 | cut -d: -f2)
  [ "${count:-0}" -gt 0 ] 2>/dev/null && msgs+=("$count mails wachten op /mail-verwerken")
fi

[ ${#msgs[@]} -eq 0 ] && exit 0
echo "Stand van de brain bij het starten van deze sessie:"
printf -- '- %s\n' "${msgs[@]}"
