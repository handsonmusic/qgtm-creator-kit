# The Show Bible

The bible is the one document every prompt is checked against. Write it once per series, hand it to the user as one copyable block, and update it after every episode. When several creators share a show, the bible is how creator B's episode 7 matches creator A's episode 1.

Tell the user: "Paste this at the start of any new chat about the show." If a project/knowledge area, a doc connector or a notes app is available, offer to keep it there.

## Template

```
SHOW BIBLE - [TITLE]                                  v[number] - updated after E[nn]
Creator(s): [names or handles]      Format: [short / mini-series of N x Ns / series]      Aspect: [9:16 / 4:3 / 16:9]
Genre & style profile: [profile name from genre-styles] + any tweaks
Logline: [one sentence]
Tone: [3 words]           Rating: [all ages / teen / mature]       Music: [none in generation, added in edit / score allowed]
World rules: [what's normal here; what's impossible but treated as normal; what never happens]

THE LOOK (repeat word for word in every prompt):
  Film/animation look: [e.g. 35mm anamorphic, fine grain, soft halation | 2D hand-drawn, thick ink lines, flat cel shading]
  Shared light: [e.g. sunny autumn afternoon, warm low sun through a light haze]
  Palette: [4-6 colours]

CAST (one entry per recurring character)
  [NAME] - role: [lead/support]; ref: [character sheet file name]; slot habit: [usually @Image1]
    Look: [face, hair, build in one line]
    Outfit (default): [garment by garment, top to bottom]
    Outfit changes: [E04 onward: ...]
    Props: [object - which hand]
    Voice: [timbre, pitch, accent, pace]; never [what it must never be]; audio ref: [file or "none"]
    Acting range: [restrained / expressive]; tics: [one or two]
    Wants: [the long-term want]     Canon: [scars, facts, relationships]

CREATURES / NON-HUMAN CAST
  [NAME] - species/design; ref: [file]; size vs. a known thing: [e.g. a sitting golden retriever]; behaves like: [an everyday animal]; sound: [...]

LOCATIONS
  [CODE] [Name] - plate file: [...]; layout: [what is left/right, where the empty stage is, its size]; fixed details: [floor number, colours, signs]
  (Any place seen from inside and outside: the shared details are written identically in both.)

RUNNING GAGS / MOTIFS: [...]
SEASON ARC: [where it starts -> where it ends]
EPISODE LOG:
  E01 [title] - [one-line summary] - hook: [...]
  E02 ...
NEVER: [real people's names, brand names, existing film/show characters or look-alikes, anything this show won't do]
```

## Episode structure

- **Short / reel (15-60 s):** one beat list of 3-6 beats, usually 1-2 HappyWan generations.
- **Mini-series episode (1-3 min):** cold open (one beat, a hook in the first 3 seconds) -> 3-6 scenes -> button or cliffhanger. 3-8 generations.
- **Series episode (3-10 min):** cold open, Act 1 (want + obstacle), Act 2 (it gets worse), Act 3 (choice), tag. Plan generations per scene.
- **Vertical drama (9:16, 1-2 min per episode):** a hook in the first 2 seconds, one twist per episode, end mid-moment.

Every episode ends on a hook written into the beat list.

## Beat list format

```
E03 "The Tab" - 90 s - 9:16
1. [L02 Laundromat] Maya asks Dex for more time. Want: keep the place open. Obstacle: Dex is done. (gen E03.S1)
2. [L02] Dex refuses; Maya's quiet line. (gen E03.S1)
3. [L05 Street, rain] Maya finds the envelope taped to her door. HOOK: it's addressed to her late mother. (gen E03.S2)
```

## Continuity checks (run before every episode prompt)

- Names, outfits, props and voices match the bible word for word.
- Outfit changes respect the episode ranges in the bible.
- Locations: the same plate file, the same layout words, the same light line.
- Time of day and weather match the previous scene unless a beat changes them on screen.
- Sizes of creatures are the same comparison as before.
- Anything new that happened on screen and will matter later goes into Canon.

## Handing a show to another creator

Give them: the bible, the character sheet and location plate files (named exactly as in the bible), the episode log, and the "previously on" recap. Their first message to the assistant is the bible plus their beat list.
