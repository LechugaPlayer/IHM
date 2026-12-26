# I Hate Mosquitoes — sound credits

## Suggested itch.io credits

Sound effects by Kenney (Impact Sounds, Digital Audio, Interface Sounds and RPG Audio), artisticdude (RPG Sound Pack) and allistersandwich (mosquito.wav). Edited and mixed for I Hate Mosquitoes. Source audio listed under [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/).

## Provenance, 2026-12-23

All 12 source clips were obtained at zero cost. CC0 does not require an attribution line. Keep the voluntary credits above and this ledger with the project. Original files live in source-assets/audio. The final column lists filenames in assets/audio without the .wav extension.

| Local original | Creator | Original work or pack | Download source | Used in |
|---|---|---|---|---|
| mosquito.wav | allistersandwich | [mosquito.wav, Freesound 525122](https://freesound.org/people/allistersandwich/sounds/525122/) | [WilhelmSFX copy](https://github.com/Wh1teDuke/WilhelmSFX/blob/HEAD/Samples/525122__allistersandwich__mosquito.wav) | wings |
| step1.ogg | Kenney | [footstep_concrete_000.ogg](https://kenney.nl/assets/impact-sounds) | [Copy](https://raw.githubusercontent.com/Mcamento8/open-game-sfx-index/main/audio/impact-sounds/footstep_concrete_000.ogg) | step1 |
| step2.ogg | Kenney | [footstep_concrete_001.ogg](https://kenney.nl/assets/impact-sounds) | [Copy](https://raw.githubusercontent.com/Mcamento8/open-game-sfx-index/main/audio/impact-sounds/footstep_concrete_001.ogg) | step2 |
| step3.ogg | Kenney | [footstep_concrete_002.ogg](https://kenney.nl/assets/impact-sounds) | [Copy](https://raw.githubusercontent.com/Mcamento8/open-game-sfx-index/main/audio/impact-sounds/footstep_concrete_002.ogg) | step3 |
| smack.ogg | Kenney | [impactPunch_medium_000.ogg](https://kenney.nl/assets/impact-sounds) | [Copy](https://raw.githubusercontent.com/Mcamento8/open-game-sfx-index/main/audio/impact-sounds/impactPunch_medium_000.ogg) | clap |
| tap.ogg | Kenney | [impactGeneric_light_000.ogg](https://kenney.nl/assets/impact-sounds) | [Copy](https://raw.githubusercontent.com/Mcamento8/open-game-sfx-index/main/audio/impact-sounds/impactGeneric_light_000.ogg) | clap, slap, zap |
| thud.ogg | Kenney | [impactSoft_medium_000.ogg](https://kenney.nl/assets/impact-sounds) | [Copy](https://raw.githubusercontent.com/Mcamento8/open-game-sfx-index/main/audio/impact-sounds/impactSoft_medium_000.ogg) | slap |
| door.ogg | Kenney | [doorOpen_1.ogg](https://kenney.nl/assets/rpg-audio) | [Copy](https://raw.githubusercontent.com/Mcamento8/open-game-sfx-index/main/audio/rpg-audio/doorOpen_1.ogg) | door |
| switch1.ogg | Kenney | [switch_001.ogg](https://kenney.nl/assets/interface-sounds) | [Copy](https://raw.githubusercontent.com/Mcamento8/open-game-sfx-index/main/audio/interface-sounds/switch_001.ogg) | switch |
| swing.wav | artisticdude | [swing.wav](https://opengameart.org/content/rpg-sound-pack) | [Copy](https://raw.githubusercontent.com/Mcamento8/open-game-sfx-index/main/audio/oga-rpg-pack/RPG%20Sound%20Pack/battle/swing.wav) | swing |
| swing2.wav | artisticdude | [swing2.wav](https://opengameart.org/content/rpg-sound-pack) | [Copy](https://raw.githubusercontent.com/Mcamento8/open-game-sfx-index/main/audio/oga-rpg-pack/RPG%20Sound%20Pack/battle/swing2.wav) | swing_fast |
| zap.ogg | Kenney | [zap1.ogg](https://kenney.nl/assets/digital-audio) | [Copy](https://raw.githubusercontent.com/Mcamento8/open-game-sfx-index/main/audio/digital-audio/zap1.ogg) | zap |

The Freesound page identifies the mosquito as a Pure Data simulation and lists CC0. The mirror filename matches the Freesound ID and creator. The other eleven files match SHA-256 values in [Open Game SFX Index](https://github.com/Mcamento8/open-game-sfx-index/blob/main/index.json). Its [license notes](https://github.com/Mcamento8/open-game-sfx-index/blob/main/ATTRIBUTION.md) and per-file entries list CC0. The upstream Kenney and OpenGameArt pages could not be independently fetched during this pass. The checksums establish file identity with the mirror, not authorship. No license is inferred for unrelated files in either repository.

## Edits

Rebuild with Python and FFmpeg using source-assets/generators/audio.py. Output is peak-normalized 44.1 kHz mono PCM. The wing loop uses gain smoothing and a crossfade. The hallway sounds use filtered footsteps and a door opening. The fan switch and air swishes are trimmed. The hand clap, swatter and electric impact use different layers of impact, punch and zap sounds. Godot adds positioning, level changes and pitch variation.

Add a row for each future external sound, with creator, original URL, license, download source and edits. Keep paid, trial and unclear-license material out of the release.

## Enhanced wing candidates (local review only, 2026-12-26)

These six loops are separate from the CC0 assets above. The game still plays allistersandwich's wings.wav. The uploader name and license of each preview remain unverified. Check each original page and record its creator, license and required attribution before distributing any derivative.

| Review loops | Freesound source | User-downloaded mono MP3 preview | License |
|---|---|---|---|
| A1, A2, A3 Enhanced | [662969](https://freesound.org/s/662969/) | [662969_4287394-lq.mp3](https://cdn.freesound.org/previews/662/662969_4287394-lq.mp3) | Unverified |
| B1, B2, B3 Enhanced | [662970](https://freesound.org/s/662970/) | [662970_4287394-lq.mp3](https://cdn.freesound.org/previews/662/662970_4287394-lq.mp3) | Unverified |

Each Enhanced edit isolates moving harmonics, synthesizes additional overtones from the fundamental, crossfades 380 ms at the loop boundary and matches loudness to -25 LUFS. The edits were reviewed locally as 44.1 kHz mono WAVs. No preview audio or derivatives are bundled in this branch.
