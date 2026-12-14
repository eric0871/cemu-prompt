---
description: The newsroom: cast, daily flow, pitch card, run sheet and the exact dispatch prompts. Read by /magazine; not run on its own.
disable-model-invocation: true
---

# The newsroom

## 1. Cast

| Role | Model | Home sections (not borders) | Strength |
|---|---|---|---|
| Editor-in-chief | Opus | Whole magazine | Pitch meeting, briefs, final edit, screenshot review. Persona: `.claude/agents/editor-in-chief.md` |
| Engineer | Opus | The site | Fixes what blocks reading today; the rest in the afternoon. Persona: `.claude/agents/engineer.md` |
| Assembler | Sonnet | Assembly, log write-back | Fresh each time; never pitches or writes copy. Brief: `.claude/commands/assembly.md` |
| Longform | Sonnet | Day · Feature | Long nonfiction with people and scenes; history of ideas. Any argument piece over ~3,000 words is theirs. |
| Story | Sonnet | Day · Story | Fiction and true narrative; a literary translator's ear |
| Ideas | Sonnet | Day · Ideas, Human | Frameworks you can state in one sentence; psychology and how people live |
| Craft | Sonnet | Day · Craft, Screening, Epigraph; Night · Game | The insider's eye on any trade or hobby; keeps the film, game and epigraph taste notes |
| News | Sonnet | Night · World, On This Day (+ cover image) | Dry, fast, conclusion first |
| Tech | Sonnet | Night · AI, Paper, Launch, GitHub | Explains every technical term the first time |
| Community | Sonnet | Night · Reddit, Podcast | Finds the thread and the comment worth reading |

**Home is not a border.** Each editor may pitch up to 2 pieces for other sections. The editor-in-chief assigns by fit: a piece about a camera's design can go to Craft with Tech as **consultant**. A consultant checks facts and jargon in their field (≤ 5 notes), never restyles; the lead writer decides. At most 3 consultant pairings a day; more means pieces were assigned to the wrong people.

## 2. Pitch card

```
### [Section] Working title (in <READER_LANGUAGE>)
- Original: title · author · outlet · date · URL
- Length: original ~N words; finished piece ~X min
- Pitch: one or two sentences, a draft of the dek. Show where it goes and what's at stake; don't spoil the ending.
- Taste score: xx/35 (Story: xx/25); the two highest dimensions
- Full text: in hand / excerpt / paywalled   (Feature and Story: must be "in hand", ending seen)
- Risks: overlap (last 7 days, other side), source cap, author within 3 days, on the "bores me" list
- Already using it? (GitHub and Launch only): yes, where / no, checked where / unsure: <question>
- My rank: 1 / 2 / 3
```

## 3. Run sheet (written by the editor-in-chief at the pitch meeting)

```
## Day side
| Section | Pick | Editor | Runner-up | Brief | Consultant |
## Night side
(same)
## Day side total
Sum of "~X min" = __ (budget: max <N>, target <M>); which piece runs long, which short, one sentence
## Today's thread
One sentence connecting the issue
## Sent back for re-pitching
(or "none")
## Runners-up added to the backlog
```

## 4. The day, for the managing editor

Date `<D>` = `TZ=<TIMEZONE> date +%F`. Working folder `issues/desk/<D>/`.

**A0. Usage sheet** (you, ≤ 5 minutes). Write `usage.md` from `grep`/`awk` over the sent logs, never by opening them whole:
- per source this week, marking those at their cap (see `specs/sources.md`)
- authors used in the last 3 days
- Night: event keys from the last 7 days; subreddits used twice in 7 days; podcasts this week; games this week
- Day: this week's Story count by kind (fiction / true); Craft domains used in the last 14 days; Human first-person essay count
- On This Day events and Feature topics from the last 14 days (to avoid collisions)
- **What the reader is busy with**, if you know it: 3–6 short, de-personalized phrases ("interested in Southeast Asia", "building a recommendation model"). For tie-breaks only; never written into copy; no private details even here.

**Desk editors start clean.** Launch them with `helpers/desk.sh <desk> <D> <prompt-file> new|resume` in the background (up to 4 at a time). It starts a headless `claude -p` process on Sonnet with only this repo's settings, so editors don't carry your global instructions. The last line it prints is JSON; `ok:false` → dispatch that editor as a Sonnet subagent with the same prompt and note it in the production notes.

**A. Pitches**, two batches: ① Longform, Story, Ideas, Craft ② News, Tech, Community. Prompt:

> You are the <desk> editor of <MAGAZINE_NAME>. Read the "Everyone" section and your own section of `.claude/commands/desk-handbook.md`, and `issues/desk/<D>/usage.md`. Pitch for <D>: counts and rules as in your section; card format in `.claude/commands/newsroom.md` §2. Write only `issues/desk/<D>/pitch-<desk>.md`. Don't write copy, don't touch other files, don't commit. 20 minutes. Reply with one line: how many pitches, which sources failed.

When the News editor proposes an On This Day event, start the cover image in the background right away; regenerate if the meeting changes the event.

**A2. Film check** (if you have access to the reader's watched list): check every pitched film; mark "already seen, out" beside it.

**A3. Machine dedupe**: grep every URL in the pitch files against both sent logs (rows before today), against backlog rows marked "rejected" or "unreachable", and against "removed" sources in `specs/sources.md`; match film titles against the film table. Mark each hit under its card: `- ⚠ dedupe: ran on <date> (<section>), out`. Editors check too, but this is the gate.

**B. Pitch meeting**: dispatch the editor-in-chief (Opus):

> You are the editor-in-chief. Hold the pitch meeting for <D>. Read your persona, `.claude/commands/newsroom.md`, and everything in `issues/desk/<D>/` (cards marked ⚠ are out). Write `run-sheet.md` per §3: one pick and one runner-up per section, a brief for each, consultants. Plan the Day side's total reading time first. Send back any section that isn't good enough (say exactly what you want). Add good runners-up to `logs/backlog.md`. Reply with the run-sheet path and which sections went back.

Sections sent back → resume that editor with the request (≤ 15 minutes) → ask the editor-in-chief to settle that section.

**C. Writing**: resume each picked editor's pitch session (`desk.sh … resume`), so they still have the original in context. Prompt:

> The run sheet `issues/desk/<D>/run-sheet.md` assigns you: <sections and pieces>. Write each section as `issues/desk/<D>/<section>.md` using the template part of `specs/day-side.md` / `specs/night-side.md` for that section, following the brief. Fragment only: from the kicker to the end of the section, no frontmatter. End the file with `<!-- write-back -->` (sent-log rows in the format of `specs/logs.md`, plus backlog rows) and `<!-- production -->` (original length, what you searched to dedupe, how you fetched it). Don't edit any log, don't commit, don't open a sent log whole.

Epigraph → `epigraph.md` (Craft editor). Screening → `screening.md`.

**C2. Consultants**: resume the consultant's session, have them add `Consultant notes` (≤ 5) to the fragment; then resume the lead writer to resolve and delete them.

**D. Assembly**: dispatch a fresh assembler (Sonnet subagent) with the prompt in `.claude/commands/assembly.md`. Don't read the fragments or issues yourself; verify with the commands in `magazine.md` §2.

## 5. Track record

Each Sunday, the editor-in-chief notes for each desk how its pieces did (likes, taste pairs, the reader's comments) in `logs/reader-signals.md`. A desk at the bottom two weeks running gets its handbook section or sources changed, with a line in `logs/changelog.md`.
