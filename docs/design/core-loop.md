# Current bedroom rules

**Implemented** — Current prototype rules. Values can be tuned. See the [release scope](../game-design.md).

## Controls

Enter starts the clock. WASD follows camera yaw. Mouse look turns the child. Esc pauses and releases the pointer or resumes. Hold Shift to crawl quietly, Space to jump or C beside the bed to climb. Aim with the mouse and click to swing when the crosshair turns green. Q cycles owned weapons. Practice allows all weapons without unlocking them. F switches the wall fan. E near the bed attempts sleep and E again cancels. M toggles sound. H toggles the short camera kick. At the menu P starts one-mosquito practice without a clock, sleep, parents or rewards. Another mosquito appears 1.4 seconds after a kill. P returns to night one.

## Night and sleep

- Six mosquitoes, 90 seconds. Only flying mosquitoes within 1.5 meters of the head count. Resting, stunned and distant mosquitoes do not disturb sleep. After a 1.5-second grace period, exceeding tolerance wakes the child once any parent check has ended. Base tolerance is one nearby mosquito, plus one with the fan. Muting audio has no gameplay effect. Ten uninterrupted seconds earn a star. The last five seconds warn of a final parent check. Being out of bed at zero means grounding and no star. Pretending to sleep avoids grounding but earns no star. Grounding lasts for the result screen only.

## Combat

The electric racket finishes its physical sweep even on a quick tap. A swing can finish a stunned or resting insect. Once the swing ends, the held zap and its crosshair consider only flying insects in reach. Releasing the button ends the current without replaying a missed sweep.

- Start with a silent two-handed clap (1.18 m reach, 40% kill chance). The swatter and electric racket reach 2.15 m. The swatter has a 65% kill chance on contact and adds 13 noise. The electric racket has 95% and adds 41. Hold after swinging to zap flying targets in the crosshair for 18 noise per second plus 25 per zap. The crosshair helps aim. After an 80 ms windup the racket checks a right-to-left arc for 80 ms using current aim and reach. One contact per swing. A miss can scare nearby insects. Survivors fall silent for 1.6 to 2.7 seconds before escaping.
- Each mosquito keeps one of six directional Enhanced loops with its own starting offset, pitch and level. Audio randomness is independent of flight. It wanders, approaches an ear, passes by and seeks a wall to rest. Resting insects go silent. The fan reduces wing volume by 6 dB. Distance to the camera halves wing amplitude at 38 cm relative to the center. A 2 dB boost through 40 cm fades smoothly to zero at 80 cm. Speed adds up to 6% pitch. Landing, stun and mute silence wings immediately. The swarm mix protects flyers within 0.8 m. Crowded voices receive progressively more attenuation out to 1.5 m. Audio never changes who can wake the player.
- Roaming mixes drift, hover, dart, zigzag, circle, glide, dive and ascent. Short maneuvers can end at a room boundary or a change of state. Steering limits acceleration, and flight speed affects wings and pitch. An ear approach tracks the camera until the pass begins. The pass then keeps its original destination for 0.78 seconds unless interrupted. Mosquitoes climb over the bed, slow down before landing on either of two walls and push off on departure.

## Parents

- Movement, landing and fan switches add noise. Noise decays over time. At 100 the parents check in five seconds. Being in bed fools them even if the buzzing wakes you right after. Being caught awake costs eight seconds. If that uses up the clock, it counts as the final check.

The parent check plays approaching footsteps and a door cue from the hallway. M silences these cues without changing the check.

During overlapping visits the HUD and footsteps follow the earlier inspection. Excess buzzing resets quiet progress immediately, even during the initial grace period or while pretending. The grace period starts only on getting into bed.

## Swarm coordination

Normal nights start with mosquitoes spread across the room, including above the bed. Up to two mosquitoes may deliberately approach or pass the child together. The second starts at least 0.65 seconds later and aims for the opposite ear. Other insects keep roaming or seek a perch, with longer-resting personalities more likely to land.

Once two have committed, neither is replaced until both leave. When the last visitor disengages, gets stunned or dies, new approaches pause for 1.2–2.4 seconds. Other flight and escapes continue. This gives the child a break from deliberate visits without guaranteeing silence. Sleep still counts every nearby flyer. Practice skips coordination.

## Hunting

- Stay still while awake for two seconds to bait a visitor. Looking around is fine. Moving, swinging, charging or trying to sleep resets the wait. A calm mosquito (fear below 0.2) finishes roaming sooner and aims in front of an ear. When it reaches that point it hesitates for 0.36 seconds before passing. Turning to aim leaves the hover target in place.
- Hold Shift to crawl within clap range of a resting insect. Moving toward it faster than 3 m/s can alert it from 1.7–2.45 m away. Even a crawling child can get too close. Watch for a silent wing twitch before takeoff. Fast approaches can also startle roaming, approaching and landing insects at shorter distances.
- A nearby miss alerts the mosquito when the swing resolves. It remembers the disturbance position and reacts after a short delay. Fear shortens the delay, while boldness, fatigue and resting extend it. A direct hit still resolves during the warning. Misses cannot interrupt a stun or restart an escape.

## Mosquito personality

Each mosquito rolls five stable traits at spawn. Aggression shortens the wait before an undisturbed approach. Boldness brings ear passes closer and lets the child get nearer at rest. Persistence shortens the wait after a scare and allows retries at higher fear. Rest preference sets the base rest to 2–6 seconds. Altitude biases the landing height on either wall.

Fear and fatigue range from 0 to 1. A scare adds 0.35 fear. Surviving contact adds 0.8 instead, with no second fear charge for the recovery escape. Fear falls by 0.08 per second outside stun and escape. High fear delays approaches and makes a resting mosquito easier to scare.

Flight builds fatigue, especially during passes and escapes. Each escape adds 0.16 immediately. Tired mosquitoes escape more slowly. At 0.75 fatigue they seek the nearer wall, finishing a pass or escape first. Rest lasts up to four extra seconds from fatigue and recovers 0.16 per second. A tired mosquito tolerates a closer approach at rest.

## Morning

- In the morning notebook, click or press 1/2/3 to equip or purchase. The swatter costs one star and unlocks access to the electric racket for two additional stars. Purchases equip immediately. U buys one extra tolerance for one star, up to two upgrades. Enter advances to the next night. Add one insect each night up to nine. Progress lasts for the current session.

## Playtest

Check a remote miss, an overhead miss and a close swing. Distinguish a surviving insect from a missed attack. Compare sneaking to bed with a noisy sprint. Try fake sleep and a genuine ten-second win. Check readability, audio fatigue and whether the fan is too obvious a choice.

### Bedroom audio

Walking and landing on the floor play randomized bare feet. Climbing onto the bed, landing there, sleeping and waking rustle the sheets. F controls the motor and switch. The [ambient mix](audio.md) runs in practice and ordinary nights. Only existing gameplay actions and nearby flyers affect noise and sleep.
