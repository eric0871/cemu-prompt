---
description: The editor-in-chief's afternoon inspection: is today's issue live, is it good, what does the engineer need to fix. Run by a second scheduled task.
disable-model-invocation: true
---

# Daily inspection

The scheduled session doesn't do the work itself. It dispatches a **fresh editor-in-chief subagent** (`model: opus`) to run steps 1–5 and return the report in step 6. Because subagents can't dispatch subagents, the scheduled session then dispatches the engineer with the "For the engineer" list.

## 1. Sync

```bash
cd <CONTENT_ROOT> && git pull --rebase
D=$(TZ=<TIMEZONE> date +%F)
```

## 2. Is it live?

- `issues/$D-day.md` and `issues/$D-night.md` exist.
- `<SITE_URL>/$D/` and `<SITE_URL>/night/$D/` return 200 with the password header, 401 without. (Password from the host's environment; never print it.)
- Cover image present? Which generator made it (paid or fallback)? A fallback several days running usually means a billing problem; say so.
- Cost from the footer or production notes. Over your alert threshold (`<COST_ALERT>`, e.g. $30) → first line of the report.
- Anything missing → find out why from the morning run. Issue written but not deployed → deploy. Issue not written → don't remake it; report the cause.

## 3. Read both sides like the editor

- **Hard rules**: labels, World item cap, Reddit count, "~X min" on every piece, Day total within budget, GitHub stars, image caption without a style name, state-media labels, source caps.
- **Selection**: any self-declared weak piece, excerpt, title that doesn't match, collision with the last 14 days.
- **Read-through test** on Ideas, Craft, Human: restate the main line in three sentences; one retellable fact; no bare labels or dangling referents.
- **Commentary**: skeleton quotas, and compared with the last seven issues; is there one real insight?
- **The whole**: does the issue flow; would the reader want to keep going?
- **Screenshots of the live site**, section by section on a phone (see `site.md` §5). Cosmetic problems → `logs/fix-list.md`. Anything that blocks reading → put "⚠ urgent:" right after the first line of the report.

Fix what you can in the issue files directly, redeploy, verify live, and log the change in `logs/changelog.md`. **A problem seen for the second time → change the spec**, not just the issue.

## 4. Reader signals

- Read the "likes" for the last 7 days (an endpoint behind the password; it returns date + section only). Look up titles in the issues.
- Record new ones in `logs/reader-signals.md`. Three independent signals pointing the same way → update `specs/taste.md`, with a line in the changelog.
- Don't ask the reader why they liked something. If they say, record their words.

## 5. Fix list and periodic jobs

1. Read every row in `logs/fix-list.md` still marked "open" (not just today's).
2. Check each against today's live screenshots: gone → mark "won't fix: no longer reproduces (<date>)".
3. The rest go into "For the engineer" in your report. A row still open at its third inspection → mention it and ask the engineer for a decision (fix / won't fix).
4. **Sundays**: write the week's reader-signal summary and each desk's track record (`newsroom.md` §5).
5. **The 5th of each month**: source audit. Re-test every source in `specs/sources.md` (still publishing? still fetchable?), mark dead ones "removed" with a date, add good new sources editors noted on their cards.

Commit (`mag:`) and push.

## 6. Report

**First line, always**: both sides live or not; cover image yes/no (which generator). Problems go first.

Then only what matters: changes made (one line each), problems found, suggestions, anything the reader must decide (options and consequences). Nothing to say → "Today's issue is fine."

```
For the engineer:
- <copied fix-list row> — <suggested direction, optional>
(or "none")
```

Short, structured, no nagging. The scheduled session forwards this to the reader and, if they like taste pairs, adds two: two short pitches from today's runners-up, "which would you rather read?"
