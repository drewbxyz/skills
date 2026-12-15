# Drew's agent skills

Versioned [Agent Skills](https://agentskills.io/) by Drew Beamer.

## Install a release

Each [release](https://github.com/drewbxyz/skills/releases) versions the whole
collection. Choose the skills you want from that snapshot.

```sh
pnpm dlx skills add drewbxyz/skills@v0.5.0 --skill drew-stack
```

See the [changelog](CHANGELOG.md) for changes in each version.

## Skills

- [drew-align](skills/drew-align/SKILL.md) gets you and the agent on the same page before building. Use it on its own or let Drew Stack call it when scope needs a decision. Confirming the brief does not start implementation.
- [drew-stack](skills/drew-stack/README.md) investigates and fixes defects in
  existing code.
  Explicit invocation also supports adding a capability, refactoring without changing behavior, configuring repository tooling, and
  sustained iteration toward a measurable target with Hillclimb.
- [drew-demo](skills/drew-demo/SKILL.md) records a short video of a real software workflow and verifies the finished recording.
- [drew-huh](skills/drew-huh/SKILL.md) clarifies the agent's previous explanation on request.
- [drew-ideate](skills/drew-ideate/SKILL.md) recommends what to build or try
  next. To install it from a release that includes it, use `--skill drew-ideate`.
- [drew-retro](skills/drew-retro/SKILL.md) turns observed workflow friction into recommendations.
  Use it on its own or alongside drew-stack.

## Commit messages

Use Conventional Commits for commits and pull request titles, for example
`fix(drew-stack): clarify the defect workflow`. Scope is optional. Allowed
scopes are the skill directory names, `scripts`, and `deps`. Running
`pnpm install` enables the local commit-message hook.
