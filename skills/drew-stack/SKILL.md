---
name: drew-stack
description: Use for a request to reproduce, diagnose, or fix a reported wrong result, crash, or regression in existing behavior. Behavior-preserving refactors, cleanup, and test design belong to their own workflows.
---

# drew-stack

Own the request through verification. Follow the project's instructions and use its domain terms. For debugging or review that the user wants to work through themselves, provide observations and walkthroughs. Edit only the parts they delegate.

## Defect workflow

Use this workflow when the request identifies a mismatch between current and expected behavior. Read [Fix a defect](playbooks/fix-a-defect.md) before editing a defect.

## Explicit feature workflow

When the user explicitly invokes `drew-stack` for a new or changed capability, read [Add a capability](playbooks/add-a-capability.md) before editing.

## Explicit refactor and tooling workflows

When the user explicitly invokes `drew-stack` for behavior-preserving structural changes, use [Refactor](playbooks/refactor.md). Removing a supported capability changes behavior and uses the feature workflow.

When the user explicitly invokes `drew-stack` to add or change repository development tooling, use [Configure tooling](playbooks/configure-tooling.md).

Ordinary discovery remains scoped to reported defects.

## Principles

- When choosing evidence for a change or deciding what belongs in the suite, read [Make a test earn its place](principles/make-a-test-earn-its-place.md).
- When choosing what a test should assert, read [Test behavior that must stay true](principles/test-behavior-that-must-stay-true.md).
- When reproducing or verifying a result, read [Verify through the interface people use](principles/verify-through-the-interface-people-use.md).
- When reusing, copying, or extending existing code, read [Audit reused behavior](principles/audit-reused-behavior.md).
- When adding, changing, or locating a domain rule, read [Model how the work happens](principles/model-how-the-work-happens.md).
- When code violates an existing standard, read [Fix what allowed drift](principles/fix-what-allowed-drift.md).

## Completion

Before claiming completion:

- Verify the requested outcome through the interface the caller will use. Exercise the workflow stages that apply, inspect generated changes, and report material gaps.
- Confirm reused behavior on the changed path was audited against current project requirements, standards, and relevant operating limits.

Continue if either check exposes unfinished work. Report the outcome and supporting evidence. Distinguish successful checks, observed product failures, environment-blocked checks, and deliberately skipped checks when material. A successful authorized rerun resolves an environment-blocked check; report its eventual result. Follow project and environment escalation rules. Offline link audits establish local validity, not remote reachability. When work is delegated, review the result and its evidence before relying on either.

If the optional `drew-retro` skill is installed, consider it once after verification. Use its lifecycle mode when a correction, repeated failed approach, hidden dependency, or missed check exposes friction likely to recur. Keep clean tasks quiet and return any unfinished implementation or verification to the owning workflow.
