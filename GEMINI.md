# QGTM Creator Kit

This extension adds the QGTM Creator Kit skills (in `skills/`). When the person describes a scene, episode, series, character or asks for an AI video or image prompt, use the `ai-series-director` skill.

If the `qgtm-content` MCP server is connected, you can run the prompts with the person's QGTM credits. Always call `estimate_cost` first, tell them the price in credits, and wait for a clear yes before `generate`.
