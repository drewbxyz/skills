# Drew's agent skills

Versioned [Agent Skills](https://agentskills.io/) by Drew Beamer.

## Install a release

Find the skill and version you want in [Releases](https://github.com/drewbxyz/skills/releases).
Each skill has its own versions. For example, if a release is tagged
`skill-name-v0.1.0`, install that version with:

```sh
npx skills add drewbxyz/skills@skill-name-v0.1.0 --skill skill-name
```

## Skills

- [drew-stack](skills/drew-stack/README.md) investigates and fixes defects in
  existing code.
  Explicit invocation also supports adding a capability.
- [drew-huh](skills/drew-huh/SKILL.md) clarifies the agent's previous explanation on request.
- [drew-retro](skills/drew-retro/SKILL.md) turns observed workflow friction into recommendations.
  Use it on its own or alongside drew-stack.
