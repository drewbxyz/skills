# Audit reused behavior

Before reusing, copying, or extending existing code, inspect the behavior the changed path will inherit. Existing usage can carry outdated rules or assumptions into the change.

1. Compare that behavior with current project requirements and documented standards. Establish the expected behavior independently of the implementation being reused. If you find a standards violation, read [Fix what allowed drift](fix-what-allowed-drift.md).
2. Identify assumptions that affect the promised inputs and outcomes, including relevant batch sizes, pagination, and dependency limits. Establish the supported workload from the caller's contract or concrete use case; an inherited default does not establish that it is sufficient.
3. Exercise the relevant limits through the affected interface. If supported inputs can cross a limit, verify the complete result across it. If the contract rejects larger inputs, verify the specified rejection behavior. Correct inherited behavior that prevents the requested outcome; keep unrelated cleanup outside the change and report consequential gaps.

For example, a bulk action may reuse a helper that handles at most 50 records. If the caller must support 120 selected records, check that discovery and selection can supply them, the action processes all 120 within the dependency's limit, and readback accounts for every selected record. A successful single-record mutation leaves that workload unverified.
