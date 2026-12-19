# Promotion copy

Written to be posted as-is. Each channel has different rules and a different
audience, so the same material is reshaped rather than reused.

**The ordering principle:** every channel below leads with the free guide, not the
book. Nobody shares an advert, and most communities ban them. The book is mentioned
once, at the end, as what the author does.

**Who posts as whom, the account inventory and the cadence are in
[channels.md](channels.md).** Read that once before posting anything.
Video scripts and timings: [video.md](video.md). Video 1's title, description and
tags, ready to paste: [video-1-metadata.md](video-1-metadata.md).

## Assets

| File | Where |
|---|---|
| `build/seven-stages-carousel.pdf` | LinkedIn document post — 10 slides |
| `build/frames/slide-01…10.png` | Video frames, 1920 × 1080 |
| `build/video-1-thumb.png` | YouTube thumbnail for video 1 |
| `build/youtube-banner.png` · `build/avatar.png` | Channel branding |
| `build/banner-book-1.png` | Link previews (already in the site's OG tags) |
| `https://aiapprentice.io/stages/` | The free guide — the thing being shared |
| `https://dev.to/sridharmakineni/five-questions-to-ask-any-ai-vendor-3657` | The free article |

Regenerate the carousel with:

```bash
typst compile tools/carousel.typ build/seven-stages-carousel.pdf
```

---

## 1. LinkedIn — the carousel post

**This is the highest-value thing on this page.** Your network is Canadian
university and enterprise IT, which is precisely the audience for this. Attach
`build/seven-stages-carousel.pdf` as a document — LinkedIn renders it as swipeable
slides and gives document posts more reach than link posts, because people stay on
the platform.

Post text:

> Every vendor meeting this year has had the same moment in it.
>
> The slide says "AI-powered". Someone from finance asks what that means. The answer
> takes ninety seconds and contains no information. Afterwards somebody turns to the
> technical person in the room and asks the question they didn't want to ask in
> front of the vendor: is that actually AI?
>
> I've come to think that's the wrong question. "AI" has described a 1985 chess
> engine, a spam filter, a face-unlock model and something that writes a cover
> letter. Those have almost nothing in common mechanically, so deciding whether a
> product qualifies settles nothing.
>
> What does settle it is knowing which of seven stages you're actually looking at.
> I've put the whole thing together as a free guide — what each stage is, how to
> learn it, which courses are worth your time, and what goes wrong.
>
> Five of the seven stages recommend somebody else's course, because for those
> stages somebody else's course is the right answer.
>
> aiapprentice.io/stages

**Do not put the link in the first comment.** That trick is well past its
usefulness and reads as gaming the algorithm to exactly the audience you want.

**Reply to every comment.** On a document post the comments do more for reach than
the post does.

---

## 2. LinkedIn — a second post, about a week later

Don't post twice in two days. This one stands on the dev.to article instead, so it
isn't the same material again.

> "What happens when it's wrong?"
>
> Not *if*. That's the question I've found most useful in vendor conversations,
> because the answer tells you whether the person selling has ever run the thing in
> production.
>
> A good answer describes a specific failure they've seen and what they changed. A
> deflection is an accuracy percentage with no description of what the errors
> actually looked like.
>
> I wrote up the five questions I actually ask: [link to the dev.to article]

---

## 3. Reddit

**Read each subreddit's rules first — most ban self-promotion and several will ban
the account rather than the post.** The free guide is postable where the book is
not. Never link the Gumroad page.

Candidates, best first:

- **r/sysadmin** — your exact audience. Strict on promotion; a genuinely useful free
  resource with no paywall generally survives, a product link does not.
- **r/AZURE** — smaller, more tolerant, well targeted.
- **r/ITCareerQuestions** — the "how do I get into AI" question appears weekly. Far
  better to answer one of those well, with the link as supporting material, than to
  post a thread of your own.

Title:

> I mapped the seven stages of AI and what each one is actually worth learning for
> an IT career

Body:

> I work in IT at a university and spent a while trying to work out what to learn
> and in what order, because every list I found was either a data-science
> curriculum or a vendor's course catalogue.
>
> So I wrote the thing I wanted: seven stages, what each actually is, how long it
> takes, which free courses are worth it, what to build, and what goes wrong.
>
> It's free and there's no sign-up. Five of the seven stages point at somebody else's
> course because for those stages that's the honest answer.
>
> aiapprentice.io/stages
>
> Happy to argue about the ordering — I put generative AI before machine learning
> deliberately and I know that's contentious.

That last line matters. A post inviting disagreement gets engagement; a post
announcing a resource gets ignored.

---

## 4. Email to colleagues

Short, plain, no marketing voice. These are people who know you.

> Subject: A guide I wrote on learning AI, if it's useful
>
> Hi — I've spent the last while writing up how the different kinds of AI actually
> fit together, mostly because I kept having the same conversation about it.
>
> It's here and it's free: aiapprentice.io/stages
>
> Seven stages, what each one is, how to learn it and which courses are worth the
> time. Written for people who work in IT rather than research.
>
> If you know anyone trying to work out where to start, pass it on. And if any of
> it's wrong I'd genuinely like to know.
>
> Sridhar

**Higher-ed IT specifically:** CANHEIT and EDUCAUSE communities are full of people
with this exact problem and no vendor-neutral place to ask about it. Worth more than
any public channel on this page.

---

## What not to bother with

**Facebook tech groups.** Most ban self-promotion outright, the ones that don't are
mostly spam, and the audience is not enterprise IT decision-makers. The likely
outcome is a ban before a sale.

**Paid ads.** At $15 a copy with roughly $12 net, you'd need a cost-per-acquisition
under about $4 to break even, before counting the time. Not achievable cold for a
technical book from an unknown author.

**Posting the Gumroad link anywhere as the main message.** Every channel here leads
with the free guide. The book is the thing people find after they decide you're
worth reading.
