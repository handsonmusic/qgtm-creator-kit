# Install instructions for AI agents

You are installing the **QGTM Creator Kit** for the person you're working with. It adds QGTM skills (starting with AI Series Director) to their AI apps and connects the **QGTM Content** connector, which spends their QGTM credits. Do every step you can yourself. The person should only have to sign in or copy one token.

**Never ask the person to paste their QGTM token into the chat, and never print, log or repeat it.** The install script reads it from the clipboard or a hidden prompt.

## If you can run commands on their computer (Claude Code, Cursor, Codex, Antigravity, Gemini CLI)

macOS / Linux:
```bash
git clone --depth 1 https://github.com/handsonmusic/qgtm-creator-kit.git "$HOME/.qgtm-creator-kit" 2>/dev/null || git -C "$HOME/.qgtm-creator-kit" pull --ff-only
bash "$HOME/.qgtm-creator-kit/install.sh"
```

Windows (PowerShell):
```powershell
git clone --depth 1 https://github.com/handsonmusic/qgtm-creator-kit.git "$env:USERPROFILE\.qgtm-creator-kit"; if ($LASTEXITCODE) { git -C "$env:USERPROFILE\.qgtm-creator-kit" pull --ff-only }
powershell -ExecutionPolicy Bypass -File "$env:USERPROFILE\.qgtm-creator-kit\install.ps1"
```

No git? Download https://github.com/handsonmusic/qgtm-creator-kit/archive/refs/heads/main.zip, unzip it, and run the script inside.

Run the script in the background or with a long timeout (up to 6 minutes). Before it starts, tell the person, in one message:

> I'm installing the QGTM Creator Kit. QGTM will open in your browser: open your account menu → **Connected apps** → **Add an app**, name it, select **Create token**, then select **Copy**. That's all. I'll pick it up from your clipboard; don't paste it here.

The script installs the skills into every app it finds, then waits up to 5 minutes for a token that starts with `ck_pat_` on the clipboard. Once it has the token, it clears the clipboard and connects Claude Code, Gemini CLI, Cursor and Antigravity. Tell the person which apps it reports, and ask them to restart those apps.

If they only want the skills: `install.sh --skills-only` (or `install.ps1 -SkillsOnly`).

**Check it worked:** after the restart, call the QGTM `get_balance` tool (free), or ask them to say "What is my QGTM credit balance?"

## If you are Claude in Claude Code

Use `install.sh` above, not the plugin. The plugin's connector signs in through claude.ai, which works in Claude on the web, desktop and phone but not in Claude Code; `install.sh` connects Claude Code with the person's token instead.

## If you are a chat app (Claude web/desktop/phone, ChatGPT, Grok)

You can't install files there. Walk the person through the short steps in README.md for their app. In Claude that is one plugin (Customize → Plugins → Add → Add marketplace → `handsonmusic/qgtm-creator-kit`). Elsewhere it is one skill upload or project file, plus adding the connector URL `https://www.qgtmcontent.com/mcp` with sign-in (OAuth). Give them the direct file link from README.md.

## Updating

Run the same commands again. The script replaces the old skill copies and the old connector entry, and keeps the person's other servers and skills.
