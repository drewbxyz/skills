# Fix what allowed drift

When code violates an existing standard, trace how the change missed or bypassed it. Fix the cause that made the violation easy to repeat.

- If the rule was unclear, clarify it where contributors look for guidance.
- If the shared path was cumbersome, make it easier to use at the call site.
- If an automated check can reliably detect the violation, add or strengthen it to catch the same mistake on future changes. Check the condition the rule actually governs so equivalent changes in spelling or formatting produce the same result.
