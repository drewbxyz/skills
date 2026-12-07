# Verify through the interface people use

1. Identify where the caller experiences the problem. Replay the reported steps through that interface and inspect the result the caller can observe. Repeat the check after the change.
2. For a UI defect, replay the affected flow in the UI. Use a database check to confirm stored data when it helps explain the result. The UI check establishes what the user sees.
3. If an environment restriction blocks a check, follow project and environment escalation rules before treating the interface as unavailable. An authorized rerun that succeeds resolves the blocked check. If the interface remains unavailable, exercise the closest reachable boundary and state which part of the caller's experience remains unverified.

Verify the connected workflow needed to reach and observe the promised result. When it includes discovery, selection, mutation, and readback, discover eligible records through the caller's interface, select from those results, perform the change, and fetch the resulting state again through that interface. This checks that discovery exposes usable targets, selection supplies valid inputs, and the caller can observe the change. A focused automated check can supply this evidence if it exercises the connected stages.

When verifying a deployed service, send a representative request through the deployed interface. Choose a request that exercises the deployed path you need to verify, including authentication and data access when the caller relies on them.

For diagnostics involving private data, start with a yes/no invariant or aggregate counts. Add identifiers or record details only when the question requires them and the audience is authorized to see them. When verifying access rules, also check the result as the affected user. Operator output cannot establish what that user can see.

For a new capability, run a concrete acceptance example through the interface its caller will use and compare the observed result with the requirement. Checks of individual slices do not establish that the integrated flow works.

After automated rewrites, review the diff for scope and preserved meaning. For Markdown, inspect affected frontmatter, links, tables, and embedded examples. Use parsing, rendering, or existing audits to resolve uncertainty; unchanged documents do not each need visual inspection. A clean formatter check establishes formatting compliance, not semantic preservation. Resolve uncertain meaning before claiming completion.
