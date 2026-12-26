# I Hate Mosquitoes

A barefoot kid, a pair of bare hands and a room full of mosquitoes on a hot summer night. Hunt in first person. Move with WASD, look with the mouse, click to swing and press Esc to pause or resume.

## Start here

- [Agent instructions](AGENTS.md) cover implementation and verification.
- [Game design](docs/game-design.md) separates the current prototype, desktop browser target and optional ideas.
- [Art direction](docs/art-direction.md) defines the visual rules.
- [Architecture](docs/architecture.md) maps features to folders.
- [Decisions](docs/decisions.md) records why important choices were made.
- [Roadmap](docs/roadmap.md) lists the next playable milestones.

## Build and test

Use Godot 4.8 stable standard Windows x64 (6b1d9928d), typed GDScript and Compatibility rendering. Extract the official archive into build/godot. Double-click Play.cmd. Press P for one-mosquito practice or Enter for normal nights. You start with bare hands. Press Q to cycle owned weapons (all three in practice). In the morning notebook, click a card or press 1/2/3 to buy or equip, U for tolerance or Enter to continue. Purchases last for the session. H toggles impact shake and M toggles sound. To edit, import project.godot. The room is constructed at runtime.

PowerShell from the root (no separate compilation step):

```powershell
$g = (Get-ChildItem build/godot/*console.exe).FullName
& $g --headless --import
& $g --headless --script tests/night.gd
& $g --headless --script tests/combat.gd
& $g --headless --script tests/randomness.gd
& $g --headless --script tests/wings.gd
& $g --headless --script tests/ambience.gd
& $g --headless res://tests/swarm.tscn
& $g --audio-driver Dummy --script tests/capture.gd
.\Play.cmd
```

The capture requires a graphics display and writes build/room.png. See [controls and balance](docs/design/core-loop.md).

## Model review

Double-click ViewAssets.cmd. Select 1 mosquito, 2 swatter, 3 electric racket, 4 fan, 5 bed or 6 open hand. Drag to orbit, scroll to zoom, Space to pause, S for slow motion, L to rotate the light, R to reset framing and Esc to quit. For first-person testing use Play.cmd, P and Q.

Blender 5.0.1 sources are in source-assets/blender. The generator overwrites all six originals and their runtime GLBs, so preserve hand edits separately. To rebuild from the project root after setting $g as above:

```powershell
& "C:\Program Files\Blender Foundation\Blender 5.0\blender.exe" --background --factory-startup --python-exit-code 1 --python source-assets/generators/models.py
& $g --headless --import
& $g res://tools/viewer.tscn -- capture
```

Run the import on a fresh checkout before using either launcher. The last command writes six review images under build.

## Audio

Open Listen.cmd to preview the six Enhanced loops with F1–F6 and the original 11 effects without gameplay or spatial processing. Press Space to stop a loop. See [AUDIO-CREDITS.md](AUDIO-CREDITS.md) for original creators, links and license information. Keep the source WAVs and OGGs under source-assets/audio and the Godot import settings next to the runtime WAVs.

To rebuild, run python source-assets/generators/audio.py with FFmpeg on PATH, then run the Godot import and tests above. No audio editor or service is needed to play the game.

## Mosquito development tools

In a debug build, start practice with P or a night with Enter, then press F1. The overlay loads on demand. F1 again hides it and resumes normal speed. The rings identify insects by current list position. Colored lines point toward flight goals, and a blue trail shows recent movement. Resting and stunned insects have no flight goal.

| Key | Action |
|---|---|
| F2 | Toggle selected insect details |
| F3 | Select the next insect, including those outside the camera view |
| F4 | Toggle the selected insect's last 90 simulation ticks |
| F5 | Restart practice with seed 426. Repeat with identical input and timing to compare flight |
| F6 | Restart seeded practice with attraction toggled. Free flight keeps the mosquito roaming until disturbed |
| F7 | Toggle quarter-speed simulation |
| F8 | Freeze or resume simulation. Camera look and audio remain live |
| F9 | Advance one physics tick while frozen |
| J / K | Solo / mute the selected wings. Press the same key again to clear |
| L | Reset the closest flying distance for this selection |
| F10 | Cycle six presets for the selected mosquito with details visible |
| Up / Down | Select one of five traits, fear or fatigue |
| Left / Right | Adjust the selected value by five percentage points |

The WINGS panel shows camera distance, closest flying distance and side since selection, sample, pitch, capped level in dB and active wing players. Distance is measured from the listener center. The level is a player setting, not a measured output level. F3 moves the listening mode to the next insect. F1 or a round reset clears it. Solo and mute leave sleep checks unchanged.

Each F1 tag shows the personality name above the insect number and flight state. A tilde (~) marks the closest preset by all five traits. Fear and fatigue never change the name. Press F2 to hide the side details while keeping the tags.

The white vector shows 0.22 seconds of current velocity. The colored line points to the steering target, which moves during circles and zigzags. The inspector shows the remaining maneuver time during roaming. Hide the overlay to restore attraction. F5 retains the current flight setting. Both restart keys reset the global random sequence for this practice round, including hit rolls. The next ordinary round returns to a random start.

The last transition is observed at tick boundaries. In practice, press F5, F8 and F10 to set up a comparison, then F8 to resume. Try Coward and Stalker after a missed swing. Presets leave fear and fatigue intact. Changes affect the selected insect's next relevant decision, without restarting its current maneuver or timer. Free flight skips normal approach decisions and flight fatigue, so leave F6 off for hunting tests.

Run the overlay regression with the same Godot executable as above. The graphical run also writes build/flight.png.

```powershell
& $g --headless --script tests/flight_debug.gd
& $g --headless --script tests/flight.gd
& $g --headless --script tests/personality.gd
& $g --headless --script tests/hunting.gd
& $g --headless --script tests/coordination.gd
& $g --audio-driver Dummy --script tests/flight_debug.gd
```

To try hunting, press P, F1 and F5. Leave free flight off. Stay still and look around until the inspector shows a bait hover. Aim and clap before the pass. When the buzz stops at a wall, hold Shift to approach. Compare that with walking straight at the same perch. Watch for a wing twitch and the reaction countdown.

For a swarm, press Enter and F1. The inspector counts deliberate visitors and shows the wait before the next approach. The nearby count in the main HUD includes every flying insect in earshot. Press F2 to clear the detail panels.

### Room sound rebuild

The playable clips are checked in. To rebuild them, run `python source-assets/generators/ambience.py` with FFmpeg on PATH and the [credited Freesound downloads](AUDIO-CREDITS.md) in Downloads, or pass the input directory as the first argument. Keep the original Freesound ID prefixes. Reimport in Godot. Local private recordings are optional and stay under build/audio-review. Play.cmd runs the editor build. The export uses public assets only.
