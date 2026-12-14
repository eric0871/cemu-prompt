# Logs: formats

All logs are Markdown tables, **append-only**, newest at the bottom. Nobody opens a sent log whole: search with `grep`, append with `>>` or a small script that validates the row first.

Keep only what deduplication and counting need. Summaries, word counts, fetch paths and "what I searched" go in `issues/desk/<date>/production.md`, never in a log.

## logs/sent-day.md

```
| Date | Issue · Section | Source | Author | Title (original, ≤ 60 chars) | URL | Archive? | Tags |
|---|---|---|---|---|---|---|---|
| 2026-12-05 | 41 Feature | Outlet | Jane Doe | The Original Title | https://… | No | |
| 2026-12-05 | 41 Story | Outlet | John Roe | Another Title | https://… | No | fiction (SF) |
| 2026-12-05 | 41 Human | Outlet | A. Writer | Title | https://… | No | first-person essay |
| 2026-12-05 | 41 Craft | Outlet | B. Writer | Title | https://… | Yes | domain: bookbinding |
```

Tags are the only extra: Story `fiction` / `fiction (genre)` / `true story`; Human `first-person essay` / `framework` / `research`; Craft `domain: <one word>`; a second URL as `see also <URL>`.

A second table in the same file, for Screening:

```
## Films
| Date | Title (+ original) | Year | Director | Issue |
```

## logs/epigraphs.md

```
| Date | Line (≤ 60 chars) | Speaker / author | Work (year) | Issue |
```

Grep it before pitching an epigraph: a line never runs twice.

## logs/sent-night.md

```
| Date | Section | Source | Author | Key + short title (≤ 60 chars) | URL |
|---|---|---|---|---|---|
| 2026-12-05 | world | Outlet | Reporter | [ek:acme-ceo-resigns-2026q4] Acme CEO resigns | https://… |
| 2026-12-05 | game | Outlet | Reviewer | [gk:game-slug] Game Name; review; mid-size | https://… |
| 2026-12-05 | podcast | Show | Host | Episode title; field: economics | https://… |
| 2026-12-05 | paper | arXiv | First author | 2612.01234 Title | https://arxiv.org/abs/2612.01234 |
| 2026-12-05 | github | GitHub | owner | owner/repo | https://github.com/owner/repo |
| 2026-12-05 | history | — | — | 1952 London smog | — |
```

World rows **must** start with `[ek:…]`; Game rows with `[gk:…]` plus type (review / demo / first look / update) and size (major / mid-size / indie).

## logs/backlog.md

```
| First seen | Section | Title | URL | Status | Reason |
|---|---|---|---|---|---|
| 2026-12-05 | Craft | … | https://… | candidate | lost to a stronger piece; good for a slow week |
| 2026-12-05 | Feature | … | https://… | unreachable | paywall |
| 2026-12-05 | Ideas | … | https://… | rejected | final edit: framework doesn't survive a one-line summary |
| 2026-12-01 | Human | … | https://… | used 2026-12-05 | |
```

Statuses: `candidate`, `unreachable`, `rejected`, `used <date>`. The pitch dedupe also checks `unreachable` and `rejected` rows.

## logs/fix-list.md

```
| Logged | Issue · page · section (screen width) | What it looks like (one sentence) | Seen in | Status |
|---|---|---|---|---|
| 2026-12-05 | 12-05 night · World #2 (390) | Source line wraps to three lines | night-section-1.png | open |
```

Statuses: `open`, `fixed <date> (site <commit>)`, `won't fix: <reason>`.

## logs/reader-signals.md

```
| Date | What the reader did | Which piece | Suggests |
|---|---|---|---|
| 2026-12-05 | liked | Day · Craft "…" | archive craft pieces land |
| 2026-12-06 | taste pair: picked A over B | A: … / B: … | prefers narrative to argument in Human |
```

Plus a weekly "desk track record" section written on Sundays.

## logs/changelog.md

Newest at the top. One entry per rule change:

```
## 2026-12-05 · Night · source lines capped at two phone lines
Why: World source lines had grown to three lines with "checked against" chains. Reader's decision: yes / no.
Changed: specs/night-side.md §4, editor-in-chief checklist.
```
