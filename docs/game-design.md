# I Hate Mosquitoes

A barefoot kid wants ten quiet seconds. A mosquito keeps coming back. The joke is how seriously the kid takes it.

## What it feels like

You are eight. The sheets are hot and the cicadas outside are louder than the television down the hall. You have school holidays and one very serious problem.

### A night we want players to tell someone about

You close your eyes. The buzz moves from your left ear to your right and stops. You wait. Just as you start to relax, your eyes fly open. Three swings later the television goes quiet. Slippers in the hallway. You dive under the blanket. By the time the door opens, every mosquito is on the ceiling.

Your parent sees a sleeping child in a perfectly quiet room. The door clicks shut. One mosquito starts down.

This scene illustrates the direction. The [playable rules](design/core-loop.md) describe what works today.

## Design pillars

- **Sleep comes first.** A well-timed scare can win a night with every mosquito alive.
- **Frustration stays fair.** Players should recognize what happened and have a reason to try something different.
- **The child means it.** Play even the most ridiculous counterattack completely straight.
- **Household objects invite improvisation.** A slipper can reach the ceiling. Getting it back is another matter.
- **The bedroom remembers.** A dirty swatter or a missing pillow tells the story of the hunt.
- **Silence is a reward.** When the last nearby buzz cuts out, let the room breathe.
- **Escalate through familiar actions.** An outrageous upgrade can turn one well-placed swing into a room-clearing victory.

## What you can play today

**Implemented.** The Godot prototype has one first-person bedroom, a timed night and a one-mosquito practice mode. Follow the buzz, choose between a quiet clap and a louder weapon, use the fan and get back into bed before the parents check. Sleep earns a star. Pretending can keep you out of trouble. The morning notebook carries purchases through the session.

[Controls, exact rules, tuning values and playtests](design/core-loop.md) describe the current build. The [README](../README.md) covers local launch and testing.

## What the browser game needs

**Approved scope.** A short, replayable itch.io game for desktop browsers using mouse and keyboard. Keep the bedroom, ordinary mosquitoes, hands, swatter, electric racket, fan and existing night loop. A player should be able to open the page, catch the joke and try another night without installing anything.

- **Make the hunt fair.** Let players locate a nuisance, learn its habits and explain a miss.
- **Make contact satisfying.** A miss, a stun and a kill should read differently even with shake and sound off. Let the missing buzz be part of the reward.
- **Keep sleep central.** Driving an insect away can be enough. Leave room for the player to lose patience and choose a noisy shortcut.

Use the [browser checklist](roadmap.md#browser-release) to decide when to stop. Browser play is a target awaiting verification. If the ordinary night is fun, ship that. No extra species, equipment, locations or progression systems are required.

## Summer setting

**Approved direction.** A hot early-2000s summer in an unnamed neighborhood. Cicadas are essential to the outdoor soundscape. See [room details](art-direction.md) and the [sound plan](design/audio.md). The full ambience pass can follow the first browser build.

## Summer campaign direction

**Approved design constraints for a future campaign.** Keep the first browser release small. These decisions guide expansion and do not change the [playable rules](design/core-loop.md).

- **Summer ends for everyone.** Thirty consecutive groundings must still reach the summer report in a 30-night run. Keep a full playthrough under five hours. Advance after every night, even if the child gets grounded every time. Save progress between browser sessions.
- **Grounding costs money and trust only.** Earn less that night. Lower trust reduces the suspicion threshold and can prompt an occasional uninvited check with enough warning to reach bed. When that check confirms the child appears asleep, reset immediate suspicion to zero. Trust recovers separately.
- **The door opens and the evidence disappears.** Every free mosquito capable of flight heads for the ceiling whenever the bedroom door opens. An open window works both ways. Visitors can leave and return.
- **Keep a summer notebook.** Record hours slept, awakenings, groundings and weapon records. Tell individual mosquito stories from observed events. Time equipped and kills can crown different favorites.
- **Make equipment ridiculous.** Permanent upgrades and mastery can deliberately overwhelm a swarm. A struggling player should be able to earn a breakthrough even on losing nights. Keep the flashlight and flour outside the weapon slot. Explore the Butterfly Net becoming the Mosquito Tennis Cannon and the Decoy becoming the Mosquito Magnet.

See [campaign and night interactions](design/summer.md) for proposed mechanics and [equipment and mastery](concepts/absurd-bedroom.md#mastery-experiments) for the arsenal. Multiple endings are optional polish. Endless mode is deferred.

## Playing from bed

**Approved future prototype.** Listen with eyes closed, hunt from the pillow, use the blanket or arrange a simple substitute. See [bed interactions](design/sleep.md) for interruption rules and trial values.

## What could change

Implemented describes the build. Approved sets direction for the stated milestone. Proposed mechanics are candidates for evaluation. Experimental ideas can be dropped freely. Deferred ideas stay out of active work until reopened.

| Topic | Status and question |
|---|---|
| [Mosquitoes](design/mosquitoes.md) | Five personality traits approved for exploration. Can players recognize a repeat visitor? |
| [Contact and kills](design/game-feel.md) | Proposed tuning. Does the player understand each hit and enjoy clearing a group? |
| [Sound](design/audio.md) | Proposed mix. Can players hear an approach through a swarm without fatigue? |
| [Parents](design/parents.md) | Campaign constraints above apply. How do light, TV and footsteps communicate risk? |
| [Summer notebook](design/summer.md) | Proposed economy and records. Can a losing player recover quickly? |
| [The absurd bedroom](concepts/absurd-bedroom.md) | Experimental equipment and variants. Mimic, Ninja and Conductor are deferred. |

Record durable choices in [decisions](decisions.md). Move verified behavior into the current rules and retire superseded proposals.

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
