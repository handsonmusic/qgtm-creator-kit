#!/usr/bin/env bash
# QGTM Creator Kit installer (macOS / Linux).
# Installs the kit's skills into every AI app found on this computer and connects
# the QGTM Content connector to the apps that use a token.
#
#   ./install.sh                 skills + connector
#   ./install.sh --skills-only   skills only
#   QGTM_TOKEN=ck_pat_... ./install.sh   use this token instead of asking
#
# The token is never printed. When run by an AI agent (no keyboard), the script
# waits for the person to copy their token in QGTM and reads it from the clipboard.
set -euo pipefail

URL="https://www.qgtmcontent.com/mcp"
SITE="https://www.qgtmcontent.com/"
NAME="qgtm-content"
HERE="$(cd "$(dirname "$0")" && pwd)"
SKILLS_ONLY=0
[ "${1:-}" = "--skills-only" ] && SKILLS_ONLY=1

say() { printf '%s\n' "$*"; }
installed=()

# ---------------------------------------------------------------- skills
# Folders each app reads skills from. A folder is used only when its app exists.
copy_skills() { # $1 = target skills dir, $2 = app label
  mkdir -p "$1"
  for s in "$HERE"/skills/*/; do
    n="$(basename "$s")"
    rm -rf "$1/$n"
    cp -R "$s" "$1/$n"
  done
  installed+=("$2")
}

[ -d "$HOME/.claude" ] || command -v claude >/dev/null 2>&1 && copy_skills "$HOME/.claude/skills" "Claude Code"
[ -d "$HOME/.cursor" ] && copy_skills "$HOME/.cursor/skills" "Cursor"
[ -d "$HOME/.codex" ] || command -v codex >/dev/null 2>&1 && copy_skills "$HOME/.codex/skills" "Codex"
if [ -d "$HOME/.gemini" ]; then
  copy_skills "$HOME/.gemini/config/skills" "Antigravity"
  [ -d "$HOME/.gemini/antigravity" ] && copy_skills "$HOME/.gemini/antigravity/skills" "Antigravity (legacy folder)"
  copy_skills "$HOME/.gemini/skills" "Gemini CLI"
fi
# Shared folder several agents read
copy_skills "$HOME/.agents/skills" "Other agents (~/.agents/skills)"

say "Skills installed for: ${installed[*]}"
[ "$SKILLS_ONLY" = 1 ] && { say "Skipped the connector (--skills-only)."; exit 0; }

# ------------------------------------------------------------- the token
needs_token=0
command -v claude >/dev/null 2>&1 && needs_token=1
command -v gemini >/dev/null 2>&1 && needs_token=1
[ -d "$HOME/.cursor" ] && needs_token=1
[ -d "$HOME/.gemini/antigravity" ] && needs_token=1
if [ "$needs_token" = 0 ]; then
  say "No token-based app found (Claude Code, Cursor, Antigravity, Gemini CLI)."
  say "Claude and ChatGPT connect by signing in - see README.md."
  exit 0
fi

TOKEN="${QGTM_TOKEN:-}"
valid() { [[ "$1" =~ ^ck_pat_[A-Za-z0-9._-]{16,}$ ]]; }
clip() { if command -v pbpaste >/dev/null 2>&1; then pbpaste; elif command -v wl-paste >/dev/null 2>&1; then wl-paste -n 2>/dev/null; elif command -v xclip >/dev/null 2>&1; then xclip -o -selection clipboard 2>/dev/null; fi; }
clear_clip() { if command -v pbcopy >/dev/null 2>&1; then printf '' | pbcopy; elif command -v wl-copy >/dev/null 2>&1; then wl-copy --clear; elif command -v xclip >/dev/null 2>&1; then printf '' | xclip -selection clipboard; fi; }

if ! valid "$TOKEN"; then
  say ""
  say "One step for you: in QGTM, open your account menu -> Connected apps -> Add an app,"
  say "name it (for example 'My computer'), select Create token, then select Copy."
  (command -v open >/dev/null 2>&1 && open "$SITE") || (command -v xdg-open >/dev/null 2>&1 && xdg-open "$SITE") || true
  if [ -t 0 ]; then
    printf 'Paste the token here (it stays hidden), or just copy it and press Enter: '
    read -rs TOKEN || true; echo
    valid "$TOKEN" || TOKEN="$(clip || true)"
  else
    say "Waiting up to 5 minutes for the token on the clipboard..."
    for _ in $(seq 1 150); do
      c="$(clip || true)"
      if valid "$c"; then TOKEN="$c"; break; fi
      sleep 2
    done
  fi
  valid "$TOKEN" || { say "No QGTM token found. Run ./install.sh again when you have it."; exit 1; }
  clear_clip || true
  say "Token received."
fi

# ------------------------------------------------------ connect each app
connected=()
HEADER="Authorization: Bearer $TOKEN"

if command -v claude >/dev/null 2>&1; then
  claude mcp remove --scope user "$NAME" >/dev/null 2>&1 || true
  claude mcp add --scope user --transport http "$NAME" "$URL" --header "$HEADER" >/dev/null && connected+=("Claude Code")
fi
if command -v gemini >/dev/null 2>&1; then
  gemini mcp remove --scope user "$NAME" >/dev/null 2>&1 || true
  gemini mcp add --scope user --transport http --header "$HEADER" "$NAME" "$URL" >/dev/null && connected+=("Gemini CLI")
fi

# JSON configs: keep every other server, replace only ours.
merge_json() { # $1 file, $2 url key ("url" or "serverUrl")
  mkdir -p "$(dirname "$1")"
  QGTM_FILE="$1" QGTM_KEY="$2" QGTM_URL="$URL" QGTM_NAME="$NAME" QGTM_T="$TOKEN" python3 -I - <<'PY'
import json, os
f = os.environ["QGTM_FILE"]
try:
    data = json.load(open(f))
except (FileNotFoundError, ValueError):
    data = {}
data.setdefault("mcpServers", {})[os.environ["QGTM_NAME"]] = {
    os.environ["QGTM_KEY"]: os.environ["QGTM_URL"],
    "headers": {"Authorization": "Bearer " + os.environ["QGTM_T"]},
}
tmp = f + ".tmp"
with open(tmp, "w") as out:
    json.dump(data, out, indent=2)
os.chmod(tmp, 0o600)
os.replace(tmp, f)
PY
}
if [ -d "$HOME/.cursor" ]; then
  [ -f "$HOME/.cursor/mcp.json" ] && cp "$HOME/.cursor/mcp.json" "$HOME/.cursor/mcp.json.bak"
  merge_json "$HOME/.cursor/mcp.json" "url" && connected+=("Cursor")
fi
if [ -d "$HOME/.gemini/antigravity" ]; then
  f="$HOME/.gemini/antigravity/mcp_config.json"
  [ -f "$f" ] && cp "$f" "$f.bak"
  merge_json "$f" "serverUrl" && connected+=("Antigravity")
fi

say "QGTM connector added to: ${connected[*]:-none}"
say "Restart those apps, then try: \"What is my QGTM credit balance?\""
say "Claude (web/desktop/phone), ChatGPT and Grok connect by signing in - see README.md."
