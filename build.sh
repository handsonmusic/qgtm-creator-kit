#!/usr/bin/env bash
# Rebuild every app's version of the kit from skills/ (the single source).
# Run this after ANY skill change, then commit and push:
#   ./build.sh && git add -A && git commit -m "Update skills" && git push
set -euo pipefail
cd "$(dirname "$0")"
VERSION="$(date +%Y.%-m%d.%-H%M)"  # raised on every build so plugin installs update
rm -rf dist plugins
mkdir -p dist plugins/qgtm-creator/.claude-plugin

# 1. Claude plugin: skills + the QGTM connector in one install.
#    claude.ai / Claude Desktop: Customize > Plugins > Add > Add marketplace > handsonmusic/qgtm-creator-kit
#    The connector signs in with QGTM (OAuth); no token goes in this file.
cp -R skills plugins/qgtm-creator/skills
cat > plugins/qgtm-creator/.mcp.json <<EOF
{
  "mcpServers": {
    "qgtm-content": { "type": "http", "url": "https://www.qgtmcontent.com/mcp" }
  }
}
EOF
cat > plugins/qgtm-creator/.claude-plugin/plugin.json <<EOF
{
  "name": "qgtm-creator",
  "displayName": "QGTM Creator",
  "version": "$VERSION",
  "description": "QGTM Creator Kit: the AI Series Director skill for writing AI film and series prompts, plus the QGTM Content connector to run them with your QGTM credits.",
  "author": { "name": "QGTM Content", "url": "https://www.qgtmcontent.com" },
  "homepage": "https://github.com/handsonmusic/qgtm-creator-kit"
}
EOF

# 2. One .skill file per skill (Claude: Customize > Skills > Upload; ChatGPT Business: Plugins > Skills > Upload)
for s in skills/*/; do
  n="$(basename "$s")"
  (cd skills && zip -qr "../dist/$n.skill" "$n" -x '*.DS_Store')
done

# 3. Gemini CLI extension manifest (skills/ is discovered automatically)
cat > gemini-extension.json <<EOF
{
  "name": "qgtm-creator",
  "version": "$VERSION",
  "description": "QGTM Creator Kit skills. Connect the QGTM connector with install.sh or: gemini mcp add --scope user --transport http --header \"Authorization: Bearer YOUR_TOKEN\" qgtm-content https://www.qgtmcontent.com/mcp",
  "contextFileName": "GEMINI.md"
}
EOF

# 4. Single-file instructions for apps without skill folders (ChatGPT Plus/Free Projects, Grok Projects)
python3 -I - "$VERSION" <<'PY'
import os, re, sys
version = sys.argv[1]
parts = []
for name in sorted(os.listdir("skills")):
    d = os.path.join("skills", name)
    if not os.path.isdir(d):
        continue
    body = open(os.path.join(d, "SKILL.md")).read().split("---", 2)[2].strip()
    body = re.sub(r"`references/([\w-]+)\.md`", r'the section "\1"', body)
    parts.append(body)
    refs = os.path.join(d, "references")
    for f in sorted(os.listdir(refs)) if os.path.isdir(refs) else []:
        parts.append("<!-- section: %s -->\n%s" % (f[:-3], open(os.path.join(refs, f)).read().strip()))
text = "\n\n---\n\n".join(parts)
for app in ("ChatGPT", "Grok"):
    head = ("# QGTM Creator Kit - %s project file (version %s)\n\n"
            "Follow these instructions for every message in this project. "
            "Where a section says \"read X\", use the section of that name further down this file.\n\n" % (app, version))
    open("dist/%s-INSTRUCTIONS.md" % app.upper(), "w").write(head + text + "\n")
PY

# 5. Zip of the whole kit for people who download instead of cloning
zip -qr "dist/qgtm-creator-kit.zip" README.md AGENT-INSTALL.md install.sh install.ps1 skills GEMINI.md -x '*.DS_Store'
echo "Built version $VERSION:"; ls -1 dist
