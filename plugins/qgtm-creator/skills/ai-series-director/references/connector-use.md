# Running prompts through the QGTM connector

This skill works with or without a generation connector. Without one, hand over the prompts and the upload order. With the **QGTM Content** connector connected (Claude, ChatGPT, Cursor, Antigravity, Gemini CLI or Grok), you can run the generations for the user, paid from their QGTM credits.

## The QGTM tools

| Tool | What it does | Costs credits? |
|---|---|---|
| `get_balance` | Credit balance and the per-run credit limit | No |
| `search_models` | Find models (filter by `image`, `video`, `audio`) | No |
| `get_model_schema` | A model's inputs, choices, limits and reference syntax | No |
| `estimate_cost` | Exact price and hold for these inputs; returns a `quote_id` | No |
| `list_characters` | The user's saved QGTM characters (pass `character_id` to use one) | No |
| `start_run` / `end_run` | Open and close a generation run (each run has an owner-set limit) | No |
| `upload_media` | Upload a reference image, video or audio from a public HTTPS URL | No |
| `generate` | Start the job with the confirmed `quote_id` | **Yes** |
| `wait_for` | Wait up to 60 s for jobs; returns 24-hour download links | No |
| `get_generation`, `list_generations`, `get_download_link` | Status, history, links | No |
| `enhance_prompt` | Paid prompt rewrite | **Yes** - never use it on a prompt this skill wrote |

## Before any paid run

1. `search_models` for the model you need (HappyWan for multi-shot with dialogue; a photoreal image model for sheets; a cheap cinematic image model for plates).
2. `get_model_schema`: allowed durations, aspect ratios, resolutions, how many references, and the reference syntax to use in the prompt (for example `图1` or `@Image1`).
3. `upload_media` for each reference, **in slot order** (first upload = slot 1). Put the returned URLs in the input in the same order.
4. `estimate_cost` with the exact inputs.
5. Tell the user in one line: model, length, aspect, resolution, number of refs, **price in credits**. **Wait for a clear yes.** One yes covers one job; a batch needs the batch total.
6. `start_run` (once per working session), then `generate` with the `quote_id`, a new `request_key`, and the exact prompt the user saw.

## After the run

- `wait_for` the ID. If it's still running, call `wait_for` again. **Never call `generate` again to "retry"**: reuse the same `request_key` if a call failed, so nothing is charged twice. If the outcome is "unknown", check `get_generation` later instead of resubmitting.
- Give the user the download link (it expires in 24 hours; the file stays in their QGTM library) and the prompt version that made it (`E03.S1 v2`).
- If the take is wrong, go to "Fixing a take" in SKILL.md, show the changed lines, and get a new estimate and a new yes before re-running.
- If a run hits its credit limit, say so and `start_run` a new one only after the user agrees.
- Likeness jobs (a real person's face, lip-sync) may need consent given on the QGTM website by that person. If a job is refused for consent, give the user the link from the error.

## Settings that usually work

| Asset | Model type | Aspect | Notes |
|---|---|---|---|
| Character sheet | strong photoreal or style-matched image model | 16:9 | 2K; generate 2-4, keep the best |
| Creature photo | photoreal image model | 16:9 | identical prompt per creature |
| Location plate | cheap cinematic image model | 16:9 | the shared light word for word |
| Scene (multi-shot, dialogue) | HappyWan | 4:3 film look, 9:16 vertical drama, 16:9 widescreen | 1080p, sound on, up to ~45 s |
| Scene (single shot) | Seedance / Kling / HappyWan | as the show | 5-15 s |

Location plates may be wider than the scene's aspect; the video model only takes the place from them.

## Setup

The QGTM Creator Kit (https://github.com/handsonmusic/qgtm-creator-kit) installs this skill and the connector. Setup guides for each app: https://www.qgtmcontent.com/connect/guide
