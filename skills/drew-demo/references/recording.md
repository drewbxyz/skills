# Recording and encoding

## Capture the workflow

- Use the repo's local browser runner and pinned browser revision. For Playwright Test, set `use.video` to `{ mode: "on", size: { width: 1024, height: 720 } }` in a temporary config or a demo-only spec. Set a viewport of the same size so text stays crisp; choose a mobile size if the feature is mobile. Put results in a fresh temporary directory.
- Use role or label locators. Wait for the controls and results using assertions, and use explicit pauses only for readability after those assertions. Check the video entry in the test output after Playwright closes the browser context and flushes the recording.
- Make the action visually clear: hover or use a non-interactive pointer overlay if necessary. To demonstrate a file, start waiting for `page.waitForEvent("download")` before clicking. Show the actual downloaded file in its native reader, or parse it independently and render a labeled preview. Keep the underlying app calls real.
- Keep the setup out of the visible clip when it distracts. Prefer a short hold on the action and a longer hold on the result to speeding through the flow. Use a single clean take when it reads well.

## Create an MP4

Use a fully featured FFmpeg when available. This command refuses to overwrite an existing output:

```sh
ffmpeg -n -i "$recording" -map 0:v:0 -an -c:v libx264 -crf 22 \
  -pix_fmt yuv420p -movflags +faststart "$output"
```

Use even viewport dimensions for this preset. If a requested narration or meaningful audio is part of the demo, keep and verify it rather than applying the silent preset.

### Mac fallback when only Playwright's FFmpeg is installed

Playwright's patched binary can decode its own WebM and write PNGs but does not provide the full MP4/H.264 toolchain. The [bundled Swift encoder](../scripts/encode-png-sequence.swift) takes that PNG sequence and uses the Mac's AVFoundation to encode a silent, progressive-download MP4. It accepts a fresh output path and plays frames at 25 FPS, the cadence of Playwright's built-in video recorder. Use full FFmpeg for a source with a different or variable frame rate.

Set `playwright_ffmpeg` to the pinned runner's actual `ffmpeg-mac` executable (normally under `~/Library/Caches/ms-playwright/ffmpeg-*/` on macOS, or under `PLAYWRIGHT_BROWSERS_PATH` if configured). Run with an absolute path to the skill directory and a new MP4 filename:

```sh
frames=$(mktemp -d) || exit 1
trap 'rm -rf -- "$frames"' EXIT
"$playwright_ffmpeg" -nostdin -loglevel error -i "$recording" "$frames/%08d.png" &&
  swift "$skill_dir/scripts/encode-png-sequence.swift" "$frames" "$output"
```

If there is no supported MP4 encoder, check whether the recipient can play the original WebM. Deliver it only if accepted and identify the format. If it cannot be delivered, say what is blocked rather than renaming WebM to MP4 or presenting stills as video.

## Validate the exported file

- Play or decode the final file at the start, around the action, and near the result. Verify the crop, legibility, continuity, and that private information is absent. Check duration, file size, and audio or silence, as requested. If compressing again to meet an upload limit, verify that final revision.
- In ChatGPT, when Library upload and attachment are available, save the MP4 privately and attach that confirmed file in the requesting conversation. Don't expose uploader credentials, temporary URLs, or test state. Remove only temporary files from this run after delivery, preserving the requested deliverable.
