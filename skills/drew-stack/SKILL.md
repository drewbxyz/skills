---
name: drew-stack
description: Use for a request to reproduce, diagnose, or fix a reported wrong result, crash, or regression in existing behavior. Behavior-preserving refactors, cleanup, and test design belong to their own workflows.
---

# drew-stack

Own the request through verification. Follow the project's instructions and use its domain terms. For debugging or review that the user wants to work through themselves, provide observations and walkthroughs. Edit only the parts they delegate.

## Align on scope when needed

Use the request and relevant project context to identify a first slice with an observable outcome and a way to verify it. If the slice is clear, proceed directly with the matching playbook. If a consequential scope decision is still open, use the standalone `drew-align` skill if installed. Otherwise, explain the decision and ask one focused question at a time. Agree on the first slice, what is out of scope, and an observable acceptance example. In either case, if the user only confirms the brief is accurate, ask whether to build the agreed slice and wait. Don't edit until the user explicitly authorizes that slice. If the user only wants a brief, stop there.

If new evidence turns the agreed slice into a separately reviewable refactor or behavior change, pause that expansion. Explain the dependency and propose a bounded split; continue only independent work already in scope while awaiting a decision. For approved stacked PRs, verify which checks run against each actual base and report any gaps.

## Defect workflow

Use this workflow when the request identifies a mismatch between current and expected behavior. Read [Fix a defect](playbooks/fix-a-defect.md) before editing a defect.

## Explicit feature workflow

When the user explicitly invokes `drew-stack` for a new or changed capability, read [Add a capability](playbooks/add-a-capability.md) before editing.

## Explicit refactor and tooling workflows

When the user explicitly invokes `drew-stack` for behavior-preserving structural changes, use [Refactor](playbooks/refactor.md). Removing a supported capability changes behavior and uses the feature workflow.

When the user explicitly invokes `drew-stack` to add or change repository development tooling, use [Configure tooling](playbooks/configure-tooling.md).

## Explicit Hillclimb workflow

When the user explicitly invokes `drew-stack` for sustained iteration toward a measurable target, use [Hillclimb](playbooks/hillclimb.md). If the requested improvement changes a supported capability, follow the feature workflow's scope and authorization requirements.

Ordinary discovery remains scoped to reported defects.

## Principles

- When considering a temporary fix or workaround, read [Design for the fix that stays](principles/design-for-the-fix-that-stays.md).
- When choosing evidence for a change or deciding what belongs in the suite, read [Make a test earn its place](principles/make-a-test-earn-its-place.md).
- When choosing what a test should assert, read [Test behavior that must stay true](principles/test-behavior-that-must-stay-true.md).
- When reproducing or verifying a result, read [Verify through the interface people use](principles/verify-through-the-interface-people-use.md).
- When reusing, copying, or extending existing code, read [Audit reused behavior](principles/audit-reused-behavior.md).
- When adding, changing, or locating a domain rule, read [Model how the work happens](principles/model-how-the-work-happens.md).
- When code violates an existing standard, read [Fix what allowed drift](principles/fix-what-allowed-drift.md).

## Completion

Before claiming completion:

- On a nontrivial diff, check what can be removed without weakening the contract. For a review-only request, report findings without editing. When commits are part of the requested delivery, group them into reviewable changes. See [Review and deliver the diff](techniques/review-and-deliver-the-diff.md).
- Drive the flow through the interface the caller uses and inspect the result where they see or use it. Follow [Verify through the interface people use](principles/verify-through-the-interface-people-use.md) to choose the evidence, including whether to hand off to Drew Demo. Inspect generated changes and report material gaps.
- Confirm reused behavior on the changed path was audited against current project requirements, standards, and relevant operating limits.

Continue if any check exposes unfinished work. Report the outcome and supporting evidence. Distinguish successful checks, observed product failures, environment-blocked checks, and deliberately skipped checks when material. A successful authorized rerun resolves an environment-blocked check; report its eventual result. Follow project and environment escalation rules. Offline link audits establish local validity, not remote reachability. When work is delegated, review the result and its evidence before relying on either.

State the behavior the check proved and where it ran. When a stale checkout, snapshot, or different environment could produce a false pass, identify the checked revision or checkout, whether the task diff was present, and the interface or target used. A baseline fixture is not verification of a change. Distinguish verification in a test environment from application and verification on the intended target. For example, “The HTTP fixture returned the requested CSV rows and excluded archived records. The deployed endpoint was not exercised.”

If the optional `drew-retro` skill is installed, consider it once after verification. Use its lifecycle mode when a correction, repeated failed approach, hidden dependency, or missed check exposes friction likely to recur. Keep clean tasks quiet and return any unfinished implementation or verification to the owning workflow.
