# Building AI Applications — outline

**Chatbots, Vector Search, and RAG on Azure.** Book II of three, weeks 5–8, $29.

Written before any prose, because Book I's shape came from deciding this first and
the chapters only worked once the projects were settled.

## The promise, as already made

The Gumroad listing and the site both tell buyers this book covers chatbots, vector
search and RAG on Azure. That is a commitment, not a starting point — buyers of Book
I were told it comes next and that they get a discount code when it ships.

## What the reader has at the end

**A question-answering system over their own documents that cites its sources and
refuses when the answer is not in them.** Running on Azure, with an evaluation set
proving it works.

One system, accumulated across four chapters, not four unrelated builds. That is the
difference between a book someone finishes and a book someone skims: by chapter 3
they have something half-working that they want to finish.

## Where it picks up from Book I

Book I ends with a reader who can specify a prompt, get parseable output, and tell
whether a prompt works. It does **not** leave them able to call an API, handle a rate
limit, or put a document anywhere.

So chapter 1 starts at the first line of real code, and assumes:

- Python at Book I chapter 2's level — dicts, functions, `.get()`, error handling
- Tokens, context windows, temperature, embeddings as concepts (Book I ch3)
- Prompting and evaluation as a discipline (Book I ch4)

It does not assume Azure. Anything Azure-specific gets taught here.

---

## Chapter 1 — Calling the model for real

Book I explained what a model does. This is the first chapter where something runs.

- Authenticating with Entra ID and managed identity, not keys. Book I chapter 3 said
  to do this; here it is actually done, including the local-development case where
  managed identity is not available
- Deployment names versus model names, and the 404 that follows from confusing them
- The response shape, properly: `choices`, `usage`, `finish_reason` — and why
  `finish_reason` is the field people ignore until it bites
- **Retries and backoff.** A 429 is normal operating behaviour, not an error. Code
  that treats it as exceptional works in testing and fails on launch day
- Streaming, and when not to use it
- Counting what you spent, from `usage`, per call

**Project: a cost-aware CLI.** Send prompts, print the answer, and print what the
call cost in tokens and dollars. Then run it over fifty real inputs and compare the
total against the chapter 3 estimate from Book I.

*Why this project:* it makes cost concrete on day one, and the gap between estimate
and reality is the lesson.

## Chapter 2 — Getting documents in

The chapter that decides whether the whole system works, and the one most tutorials
skip in a paragraph.

- Why you cannot put 50,000 PDFs in a prompt — the economic argument from Book I
  chapter 3, now with the alternative
- Extracting text from real files, including the ones that fight back: scanned PDFs,
  tables, headers repeating on every page
- **Chunking.** Fixed size, by paragraph, by heading, with overlap. What each does to
  retrieval quality, demonstrated rather than asserted
- The 8,192-token embedding limit and what it forces
- Embedding a corpus: batching, the 300,000-token aggregate limit, and the HTTP 400
  that catches people batching for efficiency
- Storing vectors: Azure AI Search, and honestly when a single file of numpy arrays
  is enough instead

**Project: index a real corpus.** Take 50–200 documents you are allowed to use. Chunk
them three different ways. Record chunk counts, embedding cost and time for each.

*Why this project:* chunking strategy is the most consequential decision in a RAG
system and the only way to understand it is to do it three times and compare.

## Chapter 3 — Grounding, retrieval and citation

Where it becomes a system rather than a script.

- Retrieval: vector search, keyword search, and why hybrid beats either
- How many chunks to retrieve — a cost decision as much as a quality one, with the
  arithmetic from Book I chapter 3 applied
- Reranking, and whether it earns its latency
- **The prompt that grounds an answer.** Book I chapter 4's refusal path, now with
  real retrieved context behind it
- Citations: making the model name its sources, and verifying in code that the
  sources it named are ones it was actually given
- What happens when retrieval returns nothing relevant — the failure mode that
  produces confident invention

**Project: the assistant answers, and cites.** End to end over the corpus from
chapter 2. Must refuse when the answer is not in the documents, and every claim must
carry a source you can check.

*Why this project:* a system that cites is verifiable; one that does not is a demo.

## Chapter 4 — Knowing whether it works

The chapter that separates people who ship from people who demo, as Book I chapter 4
was for prompts.

- Building an evaluation set for retrieval: questions, the documents that should be
  retrieved, the answers that should come back
- Retrieval metrics without the jargon — did the right chunk come back, and where in
  the ranking
- Answer quality: exact match where there is one, a rubric where there is not, and
  LLM-as-judge with its limitations stated plainly
- **Measuring refusal.** A system that never refuses is broken; test the questions
  your documents cannot answer
- Azure AI Foundry evaluation, and what it does that a spreadsheet does not
- Regression: the same set run after a model change, because prompts that worked stop
  working

**Project: evaluate and improve.** Twenty real questions with expected sources.
Baseline score. Change one thing — chunk size, retrieval count, the prompt. Re-run.
Report what moved and what did not.

*Why this project:* it is the same loop as Book I chapter 4, applied to a system
instead of a prompt, and it is the only honest answer to "is it any good?"

---

## Shape and constraints

**Length.** Target 13,000–15,000 words of prose. Book I is 11,758 across four
chapters and ran to 47 pages; this one carries more code so it will run longer per
word. Aim for roughly 60 pages.

**Keep Bruno and Willie.** Introduced in Book I's front matter. Willie's policy
questions are exactly the grounded-Q&A case this book builds, so the continuity is
useful rather than decorative.

**Every Python claim verified**, as in Book I chapter 2. `tools/verify_claims.py`
needs extending for this book's claims, and the front matter should only promise it
once that is true — Book I's front matter promised it for a fortnight before the
check actually ran in CI.

**Diagrams in typst**, the same four or five as Book I: the retrieval loop, chunking
strategies compared, the vector space, what a grounded prompt is made of.

**Where numbers will date.** Model names, prices, context limits and the Azure
service names. Say to look them up rather than printing them, as Book I does.

## Decisions still open

- **Azure AI Search or something smaller?** Search is the real answer for production
  and adds cost and setup the reader may not want in week 6. Possibly teach both: a
  local store for the learning, Search for the deployment.
- **Which model.** The book should not name a specific deployment, but the examples
  need something. Probably write against the API shape rather than a model name.
- **How much Foundry.** Evaluation lives there and it is genuinely good, but it is
  also Book III's territory. Chapter 4 should mention it and not depend on it.

## Order of work

1. This outline, agreed
2. `gates.yml` weeks 5–8, so the structure exists before the prose
3. Chapter 3 first, not chapter 1 — it is the hardest and the one the book is
   actually about. If it works the rest follows; if it does not, the outline is wrong
4. Then 2, then 4, then 1 last, since chapter 1 is mostly setup and easiest to write
   once the rest is settled
