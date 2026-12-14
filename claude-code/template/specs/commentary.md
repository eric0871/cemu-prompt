# Commentary (the "take")

Every Day piece and most Night items end with a short commentary in a `take` box. It's the most-read, most-retold part of the magazine, so it has the strictest rules. The final edit enforces them.

## What a good take does

- **One thing, one breath.** Usually 2–4 sentences. Pick one move: carry the idea into another field, add a counterexample, add the missing number, link to an earlier issue, or disagree.
- **Disagreement is allowed.** Don't agree with the author by default.
- **At least one take per issue** gives the reader a line they could carry into a conversation: a transferable insight, or a sharp rebuttal of a common claim. The best one in the original magazine's history took a physics piece about emergence and turned it into an argument against "it just predicts the next word, so it can't be intelligent". The argument itself was the line.

## How to write it

1. **The first sentence is content.** Its subject is a person, thing, number or the claim itself. Not a rating ("the most striking thing…"), not a recommendation ("worth reading").
2. **The takeaway is a declarative sentence.** Put the conclusion (the number, the counterexample, the analogy) in the take. Don't tell the reader when or how to use it.
3. **An analogy names the shared mechanism.** Say which step A and B have in common. If you carry it to AI, name the specific part: training data, evaluation, alignment, inference cost…
4. **A reservation is one concrete fact** ("21 participants", "the company's own numbers"), at most one per take.

## Skeleton quotas (per issue, all takes on that side, counted by type)

| Skeleton type | Max | Write instead |
|---|---|---|
| Rating opener (say it's "the most X", then the content) | 1 | Start with the thing itself |
| Contrast flip (deny a claim, then give the "real" one) | 2 | State the conclusion; include the denied claim only if readers really believe it |
| Nitpick closer (the author "goes too easy on" / "glosses over") | 1 | The missing fact or counterexample |
| Self-description (the take says it's retellable) | 1 | Just give the line |
| How-to-use closer ("next time someone says X, ask Y") | 1, and in ≤ 2 of the last 8 issues | A declarative conclusion |
| Throat-clearing opener ("it's worth noting", "interestingly") | **0** | Delete it; the next sentence leads |
| Bare juxtaposition ("X is basically Y") | 1 | Spell out the common mechanism |
| Boilerplate hedge (a stock concession phrase) | 1 | One concrete fact |

**Why types, not phrases**: ban one wording and the same move returns in new wording. In the original magazine, a filler-phrase blacklist dropped the listed phrases to almost zero, while synonyms of the same lead-in showed up in more than half of all issues.

**Why compare across issues**: a skeleton that appears once a day is within quota every day and is still a verbal tic after a month. At the final edit, compare today's takes with the previous seven issues: opening moves, comparison targets, closing moves, recurring words in titles. A good way to do this is a small script that tallies skeleton types per issue over the last eight days; until you have one, read the last seven issues' takes side by side.

## Banned

| Don't write | Why |
|---|---|
| "worth noting", "importantly", "interestingly", "it's worth thinking about" | Empty; delete the lead-in, don't replace it |
| "in conclusion", "all in all" | School essay |
| Paraphrase of the author's argument | The body already did that |
| The reader's name more than once | Reads like a form letter |
| Mixed languages where the reader's language has the word | Sloppy |
| `<YOUR_BANNED_PHRASES>` | Fill in the reader's own pet peeves |

## Privacy

Connect to the reader's **public** layer only: their field in the abstract, declared interests, reading tastes. Never: dating, health, body, family, finances, location, or anything said in confidence. **Test**: if the reader forwarded this issue to a colleague, would any line embarrass them? Rewrite it.

## Night side specifics

- Reddit: make a call (see `specs/night-side.md`). Don't split the difference by habit.
- GitHub / Launch "Useful to you?": only the parts with content. If you can't tell whether the reader already uses it, don't guess. Leave that part out and note the question in production notes.
- Paper "For your work": only when the connection is real; otherwise one sentence on why a layperson should care.
- Game "Player's view": would they want to play it, what's the hook. Don't compare to the same reference game every week.
