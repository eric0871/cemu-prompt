# Sources: fill this in

One table per section. Editors read only their own tables when pitching. The monthly source audit re-tests every row and adds good new sources that editors found.

**Columns**: name · URL · how to fetch (RSS / page / API / needs a paid fetcher) · caps · status (`ok` / `flaky` / `removed YYYY-MM-DD: reason` / `restored YYYY-MM-DD`) · notes.

A source marked `removed` is out until someone marks it `restored`. The machine dedupe step checks pitches against this list, and pieces pulled straight from the backlog should be checked against it too, since they skip the pitch cards.

## Fetching

- **Free first**: plain HTTP or a readability extractor for public pages; paid scrapers only for paywall-adjacent or script-heavy sites.
- A dead source gets **two tries**, then the next candidate.
- **Reddit**: read posts and comments through an archive API rather than reddit.com, which rate-limits and blocks automated readers.
- **arXiv**: one batched search per run, a few seconds between calls, stop on the first 429 and skip the section.
- **GitHub stars**: from the API every time, never from memory.
- **Podcasts**: work from a transcript (YouTube captions or a transcript API), never from show notes.
- Some news sites give only a headline in their RSS; use them as a radar and fetch the body from a wire service or another outlet.
- Mirror and redirect sites (feed mirrors, search redirects) die within hours. Always store the original's stable URL.

## Day side

### Feature
| Name | URL | Fetch | Caps | Status | Notes |
|---|---|---|---|---|---|
| | | | | | |

### Ideas
| Name | URL | Fetch | Caps | Status | Notes |
|---|---|---|---|---|---|

### Craft
(start anywhere; editors are expected to find new domains)
| Name | URL | Fetch | Caps | Status | Notes |
|---|---|---|---|---|---|

### Human
| Name | URL | Fetch | Caps | Status | Notes |
|---|---|---|---|---|---|

### Story
| Name | URL | Fetch | Kind (fiction / true / both) | Caps | Status |
|---|---|---|---|---|---|

### Screening (review sources for grounding)
| Name | URL | Fetch | Status |
|---|---|---|---|

## Night side

### World
| Name | URL | Fetch | Affiliation (label if state-affiliated) | Caps | Status |
|---|---|---|---|---|---|

### AI
| Name | URL | Fetch | Hype-deflating? | Caps | Status |
|---|---|---|---|---|---|

### Paper
- Search terms tied to the reader's work: `<…>`
- Categories: `<…>`

### Launch
| Name | URL | Fetch | Status |
|---|---|---|---|

### Reddit
| Subreddit | Why | Status |
|---|---|---|

### GitHub
- Trending languages / topics: `<…>`

### Podcast
| Show | Field | Transcript source | Status |
|---|---|---|---|

### Game
| Name | URL | Fetch | Caps | Status |
|---|---|---|---|---|

## Default caps (change to taste)

| Rule | Cap |
|---|---|
| Same outlet, Night · World | ≤ 2 per issue |
| Same subreddit | ≤ 2 in 7 days |
| Same source, Day side | ≤ 3 per week (set per source in the tables) |
| Same Story source | ≤ 2 per week |
| Same Craft domain + source | change source after 3 in a row |
| Game previews/demos | ≤ 2 per week; ≥ 1 major or mid-size release per week |
