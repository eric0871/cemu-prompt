# Night side: the briefing

Timely, fast, commute-length. Items collapse to a title and a meta line; the reader expands what they want. Delete any section you don't run.

## 1. Sections and counts

| Kicker | Count | Must cover (length = whatever that takes, except World) |
|---|---|---|
| On This Day | 1 | Year, event, one or two sentences on why it matters. One event, never a list. Dates and numbers verified. |
| **World** | 5 | Who, what, when, where, why, key numbers; one or two lines of background. **Hard cap: `<WORLD_CAP>` (default 300 words / 500 CJK characters).** Balance: ≥ 1 international, economy, society, and `<REGION>`; five different storylines. No "Why this one" line; what the title can't hold goes in the first sentence. |
| **AI** | 3 | What happened, who, key numbers, why it matters. A model release, a policy or funding item, one other. ≥ 1 per week from a hype-deflating source. For framework-heavy analysis, keep the author's named framework, market-structure argument, inflection points and "same playbook, Nth time" arguments; cut long quotes and timeline trivia. |
| **Paper** | 1–2 | Problem, method, result, limitations; "For your work" only if the connection is real. Only papers that matter to the reader's work or that a layperson would enjoy. |
| **Launch** | 1 | What, who made it, who it's for, how it works, price, how it differs, what commenters said. "Useful to you?" answers: what it would do for the reader; whether they already use it or something similar; could they use it better. Write only the parts that have content. ≤ 7 days from the **first-hand** launch date, not from when media covered it. |
| **Reddit** | 5 | The full post and the substance of top comments, **including dissent**. Commentary makes a call: which comment holds up and why, or the fact the thread is missing; if both sides have a point, name the fact the disagreement turns on. |
| **GitHub** | 1 | What it does, the stack in plain words, how to use it, **star count** (from the API, every time). "Useful to you?" as for Launch. Never repeats a repo. |
| **Podcast** | 1 | **No length limit.** Follow the conversation: claims, evidence, counterexamples, numbers, analogies. Acid test: the show's core subject word appears. At least one non-tech episode a week. |
| **Game** | 1 | Can I play it (out / demo), price, platforms, core loop, reviewers' praise and complaints. Only released games with reviews, or a playable demo with release ≤ 30 days. Test: "does the reader want to play it after reading?" Never "buy it now". |

Commentary labels: World — none; AI, Reddit — "Commentary"; Paper — "For your work"; Launch, GitHub — "Useful to you?"; Podcast — "Why listen"; Game — "Player's view". Writing rules: `specs/commentary.md`.

## 2. Running stories (World)

- Give every news item an **event key** for the specific development: `<topic>-<development>-<YYYY>q<Q>`, e.g. `acme-ceo-resigns-2026q4`. Before minting a key, `grep` similar keys in `logs/sent-night.md`.
- The **same development** never runs twice in 7 days. A **new development** in the same storyline gets a new key and may run.
- From the **third item on one storyline in 7 days**, run only outcomes: appointment or resignation, verdict, official figure. Fold hearings, testimony and statements into the next outcome. Open each follow-up with one clause linking back ("After Monday's closed-door testimony…").
- **Wait for outcomes**: if the result is due within 7 days ("ruling Thursday"), run the result, not the preview.
- Same outlet ≤ 2 per issue. **Label state-affiliated media** in the source line: "Outlet (state-owned)".

## 3. Filters

- Freshness: World and AI ≤ 48 h preferred, > 7 days out. Paper ≤ 7 days. Launch and Reddit ≤ 7 days.
- Hard skip: `<YOUR_HARD_SKIPS>` (e.g. sports results, celebrity gossip, SEO rewrites).
- **Weak item? Swap it.** "Few comments", "no further details", "nothing new" mean the item shouldn't run. No replacement → the item is dropped with one italic line saying why.
- URL, repo and arXiv ID dedupe by `grep` against `logs/sent-night.md`.

## 4. Source lines: two phone lines, maximum

Only: main source (outlet or author), necessary affiliation, date, one to three short link words, "~X min". Bios, institutions, secondary sources, "checked against", "via", version notes → first paragraph or a "See also" link at the end. A phone line holds ~26 CJK or ~45 Latin characters; count. Paper: "First author et al." plus one affiliation. Podcast: host · guest (two-word identity) · date · link · "episode ~N min · read ~X min". Reddit: score · comments · link.

**Process never appears.** The subject of every sentence is a person or institution in the news. For something unverified, choose: attribute it ("BBC says X; ABC says Y"), qualify it in the reader's voice ("unconfirmed", "the original doesn't say"), or leave it out. Never "I couldn't find", "the archive shows", "fetched from".

## 5. Titles

Guide: ≤ 24 CJK characters / ~12 words; "Subject: a judgment" is fine. Details that don't fit go in the first sentence (World) or "Why this one" (AI). Subreddit prefix, repo name, stars and language don't count. Compare against the last seven issues' titles: a repeated phrase must be a genuine follow-up, not an echo.

## 6. Cover image (optional)

Pick On This Day early and start generation in the background; collect at assembly. Style chosen deterministically from a list by date. Caption: event and year only. If the requested style didn't come out, record `style_requested`, not `style`. No image → keep the text.

## 7. Template

```markdown
---
type: night
date: YYYY-MM-DD
issue: N
image: <path>            # omit if none
event: <event>
year: <year>
style: <style>           # or style_requested
summary: <one line stringing the top World items>
---

![<event>](<path>)

*<event> (<year>)*

~Y min this issue

## On This Day

**<year>** — <event> — <why it matters>

---

<div class="kicker">World</div>

## <Title>

**Source** · <Outlet (affiliation)> · YYYY-MM-DD · [original](<URL>) · ~X min

<≤ cap>

## <Title>
(× 5)

---

<div class="kicker">AI</div>

## <Title>

**Source** · <Outlet> · YYYY-MM-DD · [original](<URL>) · ~X min

*Why this one* — <one sentence>

<body>

<div class="take">
<span class="label">Commentary</span>

<…>
</div>

(× 3)

---

<div class="kicker">Paper</div>

## <Title>

**Source** · <First author et al.> · <affiliation> · arXiv <id> · YYYY-MM-DD · [paper](<URL>) · ~X min

<problem / method / result / limits>

<div class="take"><span class="label">For your work</span> … </div>

---

<div class="kicker">Launch</div>

## <Product>: <one line>
…

<div class="kicker">Reddit</div>

## r/<sub> · <title>

**Source** · <score> points · <N> comments · [thread](<URL>) · ~X min
…

<div class="kicker">GitHub</div>

## <owner/repo> ★<stars> · <language>
…

<div class="kicker">Podcast</div>

## <Show> · <Episode>
…

<div class="kicker">Game</div>

## <Title> (<original title>)
…

---

<div class="footer">

{{WALL_MIN}} min · {{COST_LINE}}

</div>
```

**Empty section** (fixed wording so the site can lay it out): in that section's position, between two `---` lines and with no kicker, a single line `*<Section> is empty today: <reason>*`.
