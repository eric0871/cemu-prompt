# The website layer

> A static site that turns `issues/*.md` into a magazine you want to open on your phone: locked behind a password, readable offline, and screenshotted by a robot before every deploy.

The original runs on Astro + Vercel. Nothing here depends on those two except where noted; any static site generator and any host with edge middleware will do.

---

## 1. Shape of the site

| Page | What it shows |
|---|---|
| `/` | Today's issue large, then back issues by month (Day side as a list, Night side as a wall of cover images) |
| `/<date>/` | Day side of that date |
| `/night/<date>/` | Night side of that date |
| `/sections/` | Every piece ever run, grouped by section |
| `/films/` | Every Screening pick |

**The site only lays out; it never rewrites copy.** If a title is wrong, fix the Markdown in the content repo and rebuild.

**Read structure from the copy, never hard-code it.** Section names and count come from the `kicker` markers in each issue, so you can rename or add a section in the spec without touching the site. Design for 4–8 sections and issue names of 2–12 characters.

**Build step**: a small sync script copies `issues/*.md` from the content repo (path in an environment variable such as `CONTENT_ROOT`) into the generator's content folder, plus cover images. A Markdown plugin then splits each issue into the parts the layout needs: source line fields, the commentary box, the Story's title page, the Notes block. Anything the plugin can't parse is shown as-is, never dropped.

---

## 2. Design principles that held up

These came from a few rounds of redesign with a picky reader. Steal the reasoning, not the look.

- **Phone first.** The reader reads on a phone most of the time. Check 390 px wide before 1440.
- **One reader.** No sharing buttons, counters, onboarding, pop-ups or comment boxes.
- **Two voices, two typefaces.** The authors' words in a quiet book face; the editor's voice (masthead, issue name, section names, epigraph, deks, commentary) in a second face. You can tell who is talking without reading.
- **One accent color**, used in at most two places per screen.
- **One hero per screen.** Day cover: the issue name. Night cover: the year of On This Day. Section opening: the section name. When a screen feels empty, add white space, not a picture.
- **Fixed chrome stays out of the way.** Nothing floats at the top of the phone screen; controls live in a bottom bar that hides on scroll and a slide-out table of contents. Touch targets ≥ 44 × 44 px.
- **Unattended means robust.** Nobody hand-fixes layout at 7 a.m. If a field is missing, a script didn't run or storage is blocked (private browsing), the page must still read correctly.
- **Side-by-side text aligns on the baseline.** Labels next to values, numbers next to titles, buttons next to text. Use `align-items: baseline`, not hand-tuned padding.

### CJK typography (skip if your magazine is in English)

- **Subset display fonts per page.** A full Chinese font is several MB. At build time, collect the characters each page actually renders in that font and emit a per-page subset (`subset-font` on npm works). Fail the build loudly if a character is missing.
- **Break lines by phrase in titles.** Segment titles into words (the built-in `Intl.Segmenter` handles Chinese) and wrap each phrase in a non-breaking span, so a title never breaks in the middle of a word.
- **Keep units together everywhere**: full dates (`2026-12-05`, `2026 年 12 月 5 日`), names joined by a middle dot (`T·S·艾略特`), a number with its unit (`约 15 分钟`), and short link words in source lines. Long names may break *after* a middle dot, never before.
- **No fake italics** on CJK text (`font-synthesis: weight`); use a real italic only for Latin titles.
- Support CJK-adjacent emphasis (`**结论。**接着`), which CommonMark doesn't recognize; `remark-cjk-friendly` fixes it. Don't let a single `~` become strikethrough (`remark-gfm` with `singleTilde: false`).

---

## 3. Password gate

If any issue might ever mention you, lock the whole site. A gate at the edge is enough for a one-reader site:

- Every request (pages, scripts, fonts, images, API) needs either a cookie or a header.
- **Cookie**: HMAC of the password, not the password itself. Changing the password invalidates every old cookie.
- **Header** `x-site-key: <password>`: for `curl` checks and unattended scripts.
- **Log in once** with `any-page?key=<password>`: sets the cookie for a year and redirects to the same URL without the key.
- Not logged in: pages get a minimal password form with status 401; files and API routes get a plain 401.
- **Password not configured → lock everything (503).** Never fail open.
- Keep `<meta name="robots" content="noindex, nofollow">` on every page. **Don't** add a `robots.txt` that blocks crawlers: a blocked crawler never sees the `noindex`.
- Don't open holes for convenience. An unattended script that needs reader data should send the password header, not get a public endpoint: an open "likes" endpoint tells anyone which pieces the reader liked on which days.

A working Vercel Routing Middleware (`middleware.js` at the project root; `vercel build` bundles it in front of every request):

```js
// middleware.js — whole-site password gate (Vercel Routing Middleware)
const COOKIE = "site_auth";
const MAX_AGE = 60 * 60 * 24 * 365;
const OPEN = new Set(["/sw.js", "/favicon.ico", "/favicon.svg"]);

export const config = { matcher: "/:path*" };

const next = () => new Response(null, { headers: { "x-middleware-next": "1" } });

async function tokenFor(pw) {
  const enc = new TextEncoder();
  const key = await crypto.subtle.importKey("raw", enc.encode(pw), { name: "HMAC", hash: "SHA-256" }, false, ["sign"]);
  const sig = new Uint8Array(await crypto.subtle.sign("HMAC", key, enc.encode("site-auth-v1")));
  return Array.from(sig, (b) => b.toString(16).padStart(2, "0")).join("");
}

function same(a, b) { // constant-time compare
  a = String(a ?? ""); b = String(b ?? "");
  let d = a.length ^ b.length;
  for (let i = 0; i < Math.max(a.length, b.length); i++) d |= (a.charCodeAt(i) || 0) ^ (b.charCodeAt(i) || 0);
  return d === 0;
}

function readCookie(req, name) {
  for (const part of (req.headers.get("cookie") || "").split(";")) {
    const i = part.indexOf("=");
    if (i > 0 && part.slice(0, i).trim() === name) return part.slice(i + 1).trim();
  }
  return null;
}

function redirect(location, status, tok) {
  return new Response(null, { status, headers: {
    location, "cache-control": "no-store", "referrer-policy": "no-referrer",
    "set-cookie": `${COOKIE}=${tok}; Path=/; Max-Age=${MAX_AGE}; HttpOnly; Secure; SameSite=Lax`,
  } });
}

function page(status, msg) {
  const html = `<!doctype html><html><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="robots" content="noindex, nofollow"><title>Locked</title></head>
<body><form method="post"><label for="k">Password</label>
<input id="k" name="key" type="password" autocomplete="current-password" required>
<button type="submit">Enter</button><p role="status">${msg}</p></form></body></html>`;
  return new Response(html, { status, headers: {
    "content-type": "text/html; charset=utf-8", "cache-control": "no-store", "x-robots-tag": "noindex, nofollow",
  } });
}

const slow = () => new Promise((r) => setTimeout(r, 600)); // slows down guessing

// Same-site path to return to after login. Collapses leading slashes so "//evil.example/"
// can't turn the redirect into an off-site one (a phishing page asking for the password again).
const back = (url) => "/" + url.pathname.replace(/^\/+/, "") + url.search;

export default async function middleware(req) {
  const url = new URL(req.url);
  if (OPEN.has(url.pathname) && (req.method === "GET" || req.method === "HEAD")) return next();

  const pw = (globalThis.process?.env?.SITE_PASSWORD || "").trim();
  if (!pw) return page(503, "Password not configured.");
  const tok = await tokenFor(pw);

  if (url.searchParams.has("key")) {                      // one-time login link
    const ok = same(url.searchParams.get("key").trim(), pw);
    url.searchParams.delete("key");
    if (ok) return redirect(back(url), 302, tok);
    await slow();
    return page(401, "Wrong password.");
  }

  const ctype = req.headers.get("content-type") || "";   // login form
  if (req.method === "POST" && ctype.startsWith("application/x-www-form-urlencoded") && !url.pathname.startsWith("/api/")) {
    let given = "";
    try { given = String((await req.formData()).get("key") ?? "").trim(); } catch {}
    if (same(given, pw)) return redirect(back(url), 303, tok);
    await slow();
    return page(401, "Wrong password.");
  }

  if (same(readCookie(req, COOKIE), tok)) return next();
  const hdr = req.headers.get("x-site-key");
  if (hdr != null && same(hdr.trim(), pw)) return next();

  const isFile = /\.[a-z0-9]+$/i.test(url.pathname) && !url.pathname.endsWith(".html");
  const wantsPage = !url.pathname.startsWith("/api/") && (req.method === "GET" || req.method === "HEAD")
    && ((req.headers.get("accept") || "").includes("text/html") || !isFile);
  if (!wantsPage) return new Response("401", { status: 401, headers: { "content-type": "text/plain", "cache-control": "no-store" } });
  return page(401, "");
}
```

Set `SITE_PASSWORD` in the host's environment (production and preview) and redeploy; environment variables are fixed per deployment. Local preview servers don't run the middleware, which is what you want for the screenshot check.

---

## 4. Offline reading

Phones lose signal on planes and trains. A small service worker covers it:

- At build time, write `offline-manifest.json` listing the home page, the index pages, an offline fallback page and **the last seven issues** (both sides) with every same-origin file they use. Generate `sw.js` from a template with the manifest inlined, so `sw.js` changes only when the manifest does.
- **Pages: network first**, fall back to cache after ~3 seconds, then to the offline page.
- **Hashed assets and fonts: cache first.**
- **`/api/` never goes through the worker.**
- **Cache only `200` responses.** Otherwise the password page gets cached as if it were the issue. Precaching happens with the reader's cookie, so the gate doesn't get in the way.
- Keep a kill switch: a build flag that ships a `sw.js` which unregisters itself and deletes its caches.
- Register only on `https` and `localhost`.

---

## 5. The screenshot check

Before every deploy, the editor-in-chief looks at the issue the way the reader will. A script does the tedious part.

**Shots** (local preview, no password needed):
- Phone (390 × 844, 2× scale) full page and first screen, Day and Night
- Desktop 1440 full page
- **One shot per section** on the phone: the section opening plus about three paragraphs, at real size. Full-page shots shrink to unreadable; per-section shots are what you actually review.
- The end of each issue (colophon, previous/next)

**Machine checks** (report only, never block; lines starting with ⚠ get read):

| Check | Catches |
|---|---|
| HTTP status, console errors, broken images | The obvious |
| Horizontal overflow at 390 px | Anything that makes the reader scroll sideways, with the offending element |
| Leftover `{{PLACEHOLDER}}` or literal `**` | Unfilled footer, bold that didn't render |
| Section order | Kickers in the order the spec says |
| Opening spacing < 24 px | A section's first paragraph glued to its title |
| Baseline mismatch > 1 px | Side-by-side text not aligned |
| Overlap | Any box sitting on top of body text |
| Orphan character | A title whose last line is one character |
| Meta line > 2 lines on phone | Bloated source lines (the most common copy problem) |
| Split date / split name / split short link | Units broken across lines |
| Large trailing gap at line end | A phrase pushed to the next line leaving half a line empty |
| Big empty gap inside a section | > 20% of screen height of nothing |

**Then a human (well, an editor) question**: would you want to keep reading after the first screen? Do the titles and deks have rhythm? Is there any editor-to-editor text visible (word counts, fetch notes)? How does the issue end? Compare each section with yesterday's. "No warnings" is not the same as "beautiful".

A minimal version against the live site, sending the password header **only to your own host** (so it never goes to a font CDN):

```js
// shoot.cjs — usage: SITE=https://your-site.example node shoot.cjs <date> <out-dir>
const { chromium, devices } = require("playwright");
const HOST = process.env.SITE;
const PW = process.env.SITE_PASSWORD;      // never print it
const [date, out] = process.argv.slice(2);

(async () => {
  const browser = await chromium.launch();
  for (const [name, path] of [["day", `/${date}/`], ["night", `/night/${date}/`]]) {
    for (const mobile of [true, false]) {
      const ctx = await browser.newContext(mobile
        ? { ...devices["iPhone 14"], deviceScaleFactor: 2, serviceWorkers: "block" }
        : { viewport: { width: 1440, height: 900 }, serviceWorkers: "block" });
      await ctx.route(HOST + "/**", (r) => r.continue({ headers: { ...r.request().headers(), "x-site-key": PW } }));
      const page = await ctx.newPage();
      const res = await page.goto(HOST + path, { waitUntil: "networkidle" });
      await page.evaluate(() => document.fonts.ready);
      await page.screenshot({ path: `${out}/${name}-${mobile ? "phone" : "desktop"}.png` });
      console.log(name, mobile ? "phone" : "desktop", res.status());
      await ctx.close();
    }
  }
  await browser.close();
})();
```

The screenshots in this repo's README were taken with a version of this script.

**Triage what you find**:
- **Blocks reading today** (page won't load, missing section, broken image, unreadable layout, wrong issue showing, placeholder visible): the engineer fixes it now, rebuild, re-shoot, then deploy.
- **Cosmetic** (a line break, an orphan, uneven spacing, a build warning): deploy anyway, add a row to `logs/fix-list.md`, fix it in the afternoon inspection.
- Fixable by editing the copy (shorten a title to avoid an orphan): the editor does it on the spot; that isn't a site bug.

---

## 6. Deploy and verify

With Vercel's CLI in a fresh environment:

```bash
npm ci
export CONTENT_ROOT=/path/to/content-repo
npx vercel@52 pull --yes --environment=production --token "$VERCEL_TOKEN"
npx vercel@52 build --yes --prod --token "$VERCEL_TOKEN"
npx vercel@52 deploy --prebuilt --prod --token "$VERCEL_TOKEN"
```

Then check, without ever echoing the password:

```bash
PW=$(grep '^SITE_PASSWORD=' .vercel/.env.production.local | cut -d= -f2- | tr -d '"')
D=$(date +%F)
curl -s -o /dev/null -w '%{http_code}\n' -H "x-site-key: $PW" "https://your-site.example/$D/"        # 200
curl -s -o /dev/null -w '%{http_code}\n' -H "x-site-key: $PW" "https://your-site.example/night/$D/"  # 200
curl -s -o /dev/null -w '%{http_code}\n' "https://your-site.example/$D/"                             # 401: still locked
```

Space the requests a couple of seconds apart; hosts' firewalls throttle bursts. `.vercel/` and every `.env*` file stay out of Git.

**Cost footer**: the issue's Markdown carries placeholders (`{{WALL_MIN}}`, `{{COST_LINE}}`). After deploy, the managing editor computes the real cost from the session transcripts (every API call of every agent in the run's time window × list price) and fills them in. Never let an agent type its own numbers; they will be made up.

---

## 7. Small extras worth having

- **A "like" mark** at the end of each Day piece: one faint circle, filled when tapped. Store it as an empty object named `likes/<date>/<section>`. **Accept no free text**, and validate `<date>` and `<section>` against a manifest generated at build time, because an unattended editor reads this data every day and must not be a channel for injected instructions. The editor-in-chief treats likes as the strongest taste signal.
- **Read state on the Night side**: items collapsed by default, expand in place, "read 3 / 18" kept in `localStorage`.
- **Cover image for the Night side**: an image model draws On This Day in a style picked deterministically from a list by date; a free crowd-sourced fallback if the paid call fails; a vision call finds the subject so the wide desktop crop doesn't cut off heads. Caption it with the event and year only.
- **Empty sections** render as the section label plus "empty today: <reason>", so a missing section reads as a decision, not a bug.
