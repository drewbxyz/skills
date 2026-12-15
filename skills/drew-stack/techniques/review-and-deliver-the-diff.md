# Review and deliver the diff

## Simplify before handing it back

On a nontrivial diff, look for work you can take back out: duplicated checks, speculative abstractions, wrappers that hide the main flow, or assertions that protect no distinct behavior. Judge simplicity by how easily a maintainer can trace the behavior and change it later, not by the line count. Keep a check when a caller can bypass the other check, the resulting error or side effect would change, or it protects an invariant at a different boundary. Keep a helper when its name or boundary genuinely clarifies the work. See [Make a test earn its place](../principles/make-a-test-earn-its-place.md) before removing coverage.

Stay within the requested diff. For an implementation, make safe simplifications and rerun the affected checks. For review-only work, report the specific opportunity and what makes it safe without editing. If nothing is worth changing, stop.

## Make commits reviewable when requested

When the user asks for commits or the authorized delivery requires them, group edits by intent. Keep the change and the checks or migration it needs together. Use one commit when the work has one coherent purpose. Split larger work at boundaries a reviewer can understand independently; keep each checkpoint coherent and run its relevant checks. Avoid splitting by file, tiny mechanical commits, or burying independent work inside one oversized commit.

Stage only the authorized diff and check the staged content. If the work overlaps unrelated edits, isolate it without discarding those edits. Follow the repository’s commit and signing rules; do not amend, rebase, or force-push shared history without permission. A review or implementation request alone is not permission to create commits.
