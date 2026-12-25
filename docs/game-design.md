# Summer nights

The child wants to sleep. No health meter. The first itch.io prototype tests one bedroom with repeatable nights. All numbers are tuning proposals.

## Controls

Enter starts the clock. WASD follows camera yaw. Mouse look turns the child. Esc pauses and releases the pointer or resumes. Hold Shift to crawl quietly, Space to jump or C beside the bed to climb. Aim with the mouse and click to swing when the crosshair turns green. Q cycles owned weapons. Practice allows all weapons without unlocking them. F switches the wall fan. E near the bed attempts sleep and E again cancels. M toggles sound. H toggles the short camera kick. At the menu P starts one-mosquito practice without a clock, sleep, parents or rewards. Another mosquito appears 1.4 seconds after a kill. P returns to night one.

## Loop

- Six mosquitoes, 90 seconds. Only flying mosquitoes within 1.5 meters of the head count. Resting, stunned and distant mosquitoes do not disturb sleep. After a 1.5-second grace period, exceeding tolerance wakes the child once any parent check has ended. Base tolerance is one nearby mosquito, plus one with the fan. Muting audio has no gameplay effect. Ten uninterrupted seconds earn a star. The last five seconds warn of a final parent check. Being out of bed at zero means grounding and no star. Pretending to sleep avoids grounding but earns no star. Grounding lasts for the result screen only.
- Start with a silent two-handed clap (1.18 m reach, 40% kill chance). The swatter and electric racket reach 2.15 m. The swatter has a 65% kill chance on contact and adds 13 noise. The electric racket has 95% and adds 41. Hold after swinging to zap flying targets in the crosshair for 18 noise per second plus 25 per zap. The crosshair helps aim. After an 80 ms windup the racket checks a right-to-left arc for 80 ms using current aim and reach. One contact per swing. A miss can scare nearby insects. Survivors fall silent for 1.6 to 2.7 seconds before escaping.
- Each mosquito has its own directional buzz and changing pitch. It wanders, approaches an ear, passes by and seeks a wall to rest. Resting insects go silent. The fan reduces wing volume.
- Movement, landing and fan switches add noise. Noise decays over time. At 100 the parents check in five seconds. Being in bed fools them even if the buzzing wakes you right after. Being caught awake costs eight seconds. If that uses up the clock, it counts as the final check.
- In the morning notebook, click or press 1/2/3 to equip or purchase. The swatter costs one star and unlocks access to the electric racket for two additional stars. Purchases equip immediately. U buys one extra tolerance for one star, up to two upgrades. Enter advances to the next night. Add one insect each night up to nine. Progress lasts for the current session.

## Playtest

Check a remote miss, an overhead miss and a close swing. Distinguish a surviving insect from a missed attack. Compare sneaking to bed with a noisy sprint. Try fake sleep and a genuine ten-second win. Check readability, audio fatigue and whether the fan is too obvious a choice.

## Later possibilities

Start with a believable summer night. Escalate through a daytime nap and absurd neighborhood disturbances if the bedroom is fun. Keep puzzles optional. Story, other locations and survivor carryover are undecided.
The parent check plays approaching footsteps and a door cue from the hallway. M silences these cues without changing the check.

## Mosquito behavior and fair frustration

Design proposal. The playable rules above remain in effect. All timings below are starting points for playtests.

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

## The satisfaction of a kill

Design proposal. The goal is to hear the player say “I finally got that one” and then stop swinging to listen. A satisfying kill answers three questions in order. Did I time it right? Is it dead? Can I sleep now?

### One encounter to design around

A mosquito makes two passes by the child's left ear. On the third, the player waits with both hands open. The palms meet, cutting off the buzz. As the hands separate, a tiny crooked pair of legs sticks to one palm. The fan is still clicking. A second mosquito is audible across the room. The player turns toward the bed.

That last decision matters. The kill bought a chance to sleep even though another insect survived. Keep the palm reveal inside normal recovery so the player can turn immediately.

### Nine rules for a satisfying kill

1. **Let the player set up the payoff.** Make a repeated pass recognizable enough to intercept. A careful stalk, a predicted turn and a desperate overhead swat should each have a moment the player can claim credit for.
2. **Reward precision consistently.** First test guaranteed kills on clean contact with a resting target. Keep the current flight odds for that comparison. If the player cannot tell a clean hit from a graze before seeing the result, resolve that ambiguity before adding more hit categories.
3. **Put the impact where the insect was.** Align the visible weapon, sound and brief impact shape with confirmed contact. An empty clap can make a palm sound. Only a caught mosquito earns a body mark. Never confirm a kill on button press.
4. **Give contact a little resistance.** Try the 35 ms contact pose from [art direction](art-direction.md) on successful physical strikes. Hold only the striking pose. Keep aim, movement, the night clock and other insects running. Let a miss carry the weapon farther. Skip the pose hold for a sustained electric zap.
5. **Show what happened to the victim.** A survivor tumbles, twitches and takes off again. A dead insect leaves a flattened silhouette or a limp falling body. Keep the result visible as the weapon clears the view. A player who looks away should never have to watch a replay.
6. **Let the room deliver the relief.** Cut only the victim's wing loop at impact. Leave the fan, other insects and approaching footsteps audible. A stun also goes quiet, so give death its own visible proof. Resist filling the gap with a victory sound.
7. **Make each weapon worth using for its own pleasure.** Give hands an intimate reveal, the swatter a decisive snap and the racket a crisp discharge. Keep feedback volume separate from the noise charged to the player. A readable clap must preserve its stealth advantage.
8. **Preserve the next decision.** A kill can bring nearby flyers down to tolerance. Let the player hear that change and choose bed or another hunt. Never imply that the room is clear because the last nearby insect died. Keep the ten-second sleep objective and star reward intact.
9. **Let the hunt supply the drama.** Use the same brief confirmation after a long chase and a lucky hit. The player remembers the chase. Avoid escalating shake, forced inspections, kill streak rewards and slow motion that would make the sixth kill a chore.

### What the player should perceive

The prototype already stops the dead insect's voice, removes it and reports the outcome in text. Stuns and kills share the weapon hit sound. Test the following cues with the text temporarily covered.

| Outcome | At contact | As the weapon clears |
|---|---|---|
| Miss | Swing or empty clap, no insect impact | Follow-through, insect continues or flees |
| Stun | Short contact sound and a small directional streak | Falling insect visibly struggles before recovery |
| Kill | Decisive contact accent, compact starburst and immediate buzz cutoff | Motionless evidence specific to the weapon |
| Held zap kill | One sharp discharge at the target | Brief angular sparks and a limp drop, no repeated confirmation while held |

| Weapon | Skill rewarded | Proposed finishing detail | Failure to avoid |
|---|---|---|---|
| Hands | Waiting until the insect enters short reach | Palms part to reveal a tiny silhouette that falls away | Hands covering the next target |
| Swatter | Judging distance and leading a pass | Mesh flexes back. A wall hit leaves a flat mark and an airborne hit sends the body along the swing | A mark hanging in midair or looking like a live target |
| Electric racket | Lining up a crossing with the grid | Local yellow spark, dry crack and a curling wisp | A screen flash or a continuous crack masking footsteps |

Keep evidence stylized and brief. Never leave a targetable corpse. Check against both lamplight and moonlight, with sound muted, shake disabled and both disabled together. Shape and motion should carry the distinction without color or HUD text.

### Playtest in order

1. **Recognition.** In practice, show each outcome in mixed order at normal speed from the gameplay camera. Include overhead strikes and held zaps. Ask for miss, stun or kill before revealing the message. Record the actual outcome and answer. Initial target is at least 9 correct out of 10 per outcome across testers, including muted trials.
2. **Impact.** Compare the same strike with zero and 35 ms of pose hold. Keep trajectory, sound, camera kick and outcome fixed. Alternate presentation order. Ask which feels more decisive and check whether players lose the next target. Keep the shorter version if there is no clear preference.
3. **Agency.** Compare the existing odds with guaranteed clean resting kills using the same approach and weapon. Ask what earned the kill and why a survivor escaped. Check whether hunting flying targets still feels worthwhile.
4. **Relief.** In a normal night with the fan off and base tolerance, start with two nearby flyers. Kill one and leave the other nearby. Ask whether sleep is possible now. Repeat with a stun to see whether players understand that the quiet may expire. Practice respawns make it unsuitable for this test.
5. **Repetition.** Compare the first and sixth kill. Record extra swings at dead targets, missed parent cues and complaints about sound or shake. Ask separately about impact, certainty and relief. A louder effect can improve one while hurting the others.

### Research behind the experiments

- [What Features Influence Impact Feel?](https://arxiv.org/abs/2208.06155) identifies hit stop, sound coherence and camera control as promising factors from an analysis of action games and reviews. Test them separately. The analysis cannot establish an optimal timing for this bedroom.
- [The effects of juiciness in an action RPG](https://www.sciencedirect.com/science/article/pii/S1875952118300879) compared four feedback levels with 3,018 players. Medium and high levels outperformed both extremes in that game. Include a restrained version in comparisons.
- Masahiro Sakurai's [Eight Hit Stop Techniques](https://www.youtube.com/watch?v=tycbMSjDDLg) and [Hit Marks](https://www.youtube.com/watch?v=B-P4ysHSjCg) offer practical examples of timing and contact placement. The palm reveal, selective silence and sleep test are project-specific hypotheses.
