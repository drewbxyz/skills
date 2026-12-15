# drew-skills

## 0.5.0

### Minor Changes

- a5e5539: Drew Stack now checks whether a substantial diff can be simplified without weakening its contract. When commits are requested, it groups the work into coherent, reviewable changes without staging unrelated edits.
- dc4c2d6: Add Drew Stack Hillclimb for explicitly requested, measured iteration, and verify the owning checkout before capability work when the starting checkout may be wrong. Add standalone Drew Ideate for choosing the next thing to build or try.

## 0.4.0

### Minor Changes

- 57383ac: Teach Drew Stack to prefer the smallest fix worth keeping, and to verify changes through the real user flow. When a recording would materially help review, Drew Stack can hand off to Drew Demo without making video a requirement for verification.

## 0.3.0

### Minor Changes

- 9698b06: Add standalone Drew Align for agreeing on a first slice before implementation. Drew Stack can call it when installed, with a fallback when it is not, and keeps approval to build separate from agreement on a brief. Improve capability verification, interface previews, and reporting when scope or the tested revision could be misleading.

## 0.2.0

### Minor Changes

- a505f2d: Add explicit refactor and tooling workflows to drew-stack and add drew-demo for verified software recordings. Automatic drew-stack discovery remains focused on reported defects.

## 0.1.0

### Minor Changes

- 7dede23: First release of the Drew skills collection.

  - `drew-stack` investigates and fixes reported defects. Explicit invocation also supports adding a capability.
  - `drew-huh` clarifies the agent's previous explanation.
  - `drew-retro` reviews recurring workflow friction and can run alongside `drew-stack`.
