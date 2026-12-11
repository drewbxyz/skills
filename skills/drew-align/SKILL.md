---
name: drew-align
description: Run a pre-build alignment interview that ends in a brief the user can approve. Use when the user asks to get on the same page, grill a plan, or agree on scope before building; not for routine implementation or open-ended brainstorming.
---

# Align before building

Reach a shared definition of the first thing to build. Don't implement, create tickets, edit project files, or start a deployment during the interview. Read relevant code, docs, or artifacts first when they can answer a question. Treat existing behavior as evidence, not necessarily the desired behavior.

## Interview

- Start with one sentence about the outcome you think the user wants. Use a concrete example of what someone would do and what they'd see. If the goal itself is unclear, resolve it before debating implementation.
- Ask one consequential question at a time, then wait. Resolve upstream decisions first. If two plausible interpretations would lead to different builds, show the practical difference, recommend one, and say why. If a choice doesn't change the first slice or its verification, defer it instead of interrogating the user.
- Sort what is agreed, what the user delegated to you, and what is still open. A recommendation is not a decision until the user accepts it or delegates that choice. Keep accepted constraints when a later answer changes another part of the plan. Ask again only if new evidence invalidates an agreement.
- Look for the expectation most likely to be missed: who's allowed to do what, what existing behavior must stay intact, what not to touch, or what counts as success. Ask only about the ones that matter here. If the request already settles them, skip straight to the brief.

## Make the handoff

Once no unresolved decision would materially change the first slice, recap in a short brief: the goal and first slice, consequential decisions and exclusions, and one observable acceptance example. Flag any remaining assumptions or deferred choices only if useful. Use the user's terms and name the boundary where you'll stop.

Ask **“Ready for me to build this slice?”** and wait. A user answer to an interview question, silence, or confirmation that a recap is accurate is not permission to start. A direct yes to this build question or an unambiguous instruction to build the agreed slice ends the interview. If they only want the brief, stop there. Save it as a file only when asked.
