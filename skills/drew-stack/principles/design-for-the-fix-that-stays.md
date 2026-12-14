# Design for the fix that stays

Assume a temporary fix may become permanent. Prefer the smallest change you would be willing to maintain if the follow-up never happens. Fix the underlying issue within scope rather than leaving a parallel path or exception that only makes sense with today's context. This is not a reason to redesign unrelated code.

When a short-term workaround is necessary, contain it at one clear boundary. Check what happens if it outlives its intended window. State what it leaves unresolved, what makes it safe to remove, and who will own removal if follow-up is needed. A TODO is not a removal plan. If leaving it in place would be unacceptable and removal is not assured, surface that tradeoff before shipping.
