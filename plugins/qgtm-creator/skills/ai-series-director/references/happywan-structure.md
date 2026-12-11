# HappyWan prompt format

This format follows the Higgsfield HappyWan prompt guide (higgsfield.ai/blog/happy-wan-prompt-guide), and it is the same layout the QGTM Content "Enhance" rewriter produces. A prompt written this way is ready to run as it is, so you never need to pay for an enhance pass.

HappyWan is a multimodal video model. It makes up to 45 seconds in one generation, at 480p, 720p or 1080p, with sound and spoken dialogue. One generation can hold several shots with hard cuts between them.

## Limits to respect

- **Prompt length:** up to 20,000 characters.
- **Reference images:** up to 50.
- **Reference videos and audio:** up to 10 each, with a 45-second total for each kind.
- Check the current limits in the tool you're using, because they change.

## What each reference kind gives

- An **image ref** gives a look: a face, an outfit, a creature, a place.
- A **video ref** gives motion or cut rhythm.
- An **audio ref** gives voice timbre, never its words.

## Modes

| Mode | Inputs | Use it for |
|---|---|---|
| References | Up to 50 images, 10 videos, 10 audio | Keeping characters, props and places the same across shots. This is the default for episodes. |
| Frames | A start image, an end image, or both | Controlling exactly how a clip opens and ends, such as a part 2 that starts on part 1's last frame. |
| Extend | A source video plus optional images and audio | Continuing a clip forward. It keeps the previous camera angle. |
| Edit | A source video plus optional images and audio | Restyling, replacing, removing or adding elements, or rewriting dialogue. The output keeps the source length. |

## Where HappyWan is strong and where it is weak

- **Strong:** camera moves and wide shots, action, physics, natural elements (fire, water, weather, smoke), acting with sound, and single sequences up to 45 seconds.
- **Weak:** hands and small objects (they morph), exact fidelity to an asset, and keeping a style the same across separate generations.
- So build shots around movement and big readable action. Don't hang a beat on a tiny prop in close-up.

## References-mode prompt: the block order

Write these blocks, in this order, with these exact headings. Use plain sentences. Write no brackets, placeholders or markdown inside the prompt.

```
SCENE
One paragraph: who, where, what happens from start to end. Plain, physical, present tense.

REFERENCES
图1: character reference, owns the driver's body, track jacket, joggers, and sneakers.
图2: character reference, owns the driver's face, beard, sunglasses, and watch.
图3: location reference, owns the intersection, storefronts, subway railing, and clock tower.
(one line per ref, in upload order; say WHAT IT OWNS, do not re-describe how it looks)

DIALOGUE
17.0-19.4s a man in the crowd says loudly, laughing: "Yo! The dog got moves!"
27.0-28.6s the driver says in a low, relaxed, gravelly baritone: "Aight. Load up."

FORMAT
6 shots with hard cuts at 5s, 11s, 15.5s, 21s, and 26s, and nowhere else.

SHOT 1 (0-5s)
Camera position + one move + framing. Then the action, physically. Where each person and prop is.

SHOT 2 (5-11s)
...

AUDIO
Audio: every named sound, foreground and background, and dialogue. No music.

STYLE
Look, film stock, light source -> path -> surface -> colour mood. Texture.

LOCKS
One-sentence rules that must hold in every shot: one of each character, outfits, which hand holds what,
where each subject stays, what never happens. End with: Faces between lines rest with the mouth closed.
```

## Staging map: camera, sides and paths (write this before any SHOT block)

Most bad takes come from geography: a character ends up on the wrong side, squeezes past someone, or swaps places between cuts. The model only knows the geography you write down. Before writing the shots, make a staging map for yourself, then put its facts into the prompt.

1. **Fix the subject's own sides.** Name left and right from the subject's point of view, and write them in LOCKS. For example: "The car is left-hand drive: the driver's door and seat are on the car's left side; the passenger door and passenger seat are on the car's right side." For a room: "The door is on the room's north wall, the window on the east wall." For two people at a table: "Maya sits on the table's left end, Dex on the right end."
2. **Place the camera every shot.** Name where it physically stands relative to the subject: "from the car's front right corner", "outside the passenger door", "from behind the car", "from on the hood, behind the dog". Never write just "medium shot" with no position.
3. **Translate subject sides into frame sides.** If the camera faces the subject, the subject's left is on the right of the frame. Write both, for example: "because the camera faces the car, the car's left side is on the right of the frame. The driver sits on the car's left side, frame right." If the camera looks from behind, they match: "seen from behind, the driver is on the left of the frame."
4. **Give every move a start side, a route and an end side.** Write it like a stage direction: "walks forward on the passenger half of the hood, toward the camera, away from the driver; hops down at the car's front right corner; leaps over the passenger door; drops into the passenger seat on the car's right side." Never just "gets in the car".
5. **Film a move from the side it ends on.** Put the camera where the action finishes, so the subject moves toward the lens and away from everyone else. A dog getting into the passenger seat is filmed from the passenger side. If it's filmed from the driver's side, he will cross in front of the driver.
6. **Split a move that changes sides into two shots.** For example: hood to ground (from the front corner), then ground to seat (from outside that door). One locked-off shot per stage, 2 to 3 seconds each.
7. **Lock the forbidden routes.** For example: "The dog never passes in front of the driver, never touches the driver's door, never walks on the driver's half of the hood." Then add "From 4s on, the dog stays in the passenger seat."
8. **Restate positions after every cut.** Every shot block repeats where each subject is ("the driver behind the wheel on the car's left, the dog upright in the passenger seat on the car's right").
9. **Don't promise an exact opening frame in References mode.** HappyWan treats a last-frame ref as guidance and may open on a new angle. Give it the line "owns where X and Y are and the light at the start". For a frame-exact start, use Frames mode.

Check before handing over: for each shot, can you say where the camera is, which side of frame each subject is on, and where every moving thing starts and ends? If not, the shot isn't ready.

## Reference syntax

- **QGTM Content connector:** write `图1`, `图2`, and so on. The number is the ref's position in the `reference_images` list. Use `视频1` for reference videos and `音频1` for reference audio.
- **Higgsfield web UI:** use the live chips `@Image1`, `@Video1`, `@Audio1`.
- Either way, upload order is the slot number.
- Each REFERENCES line says what the ref **owns**, for example "owns the dog's face, body, cap, t-shirt, chain, and toe ring". The model already sees the image, and re-describing it in detail can distort it.
- When two refs make one subject, split the ownership: one owns the face, the other owns the body and outfit.
- A style-only ref owns the look only, for example "owns the crowd density, streetwear, camcorders and film color". Say in LOCKS what to leave out of it, for example "Use none of 图6's cars."

## Writing the SHOT blocks

- **Header:** `SHOT n (start-end s)`. The ranges chain with no gaps, and the last one ends exactly at the selected duration. The FORMAT line lists the same cut times.
- **Camera first, then action.** Use plain film terms: wide shot, medium close-up, locked-off, slow dolly-in, tracking shot, handheld push-in, drone pull-back. Give each shot one camera move.
- **Camera position is a lock, not decoration.** Say where the camera physically is relative to the subjects, for example "from just in front of the grille, looking up over the hood". If a subject must stay in one place, choose angles where that place sits between the camera and the next subject. Side and rear angles let the model move people around. See "Spatial drift" below.
- **Positions:** state where every person or animal is, for example "on the hood", "the man on the left", "behind the wheel". State them again in each shot that subject appears in.
- **Moving props and vehicles get a route:** where they are at each timestamp.
- **Beats inside a shot:** for shots with a line or a key action, time the beats, for example "26-27s: stares forward. 27-28.6s: speaks around the cigar. 28.6-30s: flicks his eyes to the passenger seat."
- **Concrete nouns:** "wheat work boots, baggy jeans, leather jackets" works better than "90s fashion".
- **Physical action only:** what happens, what touches what, what bends, from which side something enters.
- **Same name every time:** "the driver", "the dog". Never "he" in one shot and "our hero" in another.

## Dialogue

- Write one line per spoken line in DIALOGUE, in the form `start-end s` + the speaker + their tone + the line in quotes.
- In the shot where a line happens, give the speaker a beat that says they speak. Turn their face toward the camera so the lip-sync shows.
- Allow about 2.5 words per second. A 2.4-second window holds about 6 words. If a line doesn't fit, widen the window or cut words.
- Give one speaker per window. Never put two lines on top of each other.
- Give the line people will quote its own locked close-up shot, with a beat of silence before it.

## AUDIO, STYLE and LOCKS

- **AUDIO:** name every sound, for example "V8 engine burble, exhaust crackles, rising police sirens, crowd roaring". End with "No music." unless the show wants a score.
- **STYLE:** the genre and period line, the light written as source -> path -> lit surface -> colour mood, then the film or animation texture.
- **LOCKS:** short rules that hold for the whole clip. For example: "One driver, one dog, one silver roadster." "The cigar stays in the right corner of the driver's mouth in every shot." "The dog is always on the hood in front of the windshield." "No smartphones." Then the never-list. End with "Faces between lines rest with the mouth closed."

## Two-part clips (30 s + 30 s)

1. **Part 1:** set `return_last_frame: true`. Design part 1's last shot as the opening frame of part 2. Everyone should be exactly where part 2 needs them.
2. **Part 2:** upload part 1's last frame and add it as the last reference. Give it this REFERENCES line: `图N: start frame, owns the opening composition, positions and light of SHOT 1`.
3. In part 2's SCENE, open with "Continuing from 图N".
4. Repeat part 1's LOCKS word for word, and update only what the story changes.

## Worked example (References mode, 30 s, 9:16)

```
SCENE
The driver sits behind the wheel of the silver roadster, rolling in slow clockwise circles in the center of a crowded Brooklyn four-way intersection. A huge blue-grey mastiff in a cap and t-shirt stands on the car's hood, in front of the windshield, dancing a two-step while the crowd cheers. Police cars approach down the avenue with flashing lights. The driver stays calm and tells the dog to get in.

REFERENCES
图1: character reference, owns the driver's body, track jacket, joggers, and sneakers.
图2: character reference, owns the driver's bald head, black beard, gold aviator sunglasses, and gold watch.
图3: character reference, owns the dog's face, body, cap, t-shirt, chain, and toe ring.
图4: vehicle reference, owns the silver roadster, crystal trim, red leather seats, and wheels.
图5: location reference, owns the intersection, corner deli, brick walk-ups, subway railing, globe lamps, and clock tower.
图6: style reference, owns the late-90s streetwear crowd, camcorders, tire smoke on asphalt, and warm film color.

DIALOGUE
17.0-19.4s a man in the crowd says loudly, laughing: "Yo! The dog got moves!"
27.0-28.6s the driver says in a low, relaxed, gravelly baritone: "Aight. Load up."

FORMAT
6 shots with hard cuts at 5s, 11s, 15.5s, 21s, and 26s, and nowhere else.

SHOT 1 (0-5s)
...
SHOT 6 (26-30s)
...

AUDIO
Audio: V8 engine burble, exhaust crackles, tire squeals, crowd roaring, whistling, rhythmic clapping, camcorder beeps, paws thudding on metal, chain clinking, rising police sirens, and dialogue. No music.

STYLE
Photorealistic gritty late-1990s Brooklyn street takeover. Golden hour: low sun from behind the clock tower rakes across brick facades and faces, hard star sparkles on the crystal trim and the chain, warm amber glow on the asphalt. Warm 35mm film grain, slight halation, real skin texture.

LOCKS
One driver, one dog, one silver roadster. The dog is always on the hood in front of the windshield; never inside the car, never beside or behind the driver. The cigar stays in the right corner of the driver's mouth in every shot. The car never touches the crowd. No smartphones. Natural sound only. Faces between lines rest with the mouth closed.
```

## Single-shot format (Seedance, Kling, or a one-shot HappyWan realism clip)

```
NO MUSIC ANYWHERE IN THIS FILM - real recorded sound only.
ONE CONTINUOUS HANDHELD CINEMATIC SHOT, [N] SECONDS. NO CUTS.

INPUTS:
@Image1 = THE PLACE - THE ONLY SOURCE OF THE LOCATION. Nothing is invented or added.
@character_sheet = [NAME] - THE ONLY SOURCE OF THEIR LOOK. Ignore the grey backdrop and panel layout.
SIZE: [a size the model can check inside the frame].

THE MOMENT: [beat by beat, from the first frame]
CAMERA: [who holds it, where, how it moves and why]
LOOK: [lens and film/animation texture]
LIGHT: [the same light as the location plate]
REALISM: [weight, contact, skin, fabric; nothing glides, nothing floats]
SOUND DESIGN, NO MUSIC: [every sound, in order]
NEGATIVE: [what must not happen, specific to this scene]
```

For a genre other than live-action realism, replace the "NO MUSIC" and "REALISM" lines with the style profile's own lines.

## Edit mode (V2V)

- Open with one line that states the whole job, for example "Keep 视频1 unchanged and add one man on the left."
- Then write the blocks KEEP, ADD, ACTION, LINES, SOUND and LOCKS.
- **KEEP:** list everything that must stay the same.
- **ADD:** the reference is the only source of the new element's look. Place it in the frame.
- **ACTION and LINES:** turn a speaker's head toward the camera before they talk. Give each speaker one quoted line with a tone.

## Rapid troubleshooting (symptom -> fix)

| Symptom | Fix |
|---|---|
| **Wrong-side entry:** a character takes the wrong route, such as the dog crossing past the driver to get into the car | Follow the Staging map. Fix the subject's own sides in LOCKS, film the move from the side it ends on, split it into two shots, and lock the forbidden route. |
| **Spatial drift:** a character jumps to the wrong place, such as the dog leaving the hood for the seat beside the driver | Add a position rule to LOCKS ("always on the hood in front of the windshield; never inside the car, never beside or behind the driver"). Shoot every shot from the side where that position sits between the camera and the other subject, for example from in front of the grille or over the dog's back toward the driver. Drop side and rear angles. Restate the position in every shot. |
| Prop disappears in some shots (cigar, glasses) | Name the prop and its exact place in every shot it should appear in, and add it to LOCKS. Avoid the close-up depending on it, because small props morph. |
| Swallowed or rushed speech | Shorten the line or widen its window. Isolate it in its own close-up and turn the speaker to the camera. |
| Reference or watermark bleed | Say only what each ref owns, and add "use none of 图N's ..." to LOCKS. |
| Wardrobe or prop drift | Use identical names in every shot, lock which hand holds what, and name the trigger for any change. |
| Wrong sound | Name the specific sounds in AUDIO. |
| Jittery camera | Use one slow move per shot. |
| Blended people | State each person's position in every shot. |
| Character changes between shots | Strengthen LOCKS and give face and outfit their own refs. |
| Late-shot action stretching | Make the last shot end exactly at the selected duration. |
| Hands or small objects morph | Use sharper refs and simpler motion, and keep the beat off the small object. |
| Style drift between parts | Reuse the same refs and the same LOCKS and STYLE text word for word. |

## Cost (Higgsfield credits per second, 16:9, audio on, no refs)

| Model | 480p | 720p | 1080p |
|---|---|---|---|
| HappyWan | 1.75 | 3.5 | 6.75 |
| HappyWan Prime | 2.25 | 4.75 | 9.25 |

Reference videos and Extend source clips add to the cost. On the QGTM connector, always use its estimate tool for the real price.
