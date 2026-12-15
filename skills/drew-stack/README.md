# drew-stack

Investigate and fix defects in existing code. Reproduce the caller's symptom,
find out what the existing checks cover, and verify the fix through the same
interface. For a walkthrough, say which parts you want to work through yourself.

Install the entire `drew-stack/` directory, including `playbooks/`,
`principles/`, `techniques/`, and `notices/`. Start a fresh session and describe the observed and expected
behavior, or explicitly invoke `drew-stack` for the defect.

Explicitly invoke `drew-stack` for a new capability to use the bundled
[feature playbook](playbooks/add-a-capability.md). Ordinary discovery is scoped
to reported defects.

For an explicit preview, invoke `drew-stack` for a [behavior-preserving refactor](playbooks/refactor.md) or a [repository tooling change](playbooks/configure-tooling.md). Neither workflow changes ordinary discovery.

Explicitly invoke `drew-stack` for sustained iteration toward a measurable target using [Hillclimb](playbooks/hillclimb.md).

Install the optional `drew-retro` skill alongside `drew-stack` to receive a
brief retrospective when a completed task exposes repeatable friction.

See [SKILL.md](SKILL.md) for the entry point.
