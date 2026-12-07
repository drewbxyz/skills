# drew-stack

Investigate and fix defects in existing code. Reproduce the caller's symptom,
find out what the existing checks cover, and verify the fix through the same
interface. For a walkthrough, say which parts you want to work through yourself.

Install the entire `drew-stack/` directory, including `playbooks/` and
`principles/`. Start a fresh session and describe the observed and expected
behavior, or explicitly invoke `drew-stack` for the defect.

Explicitly invoke `drew-stack` for a new capability to use the bundled
[feature playbook](playbooks/add-a-capability.md). Ordinary discovery is scoped
to reported defects.

Install the optional `drew-retro` skill alongside `drew-stack` to receive a
brief retrospective when a completed task exposes repeatable friction.

See [SKILL.md](SKILL.md) for the entry point.
