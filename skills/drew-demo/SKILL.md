---
name: drew-demo
description: Record and deliver a short video of a real app workflow, feature, or bug reproduction. Use when someone asks for a video demo or screencast of software behavior, not for narrated explainers or static mockups.
---

# Record a software demo

A demo should make it clear what someone does and what actually happens. Record the real app or authorized preview. Do not present a mockup, edited state, or fabricated response as proof.

1. **Pick the moment to show.** Translate the request into a starting state, one visible action, and its visible result. Start with prerequisites already set up unless setup is the feature. Prefer one short, readable clip.
2. **Make the run safe to record.** Use a local or disposable preview, a fixed viewport, synthetic records, and an isolated database or account where applicable. Reuse existing browser fixtures and only substitute external services at their real boundary. Never record production records, credentials, magic links, personal notifications, or unrelated tabs. If real data is indispensable, confirm the dataset and intended audience first.
3. **Record the actual behavior.** For web apps with a browser suite, use the repo's pinned Playwright and existing fixtures. Use a temporary recording spec/config or existing run option; keep recording-only pauses, highlights, and output files out of committed tests. Wait for the real result before pausing so viewers can read it. For a download, capture the browser download event and open or parse the actual file to show it; label any separate rendering as a preview.
4. **Package and check.** Prefer a compact H.264 MP4, with no audio unless asked. Read [recording and encoding](references/recording.md) for Playwright and conversion, including a Mac fallback for Playwright's limited FFmpeg. Check the final encoded clip, not just its source screenshots: inspect the starting state, action, and result for legibility and unintended data, and verify playback, duration, and size.
5. **Deliver only where requested.** Attach the verified clip privately in the requested conversation when supported. Check that delivery was accepted; don't publish, deploy, or make a public share link to deliver a demo. State where the behavior ran and any important unverified boundary. A successful recording is not a replacement for a regression test or proof of production behavior.
