import { existsSync, readdirSync } from 'node:fs';

const skillsDirectory = new URL('./skills/', import.meta.url);
const skillScopes = readdirSync(skillsDirectory, { withFileTypes: true })
  .filter(
    (entry) =>
      entry.isDirectory() &&
      existsSync(new URL(`${entry.name}/SKILL.md`, skillsDirectory)),
  )
  .map((entry) => entry.name);

export default {
  extends: ['@commitlint/config-conventional'],
  rules: {
    'scope-enum': [2, 'always', [...skillScopes, 'scripts', 'deps']],
  },
};
