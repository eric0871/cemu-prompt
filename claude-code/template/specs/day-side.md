# Day side: the magazine

Five pieces, an epigraph and a film. Slow reading. The reader treats each issue as the endpoint: they won't open the originals, so every piece must stand in for its source.

## 1. Length: serve the content, not a word count

- **Total budget**: the whole Day side (epigraph to Screening) ≤ `<MAX_MIN>` minutes, target ~`<TARGET_MIN>`. Total = sum of every piece's "~X min" (≈ 400 CJK characters or ≈ 230 English words per minute; round; minimum 1).
- The pitch meeting plans the total **first**, then decides which piece runs long. Over budget → shorten the middle three, or choose a shorter Feature or Story candidate. **The Feature translation and the Story are never cut.**
- Small parts are guidelines, not caps: author bio ≤ ~15 characters / 4 words; "Why this one" ≤ ~60 characters / 25 words; "Why you" ≤ ~120 characters / 50 words; Day titles ≤ ~16 characters / 8 words; epigraph fits on one cover line.

## 2. Sections

| Kicker | What qualifies | Treatment |
|---|---|---|
| **Feature** | Long, dense nonfiction with people and scenes, or a history of ideas; a narrative arc. ≤ 14 days old, fall back to 90. | Full translation, trimming only filler, **85–110%** of the original. Keep every fact, number, quote, example and argument step. |
| **Ideas** | A framework stateable in one sentence. If you can't state it, skip the piece. | Proxy read (§3) + commentary |
| **Craft** | The insider knowledge of any trade, hobby or discipline; domain is not the criterion. **Three questions**: (1) genuinely surprising (required); (2) one concrete retellable fact or story; (3) the lesson transfers. Pass (1) and one more. Same domain ≤ 1/week, ≤ 2 in 14 days. Not: news briefs, pure technical procedures, gear guides, nostalgia. Archive pieces welcome (mark "Archive · first published YYYY-MM"). | Proxy read + commentary; tell the retellable story in full |
| **Human** | Psychology, relationships, how people live. First-person essay > framework > research summary. Aim for several first-person essays a week. | Proxy read + commentary |
| **Story** | Fiction or true narrative, complete, ending verified. Not: novel excerpts, half-published serials, plotless lyrical prose (→ Human), argument pieces (→ Feature/Ideas), book reviews. Per week ≥ 2 of each kind; never the same kind 3 days running; genre ≤ 3/week; same source ≤ 2/week; same author once per 30 days. Pick the Story **before** the Feature. | **Complete translation, unabridged**: dialogue, repetition and digressions are the author's craft. Keep the narrator's voice and rhythm. No explanatory brackets inside fiction; notes go in "Translator's notes" at the end. Section breaks: a single "＊" line. Build a name glossary for anything long. |
| **Screening** | One film, chosen by `specs/taste.md` film notes first; echoing another piece only breaks ties. Recent-ish, ≤ 3 hours. Check the reader hasn't seen it. | 50–300 words **grounded in real reviews** (search, read one or two good ones, quote briefly, cite). Minor spoilers OK. "Why you": this film's own reasons (a scene, an actor, a structure) + an honest risk. Don't recite the taste file. |
| **Epigraph** | One line from a specific work; per `specs/taste.md` epigraph notes. Grep `logs/epigraphs.md` first; never reuse. Avoid the cliché library (`PROMPT.md` Step 6). | Quote (+ original if translated) — speaker / author, *Work* (year). Only these three things. |

**Selection filters (all sections)**
- **Weak piece? Swap it.** If you're about to write "not much new", "buying guide", "promo at the end", "no further details", the piece shouldn't run. Runner-up or backlog; nothing → leave the slot empty with a one-line reason in Notes.
- **Complete**: no excerpt as Feature unless the half you have stands on its own; Story always complete.
- **Title matches delivery**: only the first half? Title the first half and say what's missing.
- **Dedupe**: URL never twice; author once in 3 days; same angle once in 7 days.
- **Balance**: not five pieces on one subject; at least one the reader will want to argue with.

## 3. Proxy read (Ideas, Craft, Human)

- **Main line first**: the original's 2–4 core argument chains, each complete as claim → reason → evidence.
- **Cut branches, not logic**: drop side examples, repeated arguments, scene-setting; everything kept has its cause and effect.
- **Paragraphs connect**: each opens from the last. No bare labels ("the three stages", then just three names). No dangling referents ("he tried a new treatment": who, which?).
- **Read-through test** (the final edit runs it): restate the main line in three sentences, name one retellable fact. Fail → rewrite.
- **Draft it this way first.** Writing long and compressing later is the single biggest cost in the pipeline.
- Default 5–8 minutes; longer if the run sheet says so.

Never: "key takeaways 1/2/3", "why you should read it", "read the original for more" (preview mode), or paragraph-by-paragraph paraphrase (dump mode).

## 4. Titles

1. **Accuracy first**: keep the original's logic. "X, but Y" must not become "X and Y".
2. Magazine feel: a cover line, not a comment on the article.
3. Brevity (~16 CJK characters / ~8 words), yielding to accuracy.
4. Keep the rhetorical shape (question, metaphor).

The original title goes underneath in `original-title`.

**Issue name**: 3–6 CJK characters / 2–5 words hinting at today's thread without naming any piece. Rotate patterns (single image / "the ___ of ___" / fragment / short verb phrase / allusion); the same pattern at most twice in 7 days, never two days running. Check the last seven names first. **Subtitle**: one line stringing the five pieces as images.

## 5. Template

Markdown with a few HTML wrappers the site parses. Labels in `<READER_LANGUAGE>`. Every field appears in every issue.

```markdown
---
type: day
date: YYYY-MM-DD
issue: N
title: <issue name>
subtitle: <one line of images>
---

<div class="epigraph">

> <quote in the reader's language>
>
> <original, if translated>

— <speaker / author>, *<Work>* (<year>)

</div>

---

<div class="kicker">Feature</div>

## <Title>

<div class="original-title"><Original title, one line></div>

<div class="meta">

<Author (short bio)> · *<Outlet>* · YYYY-MM-DD · [original](<URL>) · ~X min

*Why this one* — <one specific sentence>

</div>

<full translation>

<div class="take">
<span class="label">Commentary</span>

<2–4 sentences per specs/commentary.md>
</div>

---

<div class="kicker">Ideas</div>

## <Title>

<div class="original-title">…</div>

<div class="meta">

<Author> · *<Outlet>* · YYYY-MM-DD · [original](<URL>) · ~X min

*The framework in one line* — <one sentence>

</div>

<proxy read>

<div class="take">…</div>

---

<div class="kicker">Craft</div>
(same as Ideas, without the framework line)

---

<div class="kicker">Human</div>
(same)

---

<div class="kicker">Story</div>

## <Title>

<div class="original-title">…</div>

<div class="meta">

<Fiction | True story> · <Author (short bio)> · *<Outlet>* · YYYY-MM-DD · [original](<URL>) · ~X min

*Why this one* — <what it gives; where it's heading and what's at stake; no spoilers>

</div>

<complete translation; "＊" alone on a line between sections>

**Translator's notes** (omit if none)
1. <one sentence>

<div class="take">
<span class="label">Commentary</span>

<may discuss the ending>
</div>

---

<div class="kicker">Screening</div>

## <Title> <Original title> (<Director>, <year>)

<50–300 words, grounded in cited reviews>

<div class="take">
<span class="label">Why you</span>

<this film's own reasons + an honest risk>
</div>

---

#### Notes

(Omit when empty. Only: something missing or changed in an original that the reader needs to know; at most one runner-up worth mentioning. Never process: no word counts, fetch notes, "full translation, nothing cut".)

---

<div class="footer">

{{WALL_MIN}} min · {{COST_LINE}}

</div>
```

**Formatting**: no h1 in the body (the site renders the masthead). No emoji. One quote-mark style. Space between CJK and Latin text. Foreign names in both scripts on first mention. Translator's and editor's asides never appear inside a translated body; if the reader needs one, it goes in Translator's notes, written for the reader.
