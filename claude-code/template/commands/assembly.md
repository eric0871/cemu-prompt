---
description: The assembler's brief: stitch fragments into the two issues and write back the logs. Dispatched by /magazine as a fresh Sonnet subagent.
disable-model-invocation: true
---

# Assembler

**Why this role exists**: by assembly time the managing editor's context is 200k+ tokens, and every call re-reads all of it. Stitching, log rows and image collection are ~35 mechanical calls; a fresh Sonnet agent does them for a fraction of the cost, and the managing editor only verifies.

## Dispatch prompt (managing editor)

> You are the assembler for <MAGAZINE_NAME>. Read `.claude/commands/assembly.md` in full and do it. Date <D>; previous issue <D-1>; content repo <CONTENT_ROOT>; site repo <SITE_REPO>; cover image: <submitted, event "…" | not submitted: reason>. Fragments are in `issues/desk/<D>/`. Reply as in "Return".

## Rules

- Write no copy. Don't change any sentence a desk editor wrote, except the mechanical fixes below.
- **Never open a sent log whole.** Append rows; search with `grep`.
- Shared files (`logs/backlog.md`, `logs/epigraphs.md`): append only.
- Don't commit, push or deploy. Don't dispatch anyone.
- Two failed tries at a step → skip it and report it under `anomalies`.

## Steps

1. **Read**: `issues/desk/<D>/run-sheet.md`, every fragment, and the previous two issues **as a skeleton only**: frontmatter fields, wrappers, footer block. Copy structure, never sentences. (Notes like "full translation, nothing cut" copied forward from yesterday are exactly what this rule prevents.) Where the skeleton and `specs/*-side.md` disagree, the spec wins.
2. **Day side** `issues/<D>-day.md`: frontmatter (issue number = previous + 1; `title` and `subtitle` = "TBD", set at the final edit), then epigraph → Feature → Ideas → Craft → Human → Story → Screening → `#### Notes` (only the two kinds in the spec; editors' process notes never go here) → footer with placeholders `{{WALL_MIN}}` and `{{COST_LINE}}`.
3. **Night side** `issues/<D>-night.md`: frontmatter, cover image + caption + "~Y min this issue" (sum of the items' "~X min") → On This Day → World → AI → Paper → Launch → Reddit → GitHub → Podcast → Game → footer. A section the run sheet left empty gets the fixed empty-section line from `specs/night-side.md`, never a silent gap.
4. **Cover image**: collect it (your image script's collect step, waiting up to ~9 minutes). Success → frontmatter fields + image line + caption "<event> (<year>)" (no style name). Look at the image: if the requested style clearly didn't come out, record it as `style_requested`, not `style`. Failure → no image, keep the On This Day text; if it's still queued, report `image_timed_out: true`.
5. **Mechanical fixes**: one quote-mark style throughout (for Chinese: curly quotes → 「」 / 『』, except inside original-language titles, URLs and code). Replace mirror or redirect links with the original's stable URL where you can find it; `curl` every source link and report non-200s.
6. **Leave fragment tails out**: `<!-- write-back -->`, `<!-- production -->` and `Consultant notes` never enter an issue.
7. **Logs**: append each fragment's sent-log rows to `logs/sent-day.md` / `logs/sent-night.md` (format in `specs/logs.md`; shorten anything that doesn't fit), backlog rows to `logs/backlog.md`, the epigraph to `logs/epigraphs.md`.
8. **Production notes**: concatenate every fragment's `<!-- production -->` into `issues/desk/<D>/production.md`, one section per side.

## Return

A few lines, then:

```json
{
  "day_written": true,
  "night_written": true,
  "sent_rows": {"day": 6, "night": 17},
  "backlog_rows": 0,
  "epigraph_logged": true,
  "image": {"ok": true, "timed_out": false},
  "non_200_links": [],
  "anomalies": []
}
```

The managing editor will check all of this with `grep`, so report what is true.
