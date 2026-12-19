# Channels — what exists, who posts, and how often

One page so nothing is guessed at later. If a decision here turns out wrong, change
it here rather than in your head.

## The accounts that exist

| Service | Account | Holds | Email |
|---|---|---|---|
| **Porkbun** | registrant | `aiapprentice.io` | outlook |
| **Cloudflare** | zone + Pages + Email Routing | the site, DNS, `hello@` | outlook |
| **Gumroad** | `unoquest66` | the product, **payouts, buyer list** | outlook |
| **GitHub** | `sridharmakineni` | the repo, the book's source | noreply alias |
| **dev.to** | `sridharmakineni` | one article | via GitHub |
| **Leanpub** | mirror repo | private, dormant | — |
| **Google** | `aiapprentice.io@gmail.com` | the YouTube channel | recovery → outlook |
| **YouTube** | [youtube.com/@AIApprenticeio](https://www.youtube.com/@AIApprenticeio) | videos | via the Google account |

**Everything commercial sits on the personal outlook address, deliberately.** It is
not tied to an employer, so payouts and the buyer list survive a change of job. Keep
it that way for anything new.

`hello@aiapprentice.io` forwards to that inbox and is printed inside every PDF sold.
It can never be changed for books already in someone's hands — so it must keep
working for as long as those books exist.

## Who posts as whom

The right answer differs by platform, and the reason is not arbitrary.

| Platform | Post as | Why |
|---|---|---|
| **LinkedIn** | **Sridhar Makineni**, personal profile | Company pages get a fraction of the organic reach. Your profile already reaches Canadian university and enterprise IT, which is the audience that buys this. |
| **YouTube** | **AI Apprentice**, branded channel | People subscribe to topics, not people, and there is no reach penalty for a brand. It also matches the domain, the book and the site. |
| **dev.to** | **Sridhar Makineni** | Already set up. The byline is the credibility. |
| **Reddit** | your own account, as a person | Posting a brand is how you get banned. |
| **Email** | you, plainly | These are people who know you. |

**Never create a LinkedIn company page for this.** The site's existing weakness is
that it is anonymous — nowhere does it say who wrote the book or why they would
know. A faceless brand account makes that worse, not better.

---

## Setting up the YouTube channel

### The Google account

YouTube needs a Google account. Do **not** use your U of T one — the channel would
belong to an employer-managed identity and you would lose it with the job.

Created 19 Dec 2026 as `aiapprentice.io@gmail.com`. Set its recovery address to the
outlook one, so it sits with everything else
commercial. A channel is an asset you keep for years; recovery mattering more than
convenience is the reason not to improvise here. Then create the channel as a
**brand account** inside it (YouTube → Settings → Add or manage your channels →
Create a new channel), which keeps the channel separable from the login later.

### The channel

- **Name:** `AI Apprentice`
- **Handle:** `@AIApprenticeio` — live since 19 Dec 2026. Handles are
  case-insensitive, so `@aiapprenticeio` reaches the same channel and the capitals
  are cosmetic. Changing one puts a 14-day hold on the old handle, which is not
  worth spending on letter case. Originally checked 19 Dec: `@aiapprentice` is taken by
  someone else; `@ai-apprentice` is free but the hyphen gets lost when people type it
  from memory. `@aiapprenticeio` matches the domain exactly, which is the point.
- **Banner:** `build/youtube-banner.png` (2560 × 1440) — **not** the book banner.
  YouTube crops hard: only a centred 1546 × 423 strip is guaranteed visible, which is
  what a phone shows, while a TV shows the whole canvas. Everything readable lives
  inside that strip and the rest is background that can be cropped away. Built by
  `tools/youtube_banner.typ`.

  The book's banner would also say the wrong thing here — *Foundations, Book I of
  three* makes the channel look like it is about one book rather than the subject.
- **Avatar:** `build/avatar.png` (800 × 800) — **not** the book thumbnail. YouTube
  shows the avatar at roughly 48 px beside comments and in search, where three lines
  of book text become a grey smear. The mark is `AI.` — the same amber full stop that
  ends *Foundations.* on the cover and serves as the site's favicon, so the channel
  ties to everything else without naming one book. Built by `tools/avatar.typ`.
- **Description:**

  > Plain explanations of AI for people who work in IT rather than research. What
  > each kind of AI actually is, what it costs, where it fails, and what is worth
  > learning. No hype and no magic words.
  >
  > Free learning guide: aiapprentice.io/stages

- **Links:** `aiapprentice.io` only. Not the Gumroad page.

### Expectations, stated plainly

**You will not make money from YouTube ads.** Monetisation needs 1,000 subscribers
and 4,000 watch hours, and even then pays a few dollars per thousand views. A
channel with one video earns nothing.

What it is actually for:

1. **Search.** "What is agentic AI" is typed into YouTube constantly. A clear
   nine-minute answer can rank and keep working for years, long after a LinkedIn
   post has scrolled away. This is the only channel with a real long tail.
2. **Credibility.** A video of you explaining it well answers the "who is this
   person" question the site currently doesn't.

Judge it on whether people arrive at `aiapprentice.io/stages`, not on views.

### What to publish, in order

1. **The seven stages** — the carousel script, ninety seconds. Already written in
   `promo/video.md`. Gets the channel started.
2. **Five questions to ask any AI vendor** — the dev.to article, read aloud over
   plain slides. Eight minutes. This is the one with search potential.
3. **One stage per video** after that, if the first two do anything at all.

Do not record three before publishing one. Publish, wait a fortnight, look at where
the traffic came from, then decide whether to continue.

---

## Cadence

Enough to be present, not so much that it becomes a second job.

| When | What |
|---|---|
| **This week** | LinkedIn carousel post |
| **+1 week** | LinkedIn text post on the vendor questions |
| **+2 weeks** | YouTube video 1, and a LinkedIn post linking it |
| **Monthly** | One substantial thing — an article or a video — not both |
| **Never** | Post the same material to LinkedIn twice in a fortnight |

**Reply to every comment, everywhere.** On LinkedIn documents and YouTube alike,
replies do more for reach than the post does. This is the highest-return ten minutes
available and the one most people skip.

## When something lands

If a post actually moves — real comments, traffic to the site, a sale — write down
which channel, what the post said, and what day it went out. Three data points will
tell you more about where your audience is than any amount of advice on this page.

## Things to decline

- **A LinkedIn company page.** Covered above.
- **Facebook groups.** Most ban self-promotion; the audience is not IT buyers.
- **Paid ads.** At roughly $12 net per sale you would need acquisition under $4,
  which is not achievable cold for an unknown author's technical book.
- **Posting the Gumroad link as the main message anywhere.** Lead with the free
  guide. The book is what people find after deciding you are worth reading.
- **A second dev.to account.** The zero reactions are an audience problem, not a
  reputation one. A new account has the same zero followers and the same API block.
