# Asset prompts

Assets are the pictures the video model copies from, so it never guesses what a character or place looks like. Without them, faces and places change in every shot. Name every file exactly as in the bible (for example `maya_sheet.png`, `L02_laundromat.png`).

## 1. Character sheet - photoreal (from a selfie or a consenting person's photo)

One 16:9 image of exactly three panels on a plain mid-grey studio backdrop. Use a real person's photo only if it's the user or someone who agreed to be in the show.

Write it like this:
- `16:9. ONE IMAGE: A PHOTOREAL CHARACTER REFERENCE SHEET OF EXACTLY THREE PANELS - [NAME], DRESSED FOR THE SHOW. NATURAL LIGHT ONLY - NO LAMPS OF ANY KIND.`
- `INPUT: @selfie - THE ONLY SOURCE OF THE PERSON: their exact face and identity, hair, skin tone, real moles and freckles, build and proportions. Copy them exactly. Take NOTHING else from the selfie: not its clothes, background, light or camera angle.`
- The three panels with thin white gutters, same height:
  - LEFT - front view of the body, from just below the chin to the floor under the shoes; arms loose.
  - CENTRE - back view, from the nape to the floor.
  - RIGHT - portrait, waist up, body three-quarters to the left, face to camera, whole head in frame with a little grey above.
  - "If a panel is framed wider, tighter or from another angle than this, it is wrong."
- **The outfit from top to bottom, garment by garment** (colour, fabric, how it's worn), then how each garment looks in each panel. This exact text goes in the bible and in every scene prompt.
- `THE SAME PERSON IN EVERY PANEL: identical build, hair, clothes.`
- Backdrop: one seamless neutral mid-grey, the same grey in all panels, running under the shoes.
- Light: available daylight only, the person never lit, face never brighter than the backdrop, matte skin.
- Realism: visible pores, peach fuzz, real lash and brow hairs, real fabric weave and stitching.
- NEGATIVE: no clothes, background or light from the selfie; no changed face or hair; no head in the body panels; no extra panels; [garment-specific bans]; no studio lighting of any kind; no text, logos; no airbrushed, plastic or waxy skin; no extra fingers.

Settings: a strong photoreal image model (for example Seedream, GPT Image, Nano Banana), 16:9, 2K. Generate a few and keep the most accurate one.

## 2. Character sheet - original / animated characters

For a cartoon, anime, 3D or invented character (no selfie):
- `16:9 CHARACTER MODEL SHEET in [style profile LOOK line], on a flat [light grey] background, no text.`
- Top row: full-body turnaround - front, three-quarter, side, back - same scale, standing on one shared ground line.
- Bottom row: head close-ups - neutral, happy, angry, surprised, sad - and one signature pose.
- The design in facts: head shape, eye shape and colour, hair shape, body proportions (how many heads tall), outfit garment by garment, colour palette (4-6 colours by name), one silhouette feature that makes them readable from far away.
- NEGATIVE: no style drift between views, no different outfit between views, no text or labels, no extra characters, no [photoreal/3D/2D - whichever is wrong for the profile].

## 3. Creatures and animals (single photos, not sheets)

One photo per creature, shot as if by a wildlife photographer. Keep every prompt in the set identical and change only the creature, so the cast matches:

`Photoreal wildlife telephoto photograph, 16:9: a real living [creature] [doing something calm] on an open grass meadow under a soft overcast sky, distant tree line out of focus, three-quarter side view facing left, whole animal in frame from nose to tail tip. Anatomically correct: [5-8 checkable body facts]. Skin: [texture, colour, uneven natural colouring, mud, scars]. Real animal, natural soft daylight, wildlife documentary realism - not a model, not an animatronic, not a sculpture, not a render.`

Write anatomy as facts the model can check (horn count, leg length, frill shape). For a parent with young, give both sizes against a known object. For an animated show, swap the first line for the style profile's LOOK line and keep the facts.

## 4. Locations (empty plates in one shared light)

Two rules make different places feel like one show:
1. **Leave the stage empty.** Nobody stands where the action will happen; say how big the empty space is ("a lawn big enough for an animal the size of a bus to stand in").
2. **One light for every location** - the bible's shared light, repeated word for word.

Template:
```
LOCATION PLATE, ONE IMAGE, [ratio], EMPTY OF PEOPLE, NO TEXT.
[The place in one paragraph, in the style profile's look.]
THE [STAGE] IS EMPTY AND OPEN [from where to where], big enough for [the action].
CAMERA: about [N] metres high, [lens], [what sits in which third], everything sharp.
LIGHT AND LOOK: [the shared light, word for word].
Nothing occupies the [stage] but [...]. No readable text, no logos.
```

Before handing over a plate, check it against the scenes that will use it: if the seesaw's left end must be up, the plate says so; if the creature's head reaches the 15th floor, the tower has at least 15 floors. If a place appears twice (inside and outside the same tower), describe the shared details identically in both.

Cheap, cinematic location models (for example Soul Cinema on Higgsfield) are fine for plates.

## 5. Props and vehicles (when they recur)

A single product-style photo or a small sheet (front, side, back) on the same grey: exact colours, materials, wear marks. Name it in the bible with which character owns it and which hand holds it.
