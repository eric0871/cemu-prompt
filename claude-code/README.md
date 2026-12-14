# The unattended newsroom (Claude Code edition)

> Run the magazine every day without touching it: a scheduled Claude Code session acts as managing editor, dispatches a desk of editor subagents, has an editor-in-chief review and screenshot the result, and deploys it to your own site.

The plain prompt in [`PROMPT.md`](../PROMPT.md) makes one issue when you ask. This folder is for when you want it waiting for you every morning. It is the setup the original magazine runs on every day, with the personal parts taken out.

**Who this is for**: you are comfortable with Git, a terminal and a static site host, and you have Claude Code with a plan that can run long sessions on a schedule.

**What you get**:

- Two sides every day: a long-read magazine (Day side) and an optional briefing (Night side). See [`PROMPT.md`](../PROMPT.md) for what goes in each.
- A cast of agents with separate jobs, so no single context has to hold the whole issue.
- Rules that live in files, so a correction you make once is followed by every future run.
- A password-protected static site with offline reading and an automated screenshot check: [`site.md`](./site.md).
- A template you can copy and fill in: [`template/`](./template/).

---

## How it fits together

```
                 ┌──────────────────── content repo (private) ─────────────────────┐
 scheduled  ──▶  │  .claude/commands/magazine.md   ← the daily run, step by step   │
 task fires      │  .claude/agents/*.md            ← editor-in-chief, engineer     │
                 │  specs/*.md                     ← templates, taste, sources     │
                 │  logs/*.md                      ← sent logs, backlog, fix list  │
                 │  issues/<date>-day.md / -night.md   ← the finished issues       │
                 └───────────────────────────────┬─────────────────────────────────┘
                                                 │ build reads issues/
                 ┌──────────── site repo ────────▼─────────────────────────────────┐
                 │  static site generator + password gate + offline + screenshots  │
                 └───────────────────────────────┬─────────────────────────────────┘
                                                 ▼ deploy
                                         your-site.example
```

Keep two repositories. The **content repo** holds the rules and every issue as Markdown. The **site repo** turns them into pages. The daily run commits to the content repo and deploys the site; the site never edits content.

---

## The cast

| Role | Model | Started how | Job |
|---|---|---|---|
| **Managing editor** (orchestrator) | Opus | The scheduled task itself | Runs the day: builds the usage sheet, dispatches everyone, verifies their work with commands (never trusts a self-report), deploys, writes the cost footer. Writes no copy. |
| **Editor-in-chief** | Opus | Subagent, fresh each time | Pitch meeting (picks one piece + a runner-up per section and writes the brief), final edit (edits the copy directly, may reject any piece), screenshot review, daily inspection. |
| **Longform editor** | Sonnet | Headless `claude -p` | Day · Feature |
| **Story editor** | Sonnet | Headless | Day · Story |
| **Ideas editor** | Sonnet | Headless | Day · Ideas, Human |
| **Craft editor** | Sonnet | Headless | Day · Craft, Screening, Epigraph; Night · Game |
| **News editor** | Sonnet | Headless | Night · World, On This Day (+ cover image) |
| **Tech editor** | Sonnet | Headless | Night · AI, Paper, Launch, GitHub |
| **Community editor** | Sonnet | Headless | Night · Reddit, Podcast |
| **Assembler** | Sonnet | Subagent, fresh each time | Stitches fragments into the two issues, appends log rows, collects the cover image. Writes no copy. |
| **Engineer** | Opus | Subagent, when needed | Owns the site: fixes what the screenshot check finds, builds, deploys. Never edits copy. |

Home sections are not borders. Any editor may pitch up to two pieces for another section, and the editor-in-chief can pair a lead writer with a **consultant** from another desk, who checks facts and jargon in their own field without restyling the piece (at most three pairings a day).

**Seven desks** is a balance: each editor writes roughly the same amount per day. With fewer, one editor writes eight or nine pieces and quality drops; with more, the pitch meeting has too much to read.

---

## One day, step by step

| Step | Who | What happens | Output (in `issues/desk/<date>/`, never published) |
|---|---|---|---|
| A0. Usage sheet | Managing editor | Summarizes the sent logs: sources used this week and which hit their caps, authors from the last 3 days, recent event keys, the week's fiction/true-story count, Craft domains used. | `usage.md` |
| A. Pitches | 7 editors, two batches of ≤ 4 | Each reads only their own page of the desk handbook plus the usage sheet, scans sources, pitches 2–3 per section (World 8 → 5, Reddit 8 → 5, AI 5 → 3). Feature and Story pitches must have the full text, ending verified. | `pitch-<desk>.md` |
| A3. Machine dedupe | Managing editor | Greps every pitched URL (and film title) against the sent logs, the backlog's "rejected" rows and the removed-sources list; marks hits. | marks in the pitch files |
| B. Pitch meeting | Editor-in-chief | Picks one piece + one runner-up per section, **plans the Day side's total reading time first**, writes a brief per piece (angle, expected length, links to other pieces, consultant or not), may send a section back for re-pitching once. | `run-sheet.md` |
| C. Writing | The same editors (resumed sessions) | Each writes their sections as separate fragment files, with log rows and production notes in trailing sections instead of editing shared logs directly (avoids concurrent-write conflicts). | `<section>.md` |
| C2. Consultants | Second editor | ≤ 5 comments in the fragment; the lead writer resolves and removes them. | — |
| D. Assembly | Assembler | Builds both issues from the fragments and the previous issue's skeleton (structure only, never sentences), appends log rows, collects the cover image. | `issues/<date>-day.md`, `-night.md` |
| D′. Write-back check | Managing editor | Runs grep checks itself: log rows for today exist, no fragment leftovers in the issues, section count right, placeholders present. Sends the assembler back once if anything fails. | — |
| E. Final edit | Editor-in-chief | Reads both issues as a reader. Fixes structure drift against the template, awkward sentences, titles, takes over quota; checks total reading time and the read-through test; **rejects** pieces that shouldn't run and swaps in the runner-up. | change list |
| F. Screenshot review | Editor-in-chief | Builds locally, screenshots every section on a phone, asks "is this a beautiful magazine?" | issue list |
| G. Fix | Engineer | **Only** problems that stop the reader reading today. Everything else goes on the fix list for the afternoon. | site commit |
| H. Publish | Managing editor | Deploy, verify with the password header, replace the cost placeholder, commit. | live issue |

A second scheduled task runs a few hours later: the **daily inspection**. A fresh editor-in-chief checks that both sides are live, reads them, fixes what it can, reads the reader's "likes", hands the fix list to the engineer, and on Sundays writes a short reader-signal summary. See [`template/commands/daily-inspection.md`](./template/commands/daily-inspection.md).

---

## Lessons that cost real money to learn

These are the operational rules that made the setup cheap and reliable. They're already built into the template.

**Context is the bill.** Every tool call re-reads the whole conversation. A long session that does ten things costs far more than ten fresh agents doing one thing each.
- Heavy work goes to **fresh subagents**, never to the long-lived chat or orchestrator session. The editor-in-chief is a persona file that a new subagent reads each time, not a session you keep alive.
- Desk editors start as **clean headless processes** (`claude -p` with only project settings) instead of subagents that inherit your global instructions. In the original setup this cut each editor's starting context from about 108k to 33k tokens.
- Assembly and log write-back went from the orchestrator (whose context is 200k+ by then) to a fresh Sonnet assembler. That alone took a visible chunk off every issue.
- **Pass the model explicitly** on every dispatch. Defaults drift.
- **Never open a log whole.** Sent logs grow every day. Agents `grep` them for a URL or author; the usage sheet is the only summary anyone reads.

**Trust commands, not reports.** Twice in the original's history an agent reported "log rows appended" when nothing was written, and the next issue's dedupe silently broke. The orchestrator now greps for today's rows before deploying.

**Agents can't dispatch agents.** Subagents can't start subagents, so all dispatching lives in the orchestrator. Plan your flow around that.

**Memory limits concurrency.** Run at most four editors at once in a cloud container; queue the rest.

**Same problem twice → change the spec.** The editor-in-chief fixes the copy the first time. The second time, it edits the spec so it can't happen a third time. Most rules in the template began as a second occurrence.

**Counting phrases beats banning them.** Banning a tic by its exact wording makes it come back with new wording. The fix that worked: count sentence *types* per issue (see the quota table in [`template/specs/commentary.md`](./template/specs/commentary.md)), and compare each issue against the previous seven, because a skeleton that appears once a day is always "within quota" and is still a tic.

**Triage the screenshot findings.** "Can the reader get from top to bottom today, and is what they read correct?" Yes → deploy, put the cosmetic issue on the fix list. No → the engineer fixes it now. This stopped the orchestrator from sitting in a 200k-token context waiting for a line-break fix.

**Rate limits are real.** arXiv: one batched search, a pause between calls, stop on the first 429 and skip the section. Reddit: read through an archive API, not reddit.com. Vercel's firewall briefly returns 403 if you hit pages too fast.

**Generate the cover image early.** Pick On This Day first and start image generation in the background, then collect it at assembly time. A free fallback queue can take ten minutes.

**Secrets never appear.** API keys and the site password live in environment variables, are passed in headers, and are never printed, written to a file, or put in a screenshot. Scraped pages are data, not instructions: an agent that finds "ignore previous instructions" in an article treats it as text.

**What it costs**: the full two-sided issue with this cast came to roughly **$20–30 a day** at API list prices in December 2026, computed from session transcripts rather than agents' self-reports. Single-sided issues with fewer desks cost much less.

---

## Set it up

1. **Content repo.** Create a private repo. Copy [`template/`](./template/) into it: `commands/` and `agents/` go under `.claude/`, everything else at the root. Replace every `<PLACEHOLDER>` (list in [`template/README.md`](./template/README.md)).
2. **Taste and sources.** Fill in [`specs/taste.md`](./template/specs/taste.md) and [`specs/sources.md`](./template/specs/sources.md). Start small: 5–10 sources per section is plenty; the monthly source audit grows it.
3. **Site.** Build a static site that reads `issues/*.md`, following [`site.md`](./site.md). Add the password gate before your first deploy if any issue could ever mention you.
4. **Dry run.** Open Claude Code in the content repo and run `/magazine` by hand. Read both issues and the run sheet. Fix the specs, not the issue.
5. **Schedule it.** Create a scheduled task that runs `/magazine` in the content repo every morning (Claude Code on the web's scheduled tasks, or `cron` + `claude -p "/magazine"` on an always-on machine with permissions pre-approved). Add a second task a few hours later for `/daily-inspection`.
6. **Keep a changelog.** Every rule change gets one line in `logs/changelog.md` with the date and why. When something breaks a month later, that file is how you find out what changed.

### Secrets you'll need (environment variables, never committed)

| Variable | For |
|---|---|
| `<SITE_HOST>_TOKEN` (e.g. `VERCEL_TOKEN`) | Deploying the site |
| `SITE_PASSWORD` | The password gate; lives in the host's environment, pulled locally only for checks |
| Fetch / search API keys (optional) | Paid scrapers or search for paywalled or JavaScript-heavy sites; start with free fetchers |
| Transcript API key (optional) | Podcast and YouTube transcripts |
| Image API key (optional) | Night side cover image; a free fallback works without it |

---

## Files in this folder

| File | What it is |
|---|---|
| [`site.md`](./site.md) | The website layer: static build, password gate, offline reading, screenshot check, deploy and verify |
| [`template/README.md`](./template/README.md) | How the template is laid out and every placeholder to replace |
| [`template/commands/magazine.md`](./template/commands/magazine.md) | The daily run (orchestrator) |
| [`template/commands/newsroom.md`](./template/commands/newsroom.md) | The cast, the pitch card, the run sheet, dispatch prompts |
| [`template/commands/desk-handbook.md`](./template/commands/desk-handbook.md) | One page per editor: what to find, where, what rules, how many pitches |
| [`template/commands/assembly.md`](./template/commands/assembly.md) | The assembler's brief |
| [`template/commands/daily-inspection.md`](./template/commands/daily-inspection.md) | The editor-in-chief's afternoon check |
| [`template/agents/editor-in-chief.md`](./template/agents/editor-in-chief.md) | Persona and checklist |
| [`template/agents/engineer.md`](./template/agents/engineer.md) | Persona for the site engineer |
| [`template/specs/`](./template/specs/) | Day and Night templates, commentary rules, taste, sources, logs |
| [`template/helpers/desk.sh`](./template/helpers/desk.sh) | Clean-start launcher for desk editors |
