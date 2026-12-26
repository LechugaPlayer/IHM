# Decisions

## First-person camera

After testing the fixed view, we chose first person so players can lose sight of insects and locate them by ear. Keep the parents mechanic for now and evaluate it again after testing the new controls.

## Concrete implementations first

Working code reveals which patterns are stable. Keep the first solution direct, then consider extracting shared behavior or using OOP when the code demonstrates a useful boundary. This keeps future edits local and makes performance costs easier to inspect.

## Godot 4 and pose-driven animation

Use Godot 4 for its scene editor, animation tools and scriptable workflow. Raylib would leave us maintaining more animation infrastructure. Unity's rigging tools are appealing, but switching engines to accommodate a particular animation would disrupt the rest of the workflow. Adapt the choreography in Godot first.

Start with typed GDScript and Compatibility rendering. Test the shaders through the gameplay camera before committing to a renderer. The primitive prototype uses a directly rotated arm. Test one authored swing in AnimationPlayer when a rig exists. Introduce AnimationTree only when a real overlap, such as running while swinging, needs blending. Avoid adding a rigging plugin before testing the pose from the player's view.

## Dependencies

Godot 4.8 stable standard (6b1d9928d, MIT). No additional libraries or plugins selected. For each addition record the problem, existing alternatives, reason for selection, version, license, costs and verification.

## Offline audio editing

Use existing Python 3.14 and FFmpeg 8.1.2 for offline editing and Godot for playback. This keeps source preparation repeatable without a runtime plugin or subscription. FFmpeg is an external build tool and is not shipped. Its installed build license is recorded by ffmpeg -L. Preserve the original files and provenance in AUDIO-CREDITS.md.

## Summer campaign rationale

The [campaign constraints](game-design.md#summer-campaign-direction) keep failure funny. Lower earnings already slow purchases, so stacking confiscation, forced retries or lost upgrades would punish the same failure twice. A surprise check can also clear suspicion and drive mosquitoes away, giving a struggling player an opening. Separate support items from weapons so revealing a target never requires putting away the tool needed to hit it.

## Randomness and sound

Keep sample choice and pitch variation on the audio player's own random generator. Gameplay uses the seeded global sequence. Muting skips sounds and must leave the next hit roll and flight path unchanged. A practice replay reproduces gameplay even if the sound variations differ.

## Browser scope

Aim for a short, funny itch.io session that runs in a desktop browser. Keep the [release scope](game-design.md) small so players can start quickly and the team can test the whole loop. Windows launchers support local development. A successful native run does not verify web delivery. Keep speculative variants out of release planning until an explicit decision changes scope.

## Summer identity and recovery

A country stays unnamed so players can recognize their own summer through the room and the sound of cicadas. Five stable traits let an ordinary mosquito become a recognizable rival without a new species. Defer misleading audio, near-silent attacks and coordinated groups until ordinary swarms are readable.

The calendar guarantees completion even for an all-grounded run. Powerful permanent purchases and mastery reward continued attempts during a losing streak. Measure recovery across nights before balancing away an easy win. Kill odds remain tunable. Judge a mass kill by the sudden relief as well as the impact.

## Enhanced wing preparation

Use NumPy 1.26.4 (BSD-3-Clause) bundled with Blender 5.0 for offline Fourier transforms and FFmpeg for decoding and loudness. A fixed equalizer missed the moving overtones. This reproduces the selected edits without a runtime dependency. Preserve the reviewed mono PCM and share the six streams across all flyers. Only the audio random generator chooses a loop, start time and trim.
Godot 4.8 single-thread Web release, identical export preset, before and after adding PCM loops. The pack grew from 1,469,556 to 3,262,764 bytes (gzip from 1,357,579 to 2,875,657). Keep PCM for the listening baseline to avoid another lossy encode of MP3 previews.

## Wing distance

Use the camera as the audio listener, matching the positional player and its stereo direction. The amplitude curve 1/(1 + (distance/0.38 m)^2) puts the strongest change near the existing ear targets. The Enhanced loops already fluctuate, so only speed shifts the individual pitch. Sleep still uses its own 1.5 m rule.

## Swarm balance

Sum squared linear gains for independent wing loops. Above 0.004 (about -24 dB combined), scale distant voices toward that budget. Blend the contribution and correction smoothly over squared distance from 0.8 m to 1.5 m so a passing insect never switches groups abruptly. This estimate is not a peak limiter. Apply the fan reduction separately so it is never normalized away.

Godot 4.8 desktop with Dummy audio, fixed test layout and seed 426. With 49 background flyers at 1.51 m the gain power went from 0.03505 to 0.004, while one flyer at 38 cm retained its level. With five background flyers it stayed at 0.00331. Reproduce with tests/swarm.tscn.

## Bedroom audio

The 18 mono Vorbis cues occupy 575,565 bytes. The Godot 4.8 single-thread web pack grew from 3,263,564 to 3,904,500 bytes. Keep licensed private auditions outside assets. Use Godot stream playback on web to run the same master limiter (+4 dB input, -1 dB ceiling) as desktop. This can add browser latency, so check swing timing on the target host. Separate sound RNG keeps the event schedule independent of gameplay.
