# Test behavior that must stay true

1. Name the behavior the caller relies on. Derive the expected result from a requirement, worked example, or known-good observation so the implementation cannot supply both sides of the assertion.
2. Evaluate the assertion against two changes. Breaking the behavior must fail the test. Refactoring while preserving the behavior must leave it green. If either prediction fails, change what the test observes or move it to a boundary where the behavior is observable.
3. For a regression test, run it against the original behavior when feasible and confirm that it fails for the reported reason.
