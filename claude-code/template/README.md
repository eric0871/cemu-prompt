# Template: content repo for an unattended daily magazine

Copy this folder into a new private repository and replace the placeholders. Everything here is generic. Your taste, your sources and your reader's preferences go into the `specs/` files you fill in.

## Layout after copying

```
your-magazine/                      ← content repo (private)
├── CLAUDE.md                       ← house rules every session loads
├── .claude/
│   ├── commands/
│   │   ├── magazine.md             ← /magazine: the daily run (copy from commands/)
│   │   ├── newsroom.md             ← cast, pitch card, run sheet, dispatch prompts
│   │   ├── desk-handbook.md        ← one page per desk editor
│   │   ├── assembly.md             ← the assembler's brief
│   │   └── daily-inspection.md     ← /daily-inspection: afternoon check
│   └── agents/
│       ├── editor-in-chief.md
│       └── engineer.md
├── specs/
│   ├── day-side.md                 ← Day side rules + Markdown template
│   ├── night-side.md               ← Night side rules + Markdown template
│   ├── commentary.md               ← how to write takes; skeleton quotas
│   ├── taste.md                    ← YOU fill this in: what the reader likes
│   ├── sources.md                  ← YOU fill this in: where to look, per section
│   └── logs.md                     ← formats for the sent logs and backlog
├── helpers/
│   └── desk.sh                     ← clean-start launcher for desk editors
├── logs/                           ← created on first run
│   ├── sent-day.md  sent-night.md  backlog.md  epigraphs.md
│   ├── fix-list.md  reader-signals.md  changelog.md
└── issues/
    ├── 2026-12-05-day.md  2026-12-05-night.md
    └── desk/2026-12-05/            ← usage sheet, pitches, run sheet, fragments, production notes
```

`issues/desk/` is working material and is never published. The site build reads only `issues/*-day.md` and `issues/*-night.md`.

## Placeholders

| Placeholder | Replace with | Example |
|---|---|---|
| `<MAGAZINE_NAME>` | Your magazine's name | *The Margin* |
| `<READER_LANGUAGE>` | The language issues are written in | English |
| `<TIMEZONE>` | IANA zone that decides "today" | `America/New_York` |
| `<PUBLISH_TIME>` | When the scheduled run starts | 07:00 |
| `<CONTENT_ROOT>` | Absolute path of this repo in the run environment | `/home/user/your-magazine` |
| `<SITE_REPO>` | Absolute path of the site repo | `/home/user/your-magazine-site` |
| `<SITE_URL>` | Your deployed site | `https://your-site.example` |
| `<BRANCH>` | Branch the run commits to | `main` |
| `<MAX_MIN>` / `<TARGET_MIN>` | Day side reading-time budget | 60 / 45 |
| `<WORLD_CAP>` | Length cap per World item | 300 words |
| `<REGION>` | A region the World section always covers | your home country |
| `<COST_ALERT>` | Daily cost that triggers a warning | $30 |
| `<YOUR_…>` | Lists you fill in (hard skips, banned phrases, taste dimensions) | — |

`grep -rn '<[A-Z_]*>' .` after copying shows anything you missed.

## What the commands expect from your site repo

- `CONTENT_ROOT=<CONTENT_ROOT> npm run build` builds every issue in `issues/` into a static site.
- `node scripts/shoot.mjs --date <D>` serves the build locally and writes per-section phone screenshots plus a ⚠ report ([`../site.md`](../site.md) §5 describes what it should check; a minimal starting point is the `shoot.cjs` there).
- A deploy command and a way to read `SITE_PASSWORD` for post-deploy checks without printing it.

Different names are fine; change them in `commands/magazine.md` and `agents/engineer.md`.

## Before the first run

1. Fill in `specs/taste.md` (at least the "Pulls me in / Bores me" lines and three anchors per row) and `specs/sources.md` (5–10 sources per section is plenty).
2. Decide which Night side sections you want. Delete the others from `specs/night-side.md`, the desk handbook and the newsroom cast. Fewer sections can mean fewer desks: merge Tech and Community into one desk if you only keep AI and Reddit, for example.
3. Set up the site ([`../site.md`](../site.md)).
4. Run `/magazine` by hand once, read everything in `issues/desk/<date>/`, and correct the **specs**, not the issue.
5. Schedule `/magazine` daily at `<PUBLISH_TIME>` and `/daily-inspection` a few hours later.

## Adjusting the cast

The newsroom is sized for both sides with all sections. If you run the Day side only, three desks (Longform + Story, Ideas, Craft) and the editor-in-chief are enough; drop the Night steps from `magazine.md`. Every rule that mentions a section you removed can go.
