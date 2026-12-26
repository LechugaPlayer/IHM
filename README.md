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

Open Listen.cmd to preview 11 effects without gameplay or spatial processing. Press Space to stop a loop. See [AUDIO-CREDITS.md](AUDIO-CREDITS.md) for original creators, links and license information. Keep the source WAVs and OGGs under source-assets/audio and the Godot import settings next to the 11 runtime WAVs.

To rebuild, run python source-assets/generators/audio.py with FFmpeg on PATH, then run the Godot import and tests above. No audio editor or service is needed to play the game.

## Mosquito development tools

In a debug build, start practice with P or a night with Enter, then press F1. The overlay loads on demand. F1 again hides it and resumes normal speed. The rings identify insects by current list position. Colored lines point toward flight goals, and a blue trail shows recent movement. Resting and stunned insects have no flight goal.

| Key | Action |
|---|---|
| F2 | Toggle selected insect details |
| F3 | Select the next insect, including those outside the camera view |
| F4 | Toggle the selected insect's last 90 simulation ticks |
| F5 | Restart practice with seed 426. Repeat with identical input and timing to compare flight |
| F7 | Toggle quarter-speed simulation |
| F8 | Freeze or resume simulation. Camera look and audio remain live |
| F9 | Advance one physics tick while frozen |

The last transition is observed at tick boundaries. Personality, fear and fatigue have no runtime values yet. F5 resets the global random sequence for this practice round, including hit rolls. The next round returns to a random start.

Run the overlay regression with the same Godot executable as above. The graphical run also writes build/flight.png.

```powershell
& $g --headless --script tests/flight_debug.gd
& $g --audio-driver Dummy --script tests/flight_debug.gd
```
