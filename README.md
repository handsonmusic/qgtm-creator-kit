# QGTM Creator Kit

Write AI films and series in plain words, and make them with your QGTM Content credits, from the AI app you already use.

The kit has two parts:
- **Skills**: starting with **AI Series Director**. You describe a scene, an episode or a whole mini-series in your own words, and it writes the character sheets, locations and video prompts (HappyWan, Seedance, Kling), keeps your characters identical from episode to episode, and fixes takes that come back wrong.
- **The QGTM connector**: lets your AI app check prices and make the images and videos with your QGTM credits. It always shows you the price in credits and waits for your yes first.

You need an invited QGTM Content account for the connector. The skills work without it.

## The easy way: let your AI install it

If your AI app can run commands on your computer (**Claude Code, Cursor, Codex, Antigravity, Gemini CLI**), paste this into it:

> Install the QGTM Creator Kit by following https://github.com/handsonmusic/qgtm-creator-kit/blob/main/AGENT-INSTALL.md

QGTM opens in your browser. Open your account menu → **Connected apps** → **Add an app**, name it, select **Create token**, then select **Copy**. That's your only step. Restart your apps when it's done.

## Chat apps (two short steps each)

The connector address for every app is:
```
https://www.qgtmcontent.com/mcp
```

### Claude (web, desktop, phone)
1. **Skill:** download [ai-series-director.skill](https://github.com/handsonmusic/qgtm-creator-kit/raw/main/dist/ai-series-director.skill). In Claude: **Customize → Skills → + Add → Upload skill**, and pick the file.
2. **Connector:** **Customize → Connectors → Add custom connector**. Name it *QGTM Content*, paste the address above, choose **OAuth → Automatic registration**, and sign in to QGTM when asked. In a chat, turn on QGTM Content from the **+** menu → Connectors.

### ChatGPT
- **Business, Enterprise or Edu workspace:**
  1. **Skill:** **Plugins → Skills → Add → Upload from your computer**, and pick [ai-series-director.skill](https://github.com/handsonmusic/qgtm-creator-kit/raw/main/dist/ai-series-director.skill).
  2. **Connector:** **Plugins → + → Add custom MCP server**. Name it *QGTM Content*, paste the address above, choose **OAuth**, and sign in to QGTM.
- **Plus or Free:** make a **Project**, add [CHATGPT-INSTRUCTIONS.md](https://github.com/handsonmusic/qgtm-creator-kit/raw/main/dist/CHATGPT-INSTRUCTIONS.md) as a project file, and paste this into the project's instructions: *"Follow CHATGPT-INSTRUCTIONS.md for every message."* OpenAI only offers custom connectors that can generate to Business, Enterprise and Edu workspaces, so on Plus you paste the prompts into QGTM yourself.

### Grok
1. **Instructions:** make a **Project**, add [GROK-INSTRUCTIONS.md](https://github.com/handsonmusic/qgtm-creator-kit/raw/main/dist/GROK-INSTRUCTIONS.md) as a file, and paste into the instructions: *"Follow GROK-INSTRUCTIONS.md for every message."*
2. **Connector:** on grok.com open **Connectors → Add → Custom**. Name it *QGTM Content*, paste the address above, and sign in to QGTM when asked.

## Try it

> I want a 3-episode cartoon mini-series about a raccoon who runs a food truck.

With the connector on, also try the free check:

> What is my QGTM credit balance? How many credits would a 5-second video cost?

## Disconnect or update

- **Disconnect:** in QGTM, open your account menu → **Connected apps** → **Disconnect**. Your files stay in your QGTM library.
- **Update:** ask your AI to follow AGENT-INSTALL.md again, or re-download the files above.

Setup guides for each app: https://www.qgtmcontent.com/connect/guide
