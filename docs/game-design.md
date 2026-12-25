# I Hate Mosquitoes

A barefoot kid wants ten quiet seconds. A mosquito keeps coming back. The joke is how seriously the kid takes it.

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
