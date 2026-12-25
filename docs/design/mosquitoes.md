# Mosquito behavior and fair frustration

**Proposed** — See [current rules](../design/core-loop.md). Playtest mosquito behavior and fair frustration. Compare stalking with rushing, check that players can explain misses and test whether driving insects away can earn ten quiet seconds.

Design proposal. All timings below are starting points for playtests.

The child wants ten quiet seconds. Killing every mosquito is optional. A good encounter costs the player **time** spent hunting, **attention** diverted from another task or **composure** when a noisy shortcut starts looking attractive. The player should be able to explain a setback and name something to try next.

### Nine rules for designing an encounter

1. **Interrupt an intention.** Approach a stationary child, pass an ear during a hunt or return when the child lies down. React to movement, posture, light and disturbances. Keep sleep progress, suspicion and parent countdowns hidden from mosquitoes. A ninth-second interruption should be a coincidence.
2. **Let the player get close.** A wall sitter gives the player time to line up a clap. A sprint, sudden motion or nearby impact can scare it away after a reaction delay. A slow approach should improve the odds. Never trigger an automatic dodge from the attack button.
3. **Alternate sound and silence.** Let a directional buzz lead into a pass, then let the insect land and go quiet. The player can search the last direction they heard. Keep nearby flight audible and avoid escalating volume to manufacture tension.
4. **Use the room.** A high wall invites a climb or a longer weapon. A desk invites crawling. Check each perch from the first-person camera and give the player a practical response with their current equipment. Exclude unreachable hiding spots.
5. **Keep causes consistent and vary execution.** Flee away from impacts, seek surfaces after exertion and favor still targets. Vary approach angle, curvature, reaction delay, pass count and rest duration within learnable limits.
6. **Divide attention.** While the player tracks one insect overhead, another can approach from the side. Try one harassing, one approaching, two wandering and two resting in a six-insect night. Allow short overlaps and leave gaps for recovery. Avoid a permanent swarm at the head.
7. **Remember recent threats.** Retain the last disturbance, recent perch, last approach and repeated scares briefly. After a near miss, try a different route or rest farther away. Let caution fade. Driving an insect away can buy enough time to sleep.
8. **Give every nuisance a weakness.** Ear passes enter hand range. Circling reveals a trajectory. Long rests expose a stationary target. Repeated escapes should eventually force a landing. A failed swing can still help the hunt.
9. **Let impatience have consequences.** Preserve a quiet option alongside a tempting shortcut. The player can stalk a high perch or jump and swing the electric racket. Under the proposed suspicion system, TV noise could mask the jump early while light and noise draw more attention later. Let the player decide when to take that risk.

### Flight and short-term memory

Start with the existing flight cycle. Test these transitions one at a time.

| State | Trial duration | What happens next |
|---|---:|---|
| Wander | 3–8 s | Approach when interested or seek a surface when tired |
| Approach | 1–3 s | Pass the ear or break away from a threat |
| Harass | 0.5–2 s | Attempt another pass or escape |
| Escape | 0.5–1.5 s | Resume wandering or seek a safe perch |
| Seek surface | Travel time | Land on a reachable surface or flee a disturbance |
| Rest | 4–12 s | Recover silently until disturbed or ready to fly |
| Stunned after contact | 1–3 s | Give a distinct contact cue before recovery and escape |

Try three internal values. **Interest** rises with time away and player stillness, then falls after a pass. **Fear** rises after nearby swings, impacts or surviving contact and fades in safety. **Fatigue** builds in flight, especially during evasions, and falls at rest. When fear and fatigue are both high, flee briefly and land away from the disturbance. Watch whether pursuit reliably creates a chance to strike.

### Personalities without new species

Choose tendencies once per insect and keep them for its lifetime. Aggression controls approach frequency, boldness controls how long it stays close and persistence controls how soon it retries. Also vary caution, curiosity about disturbances, rest preference, altitude, flight irregularity and recovery time.

| Example | Tendency | Player response |
|---|---|---|
| Coward | Cautious, rarely approaches, rests after a scare | Drive it away and go back to bed |
| Relentless visitor | Bold, persistent and slow to retreat | Wait for the next close pass |
| Ghost | Brief passes followed by long concealed rests | Search along the last audible flight path |
| Ceiling enthusiast | Prefers high perches | Climb onto the bed or use reach |
| Opportunist | Approaches when the child stops moving | Stand still to bait it before attempting sleep |

### Contact and pacing experiments

Compare current kill chances against lethal clean hits on resting targets and temporary stuns on glancing airborne hits. Keep weapon reach and noise relevant. Check whether players can distinguish a miss, a surviving hit and a kill before changing the odds.

Use the 90-second night as a playtest guide. Look for confidence during initial hunting (0–15 s), inconvenience (15–30), a sleep attempt (30–45), improvisation (45–60), riskier choices (60–75), urgency (75–85) and the final warning (85–90). Allow easy nights and early wins. Never schedule an interruption to force this sequence.

### Review each proposed behavior

Ask what it interrupts, how the player detects it, what triggers it, how to counter it, when the mosquito becomes vulnerable, which other systems it affects and what limits repetition.

In practice, compare rushing and stalking the same perch. In normal nights, compare hunting with driving insects away. Record search and pursuit time separately, escapes per kill, sleep interruptions, unnecessary swings, noise or suspicion incurred, abandoned hunts and switches to louder weapons. Ask players why they missed and what they would try next. Repeated reports of unexplained misses, inaudible approaches or unavoidable noise are reasons to revise the behavior.
