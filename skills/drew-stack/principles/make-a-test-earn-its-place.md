# Make a test earn its place

Every change needs evidence. Use a reproduction, trace, or before-and-after comparison to show what the change did. Before changing the suite or putting a one-time check in CI, identify the specific regression a lasting test would catch that current enforcement misses.

## Decide

1. Name a plausible regression, who would notice it, and what they would observe.
2. Inspect existing assertions, types, and constraints. Check whether they cover the affected input, state, and boundary. A green check that substitutes the component where the defect occurs leaves that component untested.
3. Choose the smallest check that closes the gap. Reuse existing enforcement if it catches the regression. Strengthen an assertion if the existing case reaches the right boundary and can represent the failing conditions. Add a focused case if the suite needs a distinct input or setup. Use a temporary probe when the evidence is only needed for the current change.
4. When adding or strengthening an assertion, use [Test behavior that must stay true](test-behavior-that-must-stay-true.md) to check that it protects the promise.

## Worked example

One authorized refund may send a second HTTP request after a timeout. The customer should receive one credit. The service tests already prove the refund identity stays stable across attempts, but the adapter might serialize a different idempotency key on retry. Exercise the real adapter against an HTTP recorder and check that both captured requests carry the authorized refund's identity as the key. Retain that check if the adapter behavior lacks coverage. The recorder can establish what the adapter sent. A provider-side check is needed to establish what was credited.

## When existing coverage is enough

If an existing test reaches the affected boundary and already catches the regression, run it and leave the suite as it is. For a behavior-preserving move, run the same caller-facing check before and after. Keep a comparison script temporary when it only establishes equivalence for that move.
