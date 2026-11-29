# Time Shifter

Entry for [GitHub Game Off 2026](https://itch.io/jam/game-off-2026) by [Nidrakon](https://nidrakon.itch.io).

A humorous 2D puzzle platformer: a scatterbrained professor uses his Time Shifter, a device that slows down or speeds up time in a bubble around him, to escape his own trap-filled underground lab. His pizza is waiting upstairs.

- **Theme:** SHIFT
- **Engine:** Godot 4 (4.8)
- **Platforms:** Browser, Windows
- **Play:** on [itch.io](https://nidrakon.itch.io)

## How to play

| Action | Keys |
| --- | --- |
| Move | A / D |
| Jump | Space |
| Interact | E |
| Open the Time Shifter (pauses the game) | hold Shift |
| Slow down / speed up time in the bubble | Shift + mouse wheel (or Shift + W / S, arrow keys) |
| Bubble size and shape (after upgrades) | Shift + mouse on the knob and the oscilloscope |
| Pause menu | Esc |

The Time Shifter is upgraded step by step with scrap heaps in the levels: slow time, fast time, bubble shape and bubble size.

## Credits

- Game idea, level design and direction: Nidrakon
- Engine: [Godot](https://godotengine.org) (MIT license), default font of Godot
- Pixel art tools: Aseprite
- Color palette: [Resurrect 64](https://lospec.com/palette-list/resurrect-64) by Kerrie Lake; every color in the game comes from this palette
- Comic panels (intro and ending) and the Time Shifter panel housing: generated with Retro Diffusion, then reduced to the palette and edited in Aseprite
- Music and sound effects: synthesized in code (Python, Blender), no samples or third-party recordings

No other third-party assets are used.

## AI usage

AI tools were used for this entry:

- **Claude Code (Anthropic):** wrote most of the game code, the tools and the automated tests; generated the music and sound effects (as synthesis code), the decoration props of the level themes and several placeholder sprites (as drawing code). Game design, level design and all decisions: Nidrakon.
- **Retro Diffusion (AI image generator):** comic panels for the intro and the ending, and the Time Shifter panel housing. The originals and reference images are kept in `graphics/source/comic/`.

## Building

Open the project in Godot 4.8 and export with the presets "Web" and "Windows" (`build/web`, `build/windows`). Automated tests: `GODOT=<path to the Godot console executable> bash tools/run_tests.sh`.
