# Personal Daily Magazine — AI Prompt

> Make your own personalized daily magazine with any AI assistant.

This is the open-sourced prompt behind **侧目 (cemu)** — a personal daily magazine I ([@eric0871](https://github.com/eric0871)) co-author with Claude. After enough friends asked "how do I get my AI to make me one of these?", here it is.

**Live example**: [cemu-liart.vercel.app](https://cemu-liart.vercel.app)

## What it does

You paste [`PROMPT.md`](./PROMPT.md) into ChatGPT / Claude / Gemini / Perplexity / any LLM. The AI then:

1. **Onboards you** — interviews you with 12 questions to learn your reading taste, source pool, voice preference, off-limits topics, etc.
2. **Generates daily issues** — 5 sections (longform feature + 4 shorter pieces) + opening literary quote + your-voice take on each section.
3. **Iterates** — asks what landed and what didn't after each issue, refines silently.

Each issue feels hand-picked for you. No generic news roundup.

## Quick start

1. **Copy** [`PROMPT.md`](./PROMPT.md) (the whole file)
2. **Paste it** into your AI:
   - **ChatGPT**: Create a new GPT, paste into "Instructions" field
   - **Claude**: Project instructions, or paste as your first message
   - **Gemini**: Create a Gem with this as instructions
   - **Perplexity / others**: Paste as the first message of a new conversation
3. **Answer the 12 onboarding questions** the AI asks (3 rounds)
4. **Save the Reader Profile** the AI gives you at the end (paste back in future sessions if your AI has no memory)
5. **Say "today's magazine"** any time you want a new issue

## What's in the prompt

- 5-section framework (Feature / Framework / Taste / Human / Faraway) — all customizable
- Opening quote curation rules with built-in cliché library (no more Steve Jobs Stanford speeches)
- Translation philosophy for cross-language reading
- Take-writing rules to keep things sharp + public-layer-only
- Quality self-check the AI runs before publishing
- Iteration loop for taste calibration over time

## What it deliberately does NOT include

- No specific source list — the AI asks YOU for your trusted sources
- No specific topic preferences — the AI interviews you for hot/cold topics
- No personal info from me (Eric) — fully anonymized + portable
- No tooling assumptions — works on any AI with or without web search / memory

## Customization

The prompt is plain Markdown. Open `PROMPT.md` and tweak:
- Section count (5 → 3 if you want shorter issues)
- Section labels (rename to fit your aesthetic)
- Quote rules (add your own cliché blacklist)
- Voice options (add personas the prompt should offer)
- Cadence (daily / weekly / on-demand)

## FAQ

**Does it need web search?**
Better with it (the AI can scan your real source pool). Without it, the AI generates from training data and asks you to paste recent article links.

**Will the AI remember my profile across sessions?**
Depends on the AI. ChatGPT with memory ON: yes. Stateless chat: no — save the Reader Profile block and paste it back each time.

**Can I share my issues with friends?**
That's the point — the prompt enforces "public layer only" in takes so issues are forwardable. No private info bleeds in even if you've told the AI personal stuff in conversation.

**What model works best?**
Claude Opus / Sonnet, GPT-5+, or Gemini 2.5+ — anything strong enough to hold ~12 onboarding answers + multi-source synthesis. Smaller models will struggle with the translation step.

**Why open-source it?**
Friends kept asking. Easier to put it here than DM the same prompt 30 times.

## License

[MIT](./LICENSE) — fork, modify, share, sell, whatever. Attribution appreciated but not required.

## Acknowledgments

Built with [Claude](https://claude.com) (Anthropic). The prompt is a portable distillation of the SOP behind [侧目 (cemu)](https://cemu-liart.vercel.app).

If you build something cool with it — issue / PR / tag me [@eric0871](https://github.com/eric0871).
