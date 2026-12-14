# Personal Daily Magazine

> An AI-edited daily magazine with exactly one reader: you. Long reads translated in full, ideas condensed without losing the argument, and an optional briefing for the news.

This is the open-sourced recipe behind **侧目 (cemu)**, a personal daily magazine co-edited with Claude since May 2026. The first version of this repo was one prompt. Seven months and more than two hundred issues later, it's two things:

| | What it is | You need | Effort |
|---|---|---|---|
| **[`PROMPT.md`](./PROMPT.md)** | One prompt for any AI. It interviews you, then makes an issue whenever you ask. | Any capable chat AI (better with web access) | 5 minutes |
| **[`claude-code/`](./claude-code/README.md)** | An unattended newsroom: a scheduled Claude Code run with a desk of editor agents, an editor-in-chief who reviews and screenshots every issue, and your own password-protected site. | Claude Code, Git, a static host | An afternoon, then it runs itself |

## What an issue looks like

**Day side**, the magazine: an epigraph and five pieces (Feature, Ideas, Craft, Human, Story) plus a film pick.

<p>
  <img src="docs/screenshots/day-side-phone.png" alt="Day side cover on a phone: vertical issue name, epigraph, subtitle and the table of contents with reading times" width="260">
  <img src="docs/screenshots/day-side-desktop.png" alt="Day side cover on a desktop: issue name, epigraph, subtitle and the full table of contents" width="560">
</p>

**Night side**, the optional briefing: On This Day with a generated cover image, then World, AI, Paper, Launch, Reddit, GitHub, Podcast and Game.

<p>
  <img src="docs/screenshots/night-side-phone.png" alt="Night side cover on a phone: generated image of the 1952 London smog, the year in large type, and a one-line summary of the news" width="260">
  <img src="docs/screenshots/night-side-desktop.png" alt="Night side cover on a desktop: wide cover image, the year, the news summary and the first World headline" width="560">
</p>

*Issues from December 2026, in Chinese. The live site is password-protected because it's made for one reader; these screenshots are the only public view of it.*

## What makes it different from a news digest

- **It's the endpoint, not a list of links.** The reader isn't expected to click through. Long reads and stories are translated in full; idea pieces are condensed to their argument chains (claim → reason → evidence), not to bullet points.
- **Length serves the content.** No word limits per piece; one reading-time budget for the whole issue (default ≤ 60 minutes, aiming for 45).
- **Commentary with rules.** Each piece ends with a short take: content in the first sentence, one idea, analogies that name the shared mechanism. Sentence skeletons are counted per issue and compared across the last week so tics don't creep in.
- **Editorial house rules learned the hard way.** Primary sources only. A piece the editor would call "weak" gets swapped, not excused. Titles match what's actually delivered. Source lines stay within two lines on a phone. The editing process never shows up in the copy. Dates and names never break across lines. Look at the rendered issue before publishing and ask whether it's *beautiful*, not just whether it's broken.
- **It learns your taste.** An onboarding interview, then one question after each issue (sometimes a quick "which of these two would you rather read?").

## Quick start (the prompt)

1. **Copy** [`PROMPT.md`](./PROMPT.md) (the whole file).
2. **Paste it** into your AI:
   - **Claude**: project instructions, or your first message
   - **ChatGPT**: a custom GPT's instructions, or your first message
   - **Gemini**: a Gem's instructions
   - **Others**: the first message of a new chat
3. **Answer the onboarding questions** (three short rounds). Say whether you want the Night side briefing and which sections.
4. **Save the Reader Profile** it gives you (paste it back next time if your AI has no memory).
5. **Say "today's issue"** whenever you want one.

## Going unattended (Claude Code)

If you want the issue waiting for you every morning, on your own site, without asking, read [`claude-code/README.md`](./claude-code/README.md). It covers:

- **The cast**: a managing editor that only dispatches and verifies; seven desk editors on Sonnet (Longform, Story, Ideas, Craft, News, Tech, Community); an editor-in-chief on Opus who runs the pitch meeting, does the final edit with the power to reject pieces, and reviews screenshots; an assembler; an engineer who owns the site.
- **The daily flow**: usage sheet → pitches → machine dedupe → pitch meeting → writing → assembly → write-back checks → final edit → screenshot review → deploy → cost footer, plus an afternoon inspection.
- **The website layer** ([`claude-code/site.md`](./claude-code/site.md)): static site, a whole-site password gate (working middleware included), offline reading, and an automated screenshot check.
- **A template** ([`claude-code/template/`](./claude-code/template/)) with every personal detail replaced by placeholders: commands, agent personas, specs for both sides, commentary rules, a taste file and source registry for you to fill in.
- **Cost**: roughly $20–30 per two-sided issue at API list prices (December 2026); much less for the Day side alone.

## Customizing

Everything is plain Markdown.

- Rename sections; drop the Night side or keep only the sections you like.
- Change the reading-time budget.
- Add your own phrases to the commentary blacklist and your own clichés to the epigraph list.
- In the Claude Code version, fill in `specs/taste.md` and `specs/sources.md`; the daily inspection keeps them up to date from what you like.

## FAQ

**Does it need web search?**
Much better with it: the editor reads originals in full and checks facts. Without it, paste links and the AI works from those.

**Will it remember me?**
Depends on the AI. With memory, yes. Without, paste the Reader Profile at the start of each session.

**Can I share issues?**
Yes. Commentary only ever connects to your public interests, never to anything private you've told the AI, so issues are safe to forward.

**What model works best?**
A frontier model for the prompt version, since it has to hold the profile, read long sources and translate well. In the Claude Code version, desk editors run on Sonnet and the editor-in-chief on Opus.

**Why open-source it?**
Friends kept asking how to get one.

## What's not in here

- No source list and no taste profile: those are yours to fill in.
- Nothing about the original reader: no personal details, no reading data, no private site address.

## License

[MIT](./LICENSE). Fork it, change it, share it.

## Acknowledgments

Built with [Claude](https://claude.com) (Anthropic). Issues, PRs and your own magazines are welcome.
