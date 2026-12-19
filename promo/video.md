# Making a video from the carousel

`build/frames/slide-01.png` … `slide-10.png` are already 1920 × 1080. They are the
same slides as the carousel PDF, so the video and the LinkedIn post say the same
thing in the same design. Regenerate them with:

```bash
typst compile --format png --ppi 254 tools/carousel.typ "build/frames/slide-{0p}.png"
```

## Which app

The account is **Creative Cloud Pro**, so all of these are available. Photoshop is
the wrong one — it can animate a timeline but it fights you past a few frames.

| App | Use it when | Time |
|---|---|---|
| **Adobe Express** | You want it done today. Import the ten PNGs, set durations, record straight into it, export sized for LinkedIn. | 30–45 min |
| **Premiere Pro** | You want captions done properly. Its speech-to-text transcribes your voiceover and generates captions you can style — worth it, since most LinkedIn video is watched muted. | 1–2 hours |
| **After Effects** | Only if you want the ladder building rung by rung on slide 3. It looks good and it is not worth the day it will take. | Don't, yet |

**Start in Express.** If the video does anything at all, redo it in Premiere with
real captions. If it does nothing, you have lost forty minutes rather than a
weekend.

**Do not use Firefly or any generative imagery in this.** The plan includes credits
and the temptation is real, but the argument of this material is that most AI
content is noise dressed as substance. Illustrating it with generated stock images
would be the exact thing it criticises, and the audience you want is the audience
most likely to notice.

## What to expect from it

Be clear-eyed about the return. Ad revenue on short-form runs roughly **$1–3 per
thousand views**, so about **5,000 views** to earn what a single book sale nets
($12.27). Views are not the point.

The point is that a video is another way for the right person to find the guide.
On LinkedIn that works. On TikTok it mostly does not, because the audience there
does not buy technical books.

**Where to post, best first:**

1. **LinkedIn** — native video upload, not a YouTube link. Same audience as the
   carousel, so post one or the other, a week apart.
2. **YouTube** — the only one with a long tail. A video titled "The seven stages of
   AI, explained for IT people" can rank in search for years. Worth doing properly
   with your own voice rather than captions.
3. **Everything else** — optional. Do not spend real time on it.

## Timing

**About two minutes fifty.** An earlier draft of this file said ninety seconds; that
was a guess and it was wrong — the script is 371 words, which does not fit in ninety
seconds at any sane pace. The figures below are derived from the actual word counts
at 150 words per minute with the SSML's -4% rate.

Two forty-eight is fine for YouTube and arguably better than ninety seconds: longer
watch time, more room for search to find a phrase. It is on the long side for
LinkedIn native video, so if you post it there too, consider cutting slides 5 and 8.

| Slide | Seconds | Starts at | On screen |
|---|---|---|---|
| 1 | 8 | 0:00 | Title |
| 2 | 21 | 0:08 | Seventy years, one word |
| 3 | 13 | 0:29 | The ladder — the slide people screenshot |
| 4 | 22 | 0:42 | Automation vs machine learning |
| 5 | 11 | 1:04 | Deep learning |
| 6 | 24 | 1:16 | Generative AI — the mechanism, and why it invents things |
| 7 | 22 | 1:40 | Agents — the loop, and where the human is |
| 8 | 15 | 2:01 | AGI and ASI do not exist yet |
| 9 | 14 | 2:16 | Where to start |
| 10 | 17 | 2:30 | The guide is free |

If you use the SSML in [video-1.ssml.xml](video-1.ssml.xml), the breaks already sit
at the slide changes — line each frame up to the pause and it will fit.

## Script

Read it at a normal speaking pace. Do not perform it.

**For Azure AI Speech, use [video-1.ssml.xml](video-1.ssml.xml) instead of this.**
It is the same words with the acronyms guarded — plain text-to-speech reads "AI" as
a word about as often as it spells it out, and "AGI" and the domain are worse.

**1.** Seven stages of AI. Vendors use all seven words interchangeably — here's what
each one actually means.

**2.** The problem isn't that AI is complicated. It's that one word covers seventy
years of different machines. A 1985 chess engine, a spam filter, face unlock, and
something that writes a cover letter are all called AI. So asking "is it AI?"
settles nothing.

**3.** These seven stages do. One through three already run your bank and your
phone. Four and five are the ones people mean today. Six and seven don't exist.

**4.** Here's the line that matters at work. Automation follows rules a person
wrote. Machine learning derives the rules from data. A flow routing expense claims
over five thousand dollars is automation — somebody chose that number and typed it
in. Both are useful. Only one justifies the price difference.

**5.** Deep learning is machine learning with many layers, and the depth is the
point. It's why computers can finally handle messy input — images, audio, speech.

**6.** Generative AI is the one you mean. A language model predicts the next chunk
of text, given everything before it. That's the whole mechanism. Which also explains
the failures — it's optimising for plausible, not for true. So when it invents a
policy that doesn't exist, it's working exactly as designed. There's no patch
coming.

**7.** An agent adds a loop. It reasons about a goal, uses a tool, looks at what
happened, and decides what to do next. A chatbot answers and stops. So the question
is never "is it an agent?" — it's what can it actually do, and where is the human?

**8.** Stages six and seven are AGI and superintelligence. Neither exists. Both are
worth reading about and neither is worth planning around. If a vendor's pitch
depends on either, that tells you something.

**9.** Where to start? Not at stage one and not at stage seven. Start at stage four
— it's the one you can use this week and the only one that needs no maths.

**10.** The full guide is free at aiapprentice.io/stages. Every stage, how to learn
it, which courses are worth your time. Five of the seven recommend somebody else's
course, because for those stages that's the honest answer.

## Narration: your voice or synthesised

Your own voice is better for this channel, and the reason is not sentimental. The
site has no author on it anywhere, and "who is this person and why would they know"
is the question a stranger is actually asking. A voice answers it. A synthetic one
does not, and on a channel arguing that most AI output is noise dressed as
substance, a synthesised narrator is a small contradiction people notice.

That said, a video that exists beats a better one that does not. If recording is
what stops this being made, synthesise it.

| Engine | Why | Cost |
|---|---|---|
| **Azure AI Speech** | Neural voices, and it is the stack the book teaches — you can say so in the description, which turns the choice into a demonstration | Free tier covers this easily |
| **ElevenLabs** | Best quality available | Free tier, then paid |
| **Adobe Express** | Built in, zero setup | Included |

Whichever you use, **tick the altered-content box on upload**. See
[video-1-metadata.md](video-1-metadata.md).

Pick one voice and keep it for every video. Listeners notice a narrator changing far
more than they notice which narrator it was.

## If you'd rather not record audio

Captions over the slides work and take twenty minutes. In Express, type them per
slide; in Premiere, use Text > Captions and transcribe. Use the script above as the
caption text, one or two lines per slide, and set each slide to the timing in the
table. Most people watch LinkedIn video muted anyway — which is the real argument
for captions whether or not you record a voiceover.

## One thing worth getting right

Do not add music with a beat, stock footage, or a zoom on every slide. The argument
of this material is that most AI content is noise dressed as substance. A video that
is itself dressed-up noise undercuts it. Plain slides, plain voice, no transitions
beyond a cut.
