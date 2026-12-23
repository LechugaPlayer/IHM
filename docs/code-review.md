# First prototype review · 2026-12-23

Godot 4.8 standard, Windows, headless. All 52 current checks passed. The three cases below were reproduced separately against the baseline. No gameplay changes included.

## High · Charged racket hits on release

In src/game/environment/bedroom.gd, _physics_process switches to the charging path before the last sweep segment clears impact. Hold a missed electric attack for 40 physics ticks at 60 Hz. Swing reaches zero but impact stays true with previous_sweep at -0.24625. Release with a mosquito at camera-local (-0.45, 0, -1.4). With the test kill chance set to 1 the mosquito dies on the next tick, outside the active attack.

Finish the sweep once before entering sustained contact. Check release after a miss and an early release at several physics steps. No release should create a new contact.

## High · Parent warning counts disturbed sleep

In bedroom.gd, tick_night increments slept during a parent warning even when buzzing exceeds tolerance. Reproduced with six quiet seconds, 4.1 disturbed seconds during a check and another 0.1 quiet seconds. The game awards a star immediately.

Keep the pretending pose through the inspection, but reset the uninterrupted sleep counter when over tolerance. Test both the star and the separate parent outcome.

## Medium · A miss wakes stunned insects

In bedroom.gd, sweep_contact calls flee on every nearby insect after a miss. A stunned insect at camera-local (0.7, 0, -1) changes from STUN to FLEE when a clap misses. Exclude stunned insects from the near-miss reaction. Keep tests for fleeing airborne insects and direct finishing hits.

## Follow-up

Start with the charged racket and its regression case. Keep the fixes focused. Consider separating the attack phases only after those cases are covered. The test run measures correctness, not rendering performance.
