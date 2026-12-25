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

## What could change

Read only the relevant topic. These ideas can be dropped without delaying release.

| Topic | Status | First question |
|---|---|---|
| [Mosquito behavior](design/mosquitoes.md) | Proposed | Can a player bait an approach and earn time to sleep? |
| [Kill feedback](design/game-feel.md) | Proposed | Can a player tell a kill from a stun without text? |
| Suspicion | Proposed | Would parents reacting to light and noise differently while watching TV or asleep improve the choice of weapon? The prototype uses noise. |
| [The absurd bedroom](concepts/absurd-bedroom.md) | Experimental | Would a dirty swatter or one unusual mosquito make the same bedroom funnier? |

Proposed means a possible change to evaluate. Experimental means a speculative idea worth testing only if we choose to pursue it. Neither is an implementation request. Record accepted changes and their rationale in [decisions](decisions.md). Move verified behavior into the current rules and remove superseded proposals.
