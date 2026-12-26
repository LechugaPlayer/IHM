# I Hate Mosquitoes - sound credits

## Suggested itch.io credits

Sound effects by Kenney (Impact Sounds, Digital Audio, Interface Sounds and RPG Audio), artisticdude (RPG Sound Pack), IanFSA (Mosquito 2 Edit and Mosquito 1 Edit) and allistersandwich (mosquito.wav). Edited and mixed for I Hate Mosquitoes. Source audio listed under [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/).

Bedroom ambience and movement by floft, Speziax, franciscopcoutinho, milcahrawr, o_ciz, GiocoSound, Froey_, FOSSarts and Crinkem (CC0).

**Required in release credits:** [Dog Tripple Bark](https://freesound.org/people/crazymonke9/sounds/418108/) by crazymonke9, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Split into three barks, filtered, faded, level adjusted and converted to mono Vorbis. Playback varies pitch, level and timing.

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

## Enhanced flight loops, 2026-12-26

IanFSA released both recordings under [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/). The downloaded previews are preserved in source-assets/audio. The earlier wings.wav remains available for comparison in Listen.cmd.

| Runtime loops | Creator and original | Downloaded source |
|---|---|---|
| A1–A3 Enhanced | IanFSA, [Mosquito 2 Edit.wav](https://freesound.org/people/IanFSA/sounds/662969/) | [662969_4287394-lq.mp3](https://cdn.freesound.org/previews/662/662969_4287394-lq.mp3) |
| B1–B3 Enhanced | IanFSA, [Mosquito 1 Edit.wav](https://freesound.org/people/IanFSA/sounds/662970/) | [662970_4287394-lq.mp3](https://cdn.freesound.org/previews/662/662970_4287394-lq.mp3) |

Run source-assets/generators/wings.py with the Python bundled with Blender 5.0 and FFmpeg on PATH. It isolates moving harmonics, synthesizes overtones, crossfades 380 ms and matches each loop to -25 LUFS. Reimport in Godot after rebuilding.

## Bedroom ambience candidates (2026-12-26)

[Open the listening page](docs/ambience.html) locally in a browser. Each Freesound page below listed [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) on review. The runtime list below identifies the selections used in the game. The source links also lead to the original downloads. Freesound requires sign-in for originals.

| Intended cue | Original recording | Creator | Duration | License |
|---|---|---|---:|---|
| Outside / Forest cicadas | [Cicadas](https://freesound.org/people/floft/sounds/527812/) | floft | 1:08 | CC0 |
| Outside / Park cicadas | [Cicadas](https://freesound.org/people/dingoinlimbo/sounds/697878/) | dingoinlimbo | 0:19 | CC0 |
| Outside / Summer crickets | [Crickets - Warm Summer Night - Ambient.wav](https://freesound.org/people/Speziax/sounds/645329/) | Speziax | 1:55 | CC0 |
| Outside / Crickets and distant dogs | [Crickets, very distant barks summer night.wav](https://freesound.org/people/Daphne_in_Wonderland/sounds/383479/) | Daphne_in_Wonderland | 1:13 | CC0 |
| Bedroom / Closed-window room | [Interior bedroom apartment night room tone roomtone.wav](https://freesound.org/people/franciscopcoutinho/sounds/466123/) | franciscopcoutinho | 3:00 | CC0 |
| Bedroom / Distant highway | [room tone small trailer bedroom night quiet with distant highway traffic.flac](https://freesound.org/people/kyles/sounds/451181/) | kyles | 3:25 | CC0 |
| Bedroom / Rotating fan | [Rotating fan loop](https://freesound.org/people/HenKonen/sounds/797668/) | HenKonen | 0:49 | CC0 |
| Hall / Muffled news | [Muffled News Program](https://freesound.org/people/milcahrawr/sounds/735844/) | milcahrawr | 1:43 | CC0 |
| Hall / Sports on TV | [Muffled Sports Program](https://freesound.org/people/milcahrawr/sounds/875353/) | milcahrawr | 8:36 | CC0 |
| Hall / TV static | [TV Static.mp3](https://freesound.org/people/Gaiamuse/sounds/50500/) | Gaiamuse | 0:15 | CC0 |
| Hall / Conversation A | [Hallway_1(people chatting in another room, voices).wav](https://freesound.org/people/o_ciz/sounds/475647/) | o_ciz | 2:32 | CC0 |
| Hall / Conversation B | [Hallway_2(people chatting in another room, voices).wav](https://freesound.org/people/o_ciz/sounds/475650/) | o_ciz | 4:21 | CC0 |
| Hall / Voice behind a wall | [Muffled talking (female)](https://freesound.org/people/UnrealQW/sounds/724979/) | UnrealQW | 0:28 | CC0 |
| Street / Passing car | [Passing car by night.wav](https://freesound.org/people/trafficarte/sounds/457055/) | trafficarte | 0:37 | CC0 |
| Street / Motorcycle | [Motorcycle pass by, distant, nighttime, village, Petruchio Sound Library](https://freesound.org/people/petruchio_ru/sounds/844927/) | petruchio_ru | 1:49 | CC0 |
| Street / Distant bark A | [Dog Barking Distance - 1.wav](https://freesound.org/people/SpaceJoe/sounds/485962/) | SpaceJoe | 0:02 | CC0 |
| Street / Distant bark B | [Dog barking in the distance](https://freesound.org/people/SpinOpel/sounds/843416/) | SpinOpel | 0:01 | CC0 |

Before importing a selection, audition the complete excerpt for music, identifiable speech and stray cues. The TV uploader describes the underlying material as public domain. Confirm the selected excerpt before shipping. Record the local filename, edits and final use here on import. Only shipped assets belong in the suggested release credits.

## Local ambience sources and distribution restrictions

- **Do not commit the Soundque MP3.** [Car Passing Sound | Soundque Field Recording](https://pixabay.com/sound-effects/city-car-passing-sound-soundque-field-recording-442774/) by Soundque, ID 442774, is covered by the [Pixabay Content License, section 5](https://pixabay.com/service/terms/). It is not CC0. Commercial use in a creative game mix is allowed. Do not redistribute the standalone recording, including in the public repository, a sample pack or a downloadable sound preview. Trimming or filtering alone does not remove this restriction. Keep the original private and review the packaging before release.
- [Dog Tripple Bark](https://freesound.org/people/crazymonke9/sounds/418108/) by crazymonke9, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Included under the required release credit above.
- [Car engine outside start](https://freesound.org/people/GiocoSound/sounds/401558/) by GiocoSound, CC0. This is separate from Soundque's passing car.
- Rural-Night-Crickets.wav is a private listening excerpt of the supplied eight-hour Night Ambience in Rural Countryside video, 05:00 to 07:00, with 50 ms edge fades. Source URL, creator and redistribution rights remain unverified. Keep it out of Git and release builds pending clearance.

## Room sound assets

The names here refer to assets/audio/room/*.ogg. Source IDs refer to the full links and licenses above unless linked here. Keep the large downloaded originals locally. The generator trims, filters, levels and encodes mono Vorbis at 24 kHz. Continuous loops use a one-second equal-power crossfade.

| Cue | Source |
|---|---|
| room | 466123, franciscopcoutinho |
| cicadas / crickets | 527812, floft / 645329, Speziax |
| news / voices0-2 | 735844, milcahrawr / 475647, o_ciz |
| bark0-2 / engine | 418108, crazymonke9 (CC BY 4.0) / 401558, GiocoSound |
| foot0-3 | FOSSarts, [barefoot on wood](https://freesound.org/people/FOSSarts/sounds/740294/), CC0 |
| sheets | Froey_, [rustling bed sheets](https://freesound.org/people/Froey_/sounds/644490/), CC0 |
| click | Crinkem, [Light Switch 1](https://freesound.org/people/Crinkem/sounds/496330/), CC0, used for the fan switch |
| fan | Original filtered noise and motor hum generated by source-assets/generators/ambience.py |

Private editor auditions use build/audio-review/passing.ogg and rural.ogg when available. These filtered local excerpts are excluded from Git and exports. The exported game uses the engine and Speziax crickets.
