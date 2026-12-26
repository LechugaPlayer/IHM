# Roadmap

## Next playable checks

1. **One mosquito.** Compare stalking and rushing. Test [contact recognition](design/game-feel.md) before tuning kill chances. Record whether players can explain misses.
2. **Ordinary night.** Compare immediate sleep, fan and retreat, and active hunting. Log success, interruptions, first purchases and desire to replay. Revisit strategy after the economy exists.
3. **Swarm.** Run the [audio checks](design/audio.md) with current cues first. Repeat with cicadas and later with group kills. Record fatigue separately from satisfaction.
4. **Browser.** Verify the complete loop below. Future experiments do not block this release.

## Browser release

Use the [approved scope](game-design.md) as the finish line. The numbered sections below record prototype work and review notes. Open items there are not all release blockers.

- [ ] Load a fresh web export on the intended itch.io page. Record browser, download size and time to first input. Check audio after a user gesture.
- [ ] Play with mouse capture, release and recapture it after pause or focus loss, and check controls and HUD when resized.
- [ ] Complete a normal night, reach the notebook and start another night without reloading. Check practice and a failed night too.
- [ ] Have a new player find a mosquito, explain a hit or miss and get back to bed without coaching. Ask whether they want another round. Fix the biggest obstacle before adding content.

## Future prototypes in order

- [ ] Test [eyes closing](design/sleep.md), interruption, restricted attacks, blanket and mannequin in separate passes.
- [ ] Test [suspicion](design/parents.md) across TV shutdown, light exposure, overlapping checks and ceiling retreat. Compare honest sleep and deception.
- [ ] Introduce the slipper, Drunk and visible swatter buildup separately. Check retrieval, readable behavior and false targets. Keep [deferred variants](concepts/absurd-bedroom.md#deferred-variants) out.
- [ ] Follow a [rival](design/summer.md#most-wanted) out the window and back. Verify the notebook, identity, kill credit and a single payout.
- [ ] Compare a quiet run, 30 straight groundings and a losing streak followed by mastery. Check saves, report totals, earnings, trust, time to recovery and whether upgraded group kills feel satisfying.

## Prototype history

Historical acceptance notes below include superseded camera and audio work. Use the checklist above for release.

### 1. Runnable room

- [x] Choose Godot 4 and typed GDScript and record the animation approach.
- [x] Pin the tested Godot release and create the project.
- [x] Provide repeatable build, launch and verification instructions in README.md.
- [x] Display a placeholder bedroom and child from the original fixed camera.

Pass when a clean build launches the room and the child is visible across the intended play area.

### 2. One mosquito

- [x] Implement movement, independent aim and a swing against one target.
- [ ] Compare a hit and a miss from the gameplay camera using one swing. Check that contact reads at normal speed before adding more aim poses.
- [x] Verify the hit and miss cases in [the current rules](design/core-loop.md).
- [ ] Capture a baseline for frame time and allocations with a repeatable workload.

Pass when the player can predict reach and land a hit by moving closer.

### 3. Visual and movement pass

- [x] Switch to first person and verify gameplay and bed framing.
- [ ] Playtest directional sound, crosshair forgiveness and the parent warning.

- [x] Add flight, individual buzzing, swept swats, hit feedback and practice mode.
- [ ] Playtest wing volume, shake and recovery timing. Revisit room lighting.
- [ ] Run the review checklist in art-direction.md and compare performance with the baseline.

Pass when the insect stays readable over light and dark surfaces and the reason for a miss is clear.

### 4. Art proof of concept

- [x] Model and inspect the mosquito, held swatter and electric racket, wall fan and bed in Godot.
- [x] Verify wing and fan pivots and first-person placement.
- [ ] Refine the rigid grip and compare a sampled wing loop against the procedural buzz in headphones.

### 5. Weapon progression

- [x] Bare hands, swatter, electric racket and morning notebook purchases.
- [ ] Playtest the first three successful nights and compare weapon purchases with tolerance upgrades.

### 6. Bedtime

- [x] Replace exhaustion with a final parent check. Test pretending, grounding and sleep at the deadline.
- [ ] Playtest whether grounding needs a separate consequence. Audition close mosquito flight and approaching slippers.
- [x] Import and credit free wing, weapon, hallway and switch effects. Add Listen.cmd for review.

## Branch batch 1

1. `fix/parent-checks` covers overlapping countdowns and interrupted sleep from the [prototype review](code-review.md). Regression checks added.
2. `docs/summer-design` revises design ownership, summer sound, campaign recovery and playtest order.

Both changes are integrated on main.

## Branch batch 2

1. `ai/debug-tools` adds the optional [flight inspector](../README.md#mosquito-development-tools), practice seed and simulation controls. Tracking and seeded playback verified.
2. `ai/flight` builds on the inspector with eight roaming maneuvers, fixed pass targets, wall landings, bed clearance and F6 free flight. Automated checks cover two minutes of seeded motion and both perches. Playtest whether hovering gives enough time to line up a clap and whether the passes feel readable.
3. `ai/personality` adds five traits, fear, fatigue and inspector presets directly to the existing flight states. Compare retry timing after a scare and whether repeated escapes create a usable opportunity for a clap.
4. `ai/hunting` adds stillness bait, a short hover, stalking, delayed scares and a silent takeoff warning. A missed swing no longer cancels stun. Compare the seeded hover and a quiet wall approach in practice before tuning swarm coordination.
5. `ai/coordination` limits deliberate visitors, staggers ear approaches and leaves recovery gaps. The inspector shows visitors separately from nearby flyers.

Batch 2 is complete with all five branches in sequence. Next playtest immediate sleep with and without the fan, then compare hunting one visitor with chasing the whole swarm. The fan remains strong in seeded tests.

## Branch batch 3

1. `fix/combat` completes the electric sweep before sustained contact and filters held targets. Regression cases cover release timing, overlapping targets and physical contact.
2. `fix/randomness` separates audio variation from gameplay. Seeded checks compare hit outcomes, subsequent rolls and flight paths with sound enabled and muted.

Batch 3 is integrated into main.

## Branch batch 4 - Wing audio

Listener distance comes first. A close pass should be easy to locate and stop being intrusive as it leaves. Keep distant flight quiet and simple.

1. **Implemented** `audio/debug-testing` adds the [wing inspector](../README.md#mosquito-development-tools). Establish a baseline with wings.wav. Use F5 and reset the closest reading before a pass. Compare left and right on headphones, then repeat with several flyers, solo and mute. Check that sleep still counts the same visitors.
2. **Implemented** `audio/wing-samples` includes six [CC0 loops](../AUDIO-CREDITS.md), source previews and an offline rebuild. Compare F1–F6 in Listen.cmd and check repeated passes in practice.
3. **Implemented** `audio/flight-response` centers falloff on close passes and limits pitch variation from speed. Check the approach, closest point and departure on headphones.
4. **Implemented** `audio/swarm-mixing` keeps the first 80 cm at full priority and reduces crowded background voices. Desktop checks passed at 1, 6, 9, 20 and 50. Confirm left/right tracking, fatigue, seams and warning audibility by ear before merging.

5. **Implemented** `audio/room-ambience` adds the [room mix](design/audio.md), warning priority, randomized events, movement sounds and master limiter. Check the 6 dB close-pass boost, browser latency and fatigue on headphones and speakers. Include the dog attribution in release credits.

Batch 4 has reached five branches. Review the stacked tip on `audio/room-ambience` and integrate this batch before starting another branch.
