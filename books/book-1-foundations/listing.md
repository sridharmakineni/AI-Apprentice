# Gumroad listing — Book I

Source of truth for the storefront copy. Edit here, paste into Gumroad — not the
other way round.

- **Product type:** E-book
- **Product name:** AI Apprentice: Foundations — LLMs, Prompts, and Python for
  Microsoft Developers

  The full title, not the short one. This field is the page title and the first thing a
  stranger reads; "Foundations" alone says nothing about who the book is for. It also
  matches the PDF's internal metadata and the cover.
- **Cover slot:** `build/banner-book-1.png` (1920 × 1080). Gumroad's cover carousel
  asks for horizontal images of at least 1280 × 720, so the book cover is the wrong
  shape for it — it would float in the middle of a wide frame. Built by
  `tools/banner.typ`.
- **Thumbnail slot:** `build/thumb-book-1.png` (1200 × 1200). Gumroad states square and
  at least 600 × 600 for the Library, Discover and Profile pages. Neither other asset
  survives a square crop — the cover loses its top and bottom, the banner loses both
  ends of the title. Built by `tools/thumb.typ`, with a shortened descriptor because
  detail becomes noise at Discover size.
- **The book cover** `build/cover-book-1.png` (1600 × 2560) is the one printed inside
  the PDF. It has no Gumroad slot of its own; upload it as a second image in the cover
  carousel if you want shoppers to see the actual cover.
- **File to upload:** `build/AI-Apprentice-Foundations.pdf` (47 pages) — not
  `book-1-foundations.pdf`, which is the internal build name
- **URL slug:** `ai-apprentice-foundations`

---

## Summary line

LLMs, prompts, and Python for Microsoft developers — the four chapters that make the
rest of AI make sense.

## Description

Gumroad's description field is rich text, not Markdown — pasting the source below gives
literal asterisks and dashes. Run `python tools/listing_html.py`, open
`build/listing-description.html` in a browser, select below the rule and copy. The
formatting carries across.

You work in IT. You build Power Platform solutions, administer Microsoft 365, write
PowerShell, or manage the people who do. A vendor told you something was "AI-powered"
this year and you privately suspect it wasn't — and you'd like to be able to tell.

This is four chapters and four projects for exactly that. No calculus, no training
models, no pretending four chapters can make you an AI engineer.

**By the end you can:**

- Tell whether a system is learning from data or following rules someone wrote, and
  explain the difference to a director
- Read any AI code sample and know what it does
- Estimate what an AI feature costs to run for a year, from real numbers
- Choose a model and a temperature for a task, and defend both
- Write a prompt that produces output your code can parse
- Tell whether a prompt actually works — rarer than it sounds, and the most valuable
  skill in the book

**The four chapters:**

1. **What AI Actually Is** — the nesting from AI down to LLMs, why hallucination can't
   be patched out, and five questions for your next vendor meeting
2. **Python for AI** — the fifteen percent of the language every SDK assumes you know
3. **Inside the Model** — tokens, context windows, temperature, embeddings: what you're
   billed for and what constrains your design
4. **Prompt Engineering** — specification writing, structured output, prompt injection,
   and how to tell a working prompt from a lucky one

**Four projects.** A deck for your colleagues, a directory search in Python, a token
audit of a real system at your workplace, and a prompt library with twenty evaluated
test cases. The chapters are scaffolding around them.

**On accuracy.** Every factual Python claim in chapter 2 is executed against a real
interpreter as part of the build — if one stops being true, the build fails. Where a
number is likely to move, the book tells you to look it up rather than printing a figure
that misleads you in six months.

47 pages, PDF — short on purpose. The four projects are where the time goes.

Book I of three. Found an error, or something that has gone stale since publication?
<hello@aiapprentice.io> — corrections go into the next edition, which you get free.

**Buying the series.** *Building AI Applications* (chatbots, vector search and RAG on
Azure) and *Agents in Production* (tool calling, MCP, LangGraph, Azure AI Foundry) are
written next. Buy this one and you'll get a discount code for each as it ships — no
subscription, nothing to cancel, and nothing charged until a book exists.

---

## Pricing

| | |
|---|---|
| List price | **$21.50 USD** |
| Launch price | **$15.00 USD** |
| Discount code | `LAUNCH` — **$6.50 off**, not 30% |
| Runs until | **end of 31 December 2026** |

Use a **fixed $6.50 amount, not a percentage**: 30% of $21.50 is $15.05, and a price
ending in 05 looks like an accident. Set the expiry inside Gumroad rather than relying
on remembering it.

Quote the price as **$15 USD** in any promotion. Buyers outside the US
see their own currency on the product page, so a Canadian reader sees roughly $21 CAD;
naming the currency avoids an argument at checkout.

**$15 rather than $9**, decided 11 Dec 2026. It nets $12.27 against $7.04 after fees, so
$9 would need 74% more buyers to raise the same money — which a $6 difference does not
deliver for a niche professional book. It also makes the discount 30% rather than 58%,
which is a launch promotion rather than a fiction, and leaves a ladder of $15 → $29 →
$39 instead of a 3.2× jump into Book II.

**The price still has to actually rise on 1 January.**

## The series question

Books II and III are outlined, not written. **Do not sell a bundle or a pre-order for
them** — taking $69 today for two books that don't exist turns a writing schedule into a
debt, and Gumroad refunds come out of your balance.

The mechanism is already in place: Gumroad hands over buyer emails, which is why it was
chosen over Leanpub. Book I buyers become the launch list, and the description above
promises them a discount code rather than a delivery date.

Revisit when *Building AI Applications* is actually finished — a $69 three-book bundle
is a good offer once all three exist.

## Build state — verified 11 Dec 2026

Re-run `bash tools/build_book.sh book-1-foundations` after any manuscript change;
everything below is checked at the same time.

- [x] Builds clean from a clean tree — 47 pages
- [x] Cover renders 1600 x 2560, ratio 1.60
- [x] Page 1 reads "Book I of three · First edition", no draft marker anywhere
- [x] PDF properties: *AI Apprentice: Foundations* / *Sridhar Makineni*
- [x] Notices section present, printed page 3
- [x] 14/14 Python claims verified
- [x] markdownlint and cspell clean; content checks green
- [x] Leanpub mirror is private

## Left to do — Gumroad

Only you can do these; none of them are in the repo.

**Account prerequisites.** Gumroad blocks publishing until both are done, so they come
before everything else:

- **Connect a payout method.** The dashboard states plainly that products cannot be
  published without one. Expect to supply bank details and tax information; if it asks
  for anything that belongs to an employer rather than to you, stop and reconsider.
- **Confirm the account email.** Features stay unavailable until the link is clicked.

The account sits on a personal outlook.com address, which is the right call — it is not
tied to an employer, so it survives a change of job along with the payouts and the buyer
list attached to it.

0. **The mail forward must be live first.** `<hello@aiapprentice.io>` is printed in the
   book's Notices page and in the description below. A PDF is permanent — once it is in
   someone's hands that address cannot be corrected. Verify it receives before you
   publish anything.
1. **Create the product.** Name, summary line and description from this file.
2. **Upload** `build/AI-Apprentice-Foundations.pdf` and `build/cover-book-1.png`.
3. **Set the price to $21.50.**
4. **Create the `LAUNCH` offer code** at 58% off, and set its expiry to
   **1 January 2027 at 00:00 inside Gumroad** — not in a calendar reminder. Note that
   an end date of 1 January means the code dies as that day *begins*, so 31 December is
   the last day it works; the copy says "through 31 December" to match. The discount has
   to stop by itself.

   **If you extend it, change Gumroad before changing any copy.** On 25 Dec the copy
   was moved to 31 January while the code still said 1 January, which would have had
   the site advertising $15 and the checkout charging $21.50 for a month.
5. **Turn on buyer-email stamping** if you want it; it deters casual sharing far more than
   the copyright notice does.
6. **Publish**, and copy the product URL.
7. **Point the domain at it.** The cover prints `aiapprentice.io`, and that address is
   currently broken over HTTPS — a browser typing it gets a connection failure, not a
   parking page. In Porkbun, set URL forwarding for both `aiapprentice.io` and
   `www.aiapprentice.io` to the product URL, with SSL enabled.

   **Use a temporary (302) forward, not permanent (301).** This is a stopgap until the
   real landing page exists. Browsers cache a 301 aggressively and will keep sending
   people to Gumroad long after the page is live, including for visitors you can never
   contact to tell them to clear it.
8. **Test `https://aiapprentice.io`** from a browser that has never visited it.

**Worth doing while you are in there:** turn on the Gumroad follow page. It collects
emails with no infrastructure on your side, and it is the Book II launch list the
description already promises people. The dashboard lists it as "Build your tribe".

Afterwards: the price genuinely becomes $21.50 on 1 January. Book I buyers are the
launch list for *Building AI Applications* — that is what the description promises them,
and the reason Gumroad was chosen over Leanpub.
