# Roadmap

## Browser release

Use the [approved scope](game-design.md) as the finish line. The numbered sections below record prototype work and review notes. Open items there are not all release blockers.

- [ ] Load a fresh web export on the intended itch.io page. Record browser, download size and time to first input. Check audio after a user gesture.
- [ ] Play with mouse capture, release and recapture it after pause or focus loss, and check controls and HUD when resized.
- [ ] Complete a normal night, reach the notebook and start another night without reloading. Check practice and a failed night too.
- [ ] Have a new player find a mosquito, explain a hit or miss and get back to bed without coaching. Ask whether they want another round. Fix the biggest obstacle before adding content.

## Future campaign checks

- [ ] Test [playing from bed](game-design.md#playing-from-bed), especially forced reopening during eyelid closure, restricted attacks and the simple mannequin check.

Outside the browser release checklist. See [campaign direction](game-design.md#summer-campaign-direction) for scope.

- [ ] Walk through an all-grounded summer and a quiet one. Check recovery, save and resume, earnings and notebook totals.
- [ ] Test a low-trust visit near an ordinary inspection. Check warning time, the ceiling retreat and suspicion after a successful deception.
- [ ] Track one returning window visitor through capture and release. Check identity, rewards and weapon credit.

## Prototype history

## 1. Runnable room

- [x] Choose Godot 4 and typed GDScript and record the animation approach.
- [x] Pin the tested Godot release and create the project.
- [x] Provide repeatable build, launch and verification instructions in README.md.
- [x] Display a placeholder bedroom and child from the original fixed camera.

Pass when a clean build launches the room and the child is visible across the intended play area.

## 2. One mosquito

- [x] Implement movement, independent aim and a swing against one target.
- [ ] Compare a hit and a miss from the gameplay camera using one swing. Check that contact reads at normal speed before adding more aim poses.
- [x] Verify the hit and miss cases in [the current rules](design/core-loop.md).
- [ ] Capture a baseline for frame time and allocations with a repeatable workload.

Pass when the player can predict reach and land a hit by moving closer.

## 3. Visual and movement pass

- [x] Switch to first person and verify gameplay and bed framing.
- [ ] Playtest directional sound, crosshair forgiveness and the parent warning.

- [x] Add flight, individual buzzing, swept swats, hit feedback and practice mode.
- [ ] Playtest wing volume, shake and recovery timing. Revisit room lighting.
- [ ] Run the review checklist in art-direction.md and compare performance with the baseline.

Pass when the insect stays readable over light and dark surfaces and the reason for a miss is clear.

## 4. Art proof of concept

- [x] Model and inspect the mosquito, held swatter and electric racket, wall fan and bed in Godot.
- [x] Verify wing and fan pivots and first-person placement.
- [ ] Refine the rigid grip and compare a sampled wing loop against the procedural buzz in headphones.

## 5. Weapon progression

- [x] Bare hands, swatter, electric racket and morning notebook purchases.
- [ ] Playtest the first three successful nights and compare weapon purchases with tolerance upgrades.

## 6. Bedtime

- [x] Replace exhaustion with a final parent check. Test pretending, grounding and sleep at the deadline.
- [ ] Playtest whether grounding needs a separate consequence. Audition close mosquito flight and approaching slippers.
- [x] Import and credit free wing, weapon, hallway and switch effects. Add Listen.cmd for review.

## Branch batch 1

No work branches opened yet. The [prototype review](code-review.md) records five reproduced bugs. Cover the parent countdown and interrupted sleep together, then test the racket sweep, held targeting and stunned insects.
