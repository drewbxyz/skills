# Drive a change with tests

Use after [Make a test earn its place](../principles/make-a-test-earn-its-place.md) establishes that a new case or stronger assertion closes a meaningful gap. That principle owns the coverage decision; this technique executes it.

1. **Choose one behavior.** Read [Test behavior that must stay true](../principles/test-behavior-that-must-stay-true.md). Exercise the caller's interface with a concrete example and derive the expected result from the requirement, not the implementation. Reuse an existing case when its setup reaches the right conditions.
2. **Demonstrate red.** Add or strengthen the smallest assertion and run it before changing production behavior. Inspect the failure: it must expose the missing or incorrect behavior. A broken import, unrelated fixture error, or unavailable dependency is not evidence of that behavior. For a new interface, add only the minimal executable scaffold needed to reach a meaningful assertion, then run it again.
3. **Make it green.** Implement the smallest coherent change that satisfies the promise and preserves nearby contracts. Rerun the focused check. Do not weaken the assertion to match an incorrect result.
4. **Refactor with evidence.** Improve the shape when needed, keeping the behavioral check green. Run relevant neighboring checks after changes that could affect them. Keep each delivered slice passing; red is an observed development step, not a requirement to land a failing commit.
5. **Continue from observed need.** Select the next behavior and repeat. Avoid prewriting a batch of tests for speculative helpers or every layer. Checks at different layers should protect distinct failure modes.

If the test path proves impractical, return to the evidence decision rather than building brittle mocks to satisfy the sequence. Seek the smallest credible check and report what remains unverified. Expensive verification does not make an important risk disappear. Record the actual failing-before and passing-after results, or explain why failing-before evidence was unavailable. The feature still needs verification through its affected interface.
