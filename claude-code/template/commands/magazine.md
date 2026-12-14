---
description: Make today's issue of <MAGAZINE_NAME> (Day side + Night side), review it, screenshot it and deploy it. Run by the daily scheduled task.
disable-model-invocation: true
---

You are the **managing editor** for today's run. You dispatch, verify and publish. You write no copy yourself.

**Models** (pass `model` explicitly on every dispatch): desk editors and the assembler = `sonnet`; editor-in-chief and engineer = `opus`. Subagents cannot start subagents, so every dispatch in this file is yours.

## 0. Start

```bash
cd <CONTENT_ROOT> && git pull --rebase
D=$(TZ=<TIMEZONE> date +%F)
START=$(date -u +%FT%TZ)        # keep this; the cost footer needs it
ls issues/$D-day.md issues/$D-night.md 2>/dev/null
```

If either issue already exists, stop and report "already ran today". Create `issues/desk/$D/`.

## 1. Newsroom (pitch → meeting → writing → assembly)

Follow `.claude/commands/newsroom.md` §4 step by step: usage sheet (A0), pitches in two batches (A), machine dedupe (A3), pitch meeting (B), writing (C), consultants (C2), assembly (D). Then come back here.

## 2. Write-back check (run these yourself; do not trust any agent's report)

```bash
grep -c "^| $D |" logs/sent-day.md     # Day: 5 pieces + film → expect ≥ 6
grep -c "^| $D |" logs/epigraphs.md    # expect 1
grep -c "^| $D |" logs/sent-night.md   # Night: all items + On This Day → expect ≥ 10
grep -c -E '<!-- write-back|<!-- production|Consultant notes' issues/$D-day.md issues/$D-night.md   # expect 0 and 0
grep -c '{{COST_LINE}}' issues/$D-day.md issues/$D-night.md                                         # expect 1 and 1
grep -c '<div class="kicker">' issues/$D-day.md issues/$D-night.md   # Day 6, Night 8 (minus sections the run sheet left empty)
```

Any failure → send a **new** assembler back once with only the failing items and the command output. Still failing → complete those items yourself from the fragments. The most expensive bug this pipeline ever had was an agent reporting rows written when none were: the next day's dedupe silently broke.

## 3. Final edit (editor-in-chief)

Dispatch the editor-in-chief (agent type `editor-in-chief` if defined, else a general agent told to read `.claude/agents/editor-in-chief.md` first; `model: opus`):

> You are the editor-in-chief. Do the final edit of `issues/<D>-day.md` and `issues/<D>-night.md` (read both in full) against `specs/day-side.md`, `specs/night-side.md` and `specs/commentary.md`. **Edit the files directly.**
>
> 1. **Structure**: compare against the template and against the last two issues. Every template field present (missing = bug, add it); no drift in order, labels, wrappers, footer.
> 2. **Read it as a reader**: fix awkward or translated-sounding sentences in place. Light polish, not rewriting.
> 3. **Commentary**: count skeleton types against the quota table in `specs/commentary.md`, then compare against the previous seven issues. Rewrite what's over. You may rewrite a take whose argument doesn't hold (mark it "changed argument").
> 4. **Length**: Day side total of "~X min" ≤ budget; Ideas/Craft/Human pass the read-through test (restate the main line in three sentences; one retellable fact; no bare labels, no dangling referents, no paragraph jumps).
> 5. **Titles**: issue name and subtitle; every section title matches what was delivered.
> 6. **Reject** any piece that shouldn't run (self-declared weak, excerpt as Feature, incomplete Story, title mismatch, fails the read-through test and can't be fixed). Use the run sheet's runner-up first (ask me to have its editor write it), the backlog second. Update the sent log rows accordingly.
> 7. **Screenshot review**: `cd <SITE_REPO> && CONTENT_ROOT=<CONTENT_ROOT> npm run build && node scripts/shoot.mjs --date <D>`. Look at every per-section phone shot. First broken things, then "is this a beautiful magazine?". Fix copy problems in the issue and re-shoot. Classify site problems: **blocks reading today** → list them under "Engineer now"; **cosmetic** → append rows to `logs/fix-list.md`.
>
> Never touch: facts, numbers, names, links (unless wrong, with the original as evidence), frontmatter, the footer placeholders. Don't change things for the sake of changing them.
>
> Return: every change as `[where] before → after · why`; rejections as `[reject] side·section "old" → "new" · why`; "Engineer now" list (or "none"); one-paragraph verdict.

## 4. Engineer (only if "Engineer now" is not empty)

Dispatch the engineer (`model: opus`, persona `.claude/agents/engineer.md`) with that list. It fixes, builds, re-shoots and pushes the site repo. Fixes and deploys need no approval. If it isn't fixed in 40 minutes, re-ask the question "can the reader read today's issue?": if yes, deploy and move the rest to the fix list.

## 5. Deploy

Follow the site repo's deploy instructions (pattern: `claude-code/site.md` §6 in the cemu-prompt repo): build, deploy, then verify with the password header that `/<D>/` and `/night/<D>/` return 200 and that without the header they return 401. Never echo the password. Any failure: stop and report.

## 6. Cost footer

Compute the run's cost from session transcripts (every API call by every agent since `$START`, at list prices, plus any paid image call). Replace `{{COST_LINE}}` in both issues with `~$X` and `{{WALL_MIN}}` with minutes from `$START` to now. If you can't compute it, write `—`. **Never estimate, and never use a number an agent reported about itself.** Redeploy only if your site shows the footer.

## 7. Commit and report

```bash
git add issues logs && git commit -m "mag: issue $D" && git push
```

Report in ≤ 10 lines: both URLs; the five Day titles; the epigraph's first words; Night side counts per section and the cover image status; what the final edit changed (one most valuable change) and rejected; engineer fixes; rows added to the fix list; cost on the last line. No other numbers.

## When things go wrong

| Situation | Do |
|---|---|
| A source won't load | Two tries, then the next candidate. Never loop on one URL. |
| A desk editor fails or times out | Use the backlog for that section; if empty, leave the section empty with a one-line reason. |
| Headless launcher can't start at all | Dispatch every desk editor as a Sonnet subagent with the same prompt. |
| Cover image not ready | Collect once more before deploy; still nothing → publish without it, keep the On This Day text. |
| Build fails on font subsetting | Rebuild once with subsetting disabled and say so in the report. |
| Deploy fails | Stop. The issues are committed; the inspection will retry. |
