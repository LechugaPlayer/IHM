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

## Second pass at 60 physics ticks per second

Rechecked all three findings above on d231fb4. The 52 existing checks still pass. The following two issues were reproduced in Godot 4.8 headless. HUD behavior was checked in code and audio was checked through the selected cue index.

### High — The countdown can promise more time than the player has

With nine seconds remaining, trigger a noise check by reaching 100 noise. Stay out of bed. Four seconds later the HUD switches from roughly one second left to five seconds left. The earlier check still runs. It catches the player with about four seconds on the displayed clock and the eight-second penalty ends the night immediately.

In bedroom.gd lines 199–210 and 454 and hud.gd line 78, the game resolves the earlier check while the display and footsteps follow the final one. At both six and nine seconds remaining, the highest cue index reached was 7. The door is cue 9. Controls starting at five and eleven seconds reached cue 9.

Drive the countdown and hallway cues from the earliest active check. Keep the eight-second penalty. Test both staying awake and getting into bed just before that earlier check.

### Medium — An ineligible mosquito blocks a held zap

In bedroom.gd lines 397–408 and 470, pick ranks by aim first. The charged racket then rejects its sole candidate without considering another insect.

With a live held racket, zero swing and guaranteed kill chance, place a flying mosquito at camera-local (0, 0, -3) and another at (0.08, 0, -1). Advance one tick. The far mosquito wins selection and the closer one survives. Move the far insect aside and the next tick kills the closer one. A stunned insect at (0, 0, -1) also blocks a flyer at (0.12, 0, -1).

Prefer an in-range flying candidate for sustained contact. Keep ordinary swings able to finish stunned insects. Use the same candidate for the held racket prompt.

### Passing controls

Starting sleep after 4,799 or 4,800 quiet simulation ticks of a 90-second night earned a star. Starting at 4,801 did not. With five stars, the keyboard sequence 3, 2, 2, 3, U, U, U, Enter reached night two with seven insects, both weapons, two tolerance upgrades and zero stars.

## Follow-up

Start with the charged racket and its regression case. Keep the fixes focused. Consider separating the attack phases only after those cases are covered. The test run measures correctness, not rendering performance.
