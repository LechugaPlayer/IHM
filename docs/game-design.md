# I Hate Mosquitoes

A barefoot kid wants ten quiet seconds. A mosquito keeps coming back. The joke is how seriously the kid takes it.

## Source of truth and conflicts

**This document owns approved game scope, feature status and the authority rules below.** Each topic has one owner. When documents disagree, use the owner for that topic, regardless of which file was edited last.

| Question | Authoritative source |
|---|---|
| What belongs in the browser game? Is an idea approved? | [Release scope](#what-the-browser-game-needs) and [feature status](#what-could-change) here. An unlisted idea has no approval by default. |
| What are the current gameplay rules, controls and balance values? | [Core loop](design/core-loop.md). The overview below is a summary. |
| What should the game look like? | [Art direction](art-direction.md) |
| Where does code belong? | [Architecture](architecture.md) |
| How do we build, launch and test? | [README](../README.md) |
| Which development and verification rules apply? | [AGENTS.md](../AGENTS.md) |
| Which tasks are done and which branch batch is active? | [Roadmap](roadmap.md). A checkbox cannot approve a feature. |
| Why was a choice made or replaced? | [Decisions](decisions.md). Historical rationale cannot override the current owner. |

### Resolving a conflict

1. Apply an explicit new project decision from the user to the relevant owner first. A brainstorm, example or playtest result alone cannot change an approved rule. Proposed and experimental documents never override approved scope or current rules.
2. For current behavior, reproduce the issue on the build in question and check the code and tests. Report what actually happens. If it violates an approved rule, treat it as a bug and preserve the rule. If the documentation is stale after an intentional change, correct the owner. A planned change stays separate until implemented and verified.
3. If the owner is silent or contradicts itself, preserve existing behavior and ask for a decision before changing the disputed rule. Continue unrelated work. Never settle conflicts by file date, repetition or whichever text an agent read last.
4. Correct stale references in the same change. Link to the owner instead of copying values, statuses or dates. Use Git history for revision dates and versions of the documents. Keep required tool versions in the build instructions.

For example, if an experiment guarantees a lethal resting hit while the core loop specifies a chance, keep the documented chance until the change is approved and implemented.

## What you can play today

**Implemented.** The Godot prototype has one first-person bedroom, a 90-second night and a one-mosquito practice mode. Follow the buzz, choose between a quiet clap and a louder weapon, use the fan and get back into bed before the parents check. Sleep earns a star. Pretending can keep you out of trouble. The morning notebook carries purchases through the session.

[Controls, exact rules, tuning values and playtests](design/core-loop.md) describe the current build. The [README](../README.md) covers local launch and testing.

## What the browser game needs

**Approved scope.** A short, replayable itch.io game for desktop browsers using mouse and keyboard. Keep the bedroom, ordinary mosquitoes, hands, swatter, electric racket, fan and existing night loop. A player should be able to open the page, catch the joke and try another night without installing anything.

- **Make the hunt fair.** Let players locate a nuisance, learn its habits and explain a miss.
- **Make contact satisfying.** A miss, a stun and a kill should read differently even with shake and sound off. Let the missing buzz be part of the reward.
- **Keep sleep central.** Driving an insect away can be enough. Leave room for the player to lose patience and choose a noisy shortcut.

Use the [browser checklist](roadmap.md#browser-release) to decide when to stop. Browser play is a target awaiting verification. If the ordinary night is fun, ship that. No extra species, equipment, locations or progression systems are required.

## Summer campaign direction

**Approved design constraints for a future campaign.** Keep the first browser release small. These decisions guide expansion and do not change the [playable rules](design/core-loop.md).

- **Summer ends for everyone.** Keep a full playthrough under five hours. Advance after every night, even if the child gets grounded every time. Save progress between browser sessions.
- **Grounding costs money and trust only.** Earn less that night. Lower trust reduces the suspicion threshold and can prompt an occasional uninvited check with enough warning to reach bed. When that check confirms the child appears asleep, reset immediate suspicion to zero. Trust recovers separately.
- **The door opens and the evidence disappears.** Every free mosquito capable of flight heads for the ceiling whenever the bedroom door opens. An open window works both ways. Visitors can leave and return.
- **Keep a summer notebook.** Record hours slept, awakenings, groundings and weapon records. Time equipped and kills can crown different favorites.
- **Make equipment ridiculous.** Favor purchased gear and mostly permanent improvements. Keep the flashlight and flour outside the weapon slot. Explore the Butterfly Net becoming the Mosquito Tennis Cannon and the Decoy becoming the Mosquito Magnet.

See [campaign and night interactions](design/summer.md) for proposed mechanics and [equipment and mastery](concepts/absurd-bedroom.md#mastery-experiments) for the arsenal. Multiple endings are optional polish. Endless mode is deferred.

## Playing from bed

**Approved direction for a future prototype.** Start with the smallest playable interaction. Expand it only when playtesting reveals a need. The [current sleep rules](design/core-loop.md) still describe the local prototype.

### Listen in the dark

Lie down with eyes open. Try holding the right mouse button to close them slowly and releasing to look again. Let the actual directional buzz approach, disappear and return over the fan and distant household sounds. Preserve parental warnings. Avoid scripted scares and a separate peeking control.

**If mosquitoes exceed sleep tolerance while the eyelids are closing, immediately reverse the animation from its current position and force the eyes fully open.** Do this even during the entry grace period and while the button remains held. Cancel the attempt and clear sleep progress. Test requiring release and a fresh press before retrying so the eyelids cannot flutter automatically. The child stays in bed. The grace period still applies to being forced out of bed.

Once fully closed, keep the existing uninterrupted sleep goal. A qualifying disturbance reopens the eyes. Opening them voluntarily or attacking also breaks the streak. Closed eyes can fool a visiting parent without earning a sleep reward. Count a broken streak separately from a forced exit as described in the [notebook](design/summer.md).

### Hunt, cover or hide

- **Hunt.** Start with hands, swatter and electric racket. Restrict aim and reach while lying down. Try a blind clap guided by sound. Test whether it feels fair before enabling other equipment.
- **Blanket.** Try temporary cover that blocks approaching insects, obscures vision and pauses sleep progress. Uncover to attack or resume sleeping. Skip heat simulation. Mosquitoes under the blanket and genuine sleep outside the bed are deferred.
- **Substitute.** Spend three seconds arranging a mannequin in bed. An inspection is fooled if the substitute is ready and the child is hidden under the bed or in the wardrobe. Leave normal bed checks unchanged when no substitute is present. Remove it before sleeping. No quality levels, detection rolls or upgrades.
- **Bed equipment.** Try a remote fan switch and a string that opens the door to trigger the [ceiling retreat](design/summer.md). Keep earplugs, a sleeping mask and a mosquito net as optional experiments. Defer storage and cooling upgrades.

### First playtest

Try 1.5 seconds to close, 0.2 seconds to reopen, 75% of standing reach and 75 degrees of horizontal turn to either side. Try one second to remove the mannequin and half a second to hide or leave cover. Tune these values after watching players.

Interrupt the closing animation early, halfway and just before it finishes. Check that eyes open fully without a new attempt, including with sound muted. A distant buzz or a nearby count within tolerance should leave the eyelids alone. Compare a blind clap with getting up, check whether players use the blanket voluntarily and verify that the mannequin alone cannot fool a parent.

## What could change

Read only the relevant topic. These ideas can be dropped without delaying release.

| Topic | Status | First question |
|---|---|---|
| [Mosquito behavior](design/mosquitoes.md) | Proposed | Can a player bait an approach and earn time to sleep? |
| [Kill feedback](design/game-feel.md) | Proposed | Can a player tell a kill from a stun without text? |
| [Campaign tuning](design/summer.md) | Proposed | Can variable visitors, weather and parental checks change the hunt without making a losing streak harder to escape? |
| [The absurd bedroom](concepts/absurd-bedroom.md) | Experimental | Would a dirty swatter or one unusual mosquito make the same bedroom funnier? |

Proposed means a possible change to evaluate. Experimental means a speculative idea worth testing only if we choose to pursue it. Neither is an implementation request. Record accepted changes and their rationale in [decisions](decisions.md). Move verified behavior into the current rules and remove superseded proposals.
