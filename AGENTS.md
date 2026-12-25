# I Hate Mosquitoes

## Keep changes local

- Read README.md and the relevant section of docs/architecture.md. Consult docs/game-design.md for gameplay and docs/art-direction.md for visuals. Check docs/decisions.md before changing an established choice.
- Write the simplest complete implementation first. Start with concrete data and direct control flow. Keep related code together even if several folders could hold it.
- Read the working code before extracting an abstraction. Identify the repeated pattern or concrete ownership problem and explain how the change helps. Classes and OOP are welcome when they make that responsibility clearer. Avoid speculative base classes, generic frameworks and interfaces with no current need.
- Keep unrelated refactors out of feature changes. Empty directories are available locations, not required layers.

## Design context

- Start gameplay work at docs/game-design.md. Read only the linked topics needed for the task. Current rules live in docs/design/core-loop.md.
- Keep the browser game small. Prefer a readable, funny interaction in the existing bedroom. Check download and runtime costs before adding assets or dependencies.
- Implemented describes the build. Approved describes release intent. Proposed and Experimental are optional. Do not implement them or design infrastructure for them unless requested.
- Follow [Source of truth and conflicts](docs/game-design.md#source-of-truth-and-conflicts) whenever reading or changing project rules. Resolve discrepancies before relying on a disputed value.

## Performance and dependencies

- Choose data structures and algorithms appropriate to the workload. Avoid needless per-frame allocation, copies, repeated lookups and loading resources in the update loop.
- For performance changes, measure the same representative scene before and after. Record the build mode, workload and relevant timing or allocation counts. Avoid claiming speedups without evidence.
- Check existing code and standard facilities first. Add a library only for a concrete benefit that warrants its build, runtime and maintenance costs. Document the need, alternatives, tradeoffs, version and license in docs/decisions.md. Keep dependency versions reproducible.

## Preserve context and verify

- Update the relevant document when behavior, ownership or build steps change. Record durable decisions and their rationale. Keep docs/roadmap.md current.
- Define an observable success condition before editing. Run the documented build and relevant checks when available. Add a focused regression case for bugs where practical.
- Check visual changes through the fixed gameplay camera. Report what ran, what passed and what remains unverified. Never present a folder check as a gameplay test.

## Git workflow

- Keep main playable. Use at most five unfinished work branches in a batch, excluding main. Once a batch reaches five, finish and integrate every branch in that batch before starting another. Track the batch in the roadmap even after a branch merges.
- Run relevant tests and push coherent milestones to LechugaPlayer/IHM. No force pushes. Exclude local tools, caches and build output.
