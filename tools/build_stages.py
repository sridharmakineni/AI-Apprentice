"""Generate the Stages of AI pages from site/data/stages-of-ai.json.

    python tools/build_stages.py

Writes site/stages/index.html plus one page per stage listed in DEEP. The JSON
is the single source of truth: edit it, re-run this, commit the output.

Static HTML rather than client-side rendering, deliberately. The whole point of
publishing the guide is that search engines index it, and a page assembled by
JavaScript gives them nothing to read.

Which stages get a full page is an editorial decision, not a property of the
content, so it lives here rather than in the JSON. Same for which book belongs
to which stage -- four of the seven recommend nothing of ours, which is what
makes the other recommendations worth believing.
"""
import html
import json
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / "site" / "data" / "stages-of-ai.json"
OUT = ROOT / "site" / "stages"

SITE = "https://aiapprentice.io"
GUMROAD = "https://unoquest66.gumroad.com/l/ai-apprentice-foundations"

# Stages that earn a page of their own. 1 is history, 6 and 7 do not exist yet;
# all three stay as entries on the overview.
DEEP = {
    2: "2-machine-learning",
    3: "3-deep-learning",
    4: "4-generative-ai",
    5: "5-agentic-ai",
}

# What we honestly have for each stage. Empty means empty -- say so.
BOOKS = {
    4: {
        "title": "Foundations",
        "sub": "LLMs, Prompts, and Python for Microsoft Developers",
        "blurb": "This stage is what the first book covers, on the Microsoft stack and "
                 "for people who work in IT rather than research. Tokens, context "
                 "windows, temperature and embeddings; prompts that produce output your "
                 "code can parse; and how to tell whether a prompt actually works. Four "
                 "chapters, four projects, 47 pages.",
        "cta": "Buy Foundations",
        "href": GUMROAD,
        "price": True,
        "after": "<strong>Building AI Applications</strong> goes further into this stage "
                 "— chatbots, vector search and RAG on Azure. It is written next.",
    },
    5: {
        "title": "Agents in Production",
        "sub": "Tool Calling, MCP, LangGraph, and Azure AI Foundry",
        "blurb": "Book III of the series covers this stage directly. It is written after "
                 "<em>Building AI Applications</em> and is not out yet.",
        "cta": None,
        "href": None,
        "price": False,
        "after": "Start with <a href=\"4-generative-ai.html\">Stage 4</a>: nothing in "
                 "agentic AI makes sense until prompting, grounding and evaluation do.",
    },
}

NOTHING = (
    "<strong>We have nothing of our own for this stage, and that is the honest "
    "answer.</strong> The free courses listed above are the ones worth your time — "
    "they are better than anything we would write here. The AI Apprentice books "
    "start at Stage 4."
)


def esc(s):
    return html.escape(str(s), quote=True)


def slugify(s):
    return re.sub(r"[^a-z0-9]+", "-", str(s).lower()).strip("-")


def shell(title, description, body, depth=1, canonical="", share_image=""):
    """Page chrome. depth is how many levels below site root the file sits."""
    up = "../" * depth
    share_image = share_image or f"{SITE}/banner.png"
    return f"""<!DOCTYPE html>
<html lang="en-CA">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{esc(title)}</title>
<meta name="description" content="{esc(description)}">
<meta property="og:title" content="{esc(title)}">
<meta property="og:description" content="{esc(description)}">
<meta property="og:type" content="article">
<meta property="og:site_name" content="AI Apprentice">
{f'<meta property="og:url" content="{esc(canonical)}">' if canonical else ''}
<meta property="og:image" content="{esc(share_image)}">
<meta name="twitter:card" content="summary_large_image">
<meta name="twitter:image" content="{esc(share_image)}">
{f'<link rel="canonical" href="{esc(canonical)}">' if canonical else ''}
<link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 32 32'%3E%3Crect width='32' height='32' rx='6' fill='%2326292B'/%3E%3Ccircle cx='16' cy='16' r='7' fill='%23F0B323'/%3E%3C/svg%3E">
<link rel="stylesheet" href="{up}style.css">
</head>
<body>

<div class="topbar">
  <div class="wrap">
    <a class="brand" href="{up}index.html">AI APPRENTICE</a>
    <nav>
      <a href="{up}stages/index.html">Stages</a>
      <a href="{up}index.html#book">The book</a>
    </nav>
  </div>
</div>

{body}

<footer>
  <div class="wrap">
    <p>Part of <a href="{up}index.html">AI Apprentice</a>, a three-book series on
    building AI systems for people who work in IT. Corrections and anything that has
    gone stale: <a href="mailto:hello@aiapprentice.io">hello@aiapprentice.io</a>.</p>
    <p style="margin-top:1.2rem">© 2026 Sridhar Makineni. Not affiliated with Microsoft,
    Anthropic, OpenAI, Google or any provider named on this site. Courses and books are
    listed by title only — check current availability and pricing yourself.</p>
  </div>
</footer>

</body>
</html>
"""


def table(caption, headers, rows):
    head = "".join(f"<th>{esc(h)}</th>" for h in headers)
    body = "".join(
        "<tr>" + "".join(f"<td>{c}</td>" for c in row) + "</tr>" for row in rows
    )
    cap = f"<caption>{esc(caption)}</caption>" if caption else ""
    return (f'<div class="tablewrap"><table>{cap}<thead><tr>{head}</tr></thead>'
            f"<tbody>{body}</tbody></table></div>")


# ---------------------------------------------------------------- stage page
def stage_page(stage, prev_link, next_link):
    sid = stage["id"]
    name = stage["title"].split(":", 1)[1].strip()
    snap = stage["snapshot"]
    parts = []

    parts.append(f"""<div class="pagehead">
  <div class="wrap">
    <p class="eyebrow">STAGE {sid} OF SEVEN</p>
    <h1>{esc(name)}<span class="stop">.</span></h1>
    <p class="standfirst">{esc(snap['Definition'])}</p>
    <p class="era">{esc(stage['era'])}</p>
  </div>
</div>""")

    rows = "".join(
        f"<div><dt>{esc(k)}</dt><dd>{esc(v)}</dd></div>" for k, v in snap.items()
        if k != "Definition"
    )
    parts.append(f'<section><div class="wrap"><h2>At a glance</h2>'
                 f'<dl class="snapshot">{rows}</dl></div></section>')

    parts.append('<section><div class="wrap"><h2>The concepts</h2>' + table(
        "", ["Term", "What it means", "Example"],
        [(f"<strong>{esc(c['term'])}</strong>", esc(c["plain_meaning"]), esc(c["example"]))
         for c in stage["key_concepts"]]) + "</div></section>")

    parts.append('<section><div class="wrap"><h2>Where it is already used</h2>' + table(
        "", ["Where", "What it does", "Why it helps"],
        [(f"<strong>{esc(e['where_used'])}</strong>", esc(e["what_it_does"]), esc(e["benefit"]))
         for e in stage["real_world_examples"]]) + "</div></section>")

    steps = "".join(
        f'<li><div class="when">{esc(s["when"])}</div><div><h3>{esc(s["focus"])}</h3>'
        f'<p>{esc(s["activities"])}</p>'
        f'<p class="outcome">→ {esc(s["outcome"])}</p></div></li>'
        for s in stage["learning_path"])
    parts.append(f'<section><div class="wrap"><h2>How to learn it</h2>'
                 f'<ol class="timeline">{steps}</ol></div></section>')

    parts.append('<section><div class="wrap"><h2>Resources</h2>' + table(
        "Listed by title and provider only — check availability and pricing yourself.",
        ["Resource", "Type", "Why it helps"],
        [(f"<strong>{esc(r['resource'])}</strong>", esc(r["type"]), esc(r["why_it_helps"]))
         for r in stage["resources"]]) + "</div></section>")

    cards = "".join(
        f'<div class="card"><span class="lvl">{esc(p["level"])}</span>'
        f'<h3>{esc(p["project"])}</h3><p>{esc(p["how_to_build"])}</p>'
        f'<p class="outcome" style="color:var(--muted);font-size:.84rem">'
        f'Shows: {esc(p["skill_demonstrated"])}</p></div>'
        for p in stage["projects"])
    parts.append(f'<section><div class="wrap"><h2>Build something</h2>'
                 f'<div class="cards">{cards}</div></div></section>')

    parts.append('<section><div class="wrap"><h2>What it is worth at work</h2>' + table(
        "", ["Skill area", "How it applies"],
        [(f"<strong>{esc(s['skill_area'])}</strong>", esc(s["how_it_applies"]))
         for s in stage["skills"]]) + "</div></section>")

    parts.append('<section><div class="wrap"><h2>What goes wrong</h2>' + table(
        "", ["Pitfall", "Why it matters", "What to do"],
        [(f"<strong>{esc(p['pitfall'])}</strong>", esc(p["why_it_matters"]), esc(p["how_to_handle"]))
         for p in stage["pitfalls"]]) + "</div></section>")

    checks = "".join(
        f'<details><summary>{esc(c["question"])}</summary><p>{esc(c["answer_hint"])}</p></details>'
        for c in stage["self_check"])
    parts.append(f'<section><div class="wrap"><h2>Check yourself</h2>{checks}</div></section>')

    # ---- the honest book block
    b = BOOKS.get(sid)
    if b:
        cta = ""
        if b["cta"]:
            price = ('<span class="price"><b>$15 USD</b>'
                     '<span class="was">$21.50</span></span>') if b["price"] else ""
            cta = f'<p><a class="btn" href="{esc(b["href"])}">{esc(b["cta"])}</a>{price}</p>'
        after = f'<p style="margin-top:1rem">{b["after"]}</p>' if b.get("after") else ""
        block = (f'<div class="book"><h3>{esc(b["title"])}</h3>'
                 f'<p style="color:var(--muted);font-family:var(--sans);font-size:.88rem;'
                 f'margin-bottom:.8rem">{esc(b["sub"])}</p>'
                 f'<p>{b["blurb"]}</p>{cta}{after}</div>')
    else:
        block = f'<div class="book none"><p>{NOTHING}</p></div>'
    parts.append(f'<section><div class="wrap"><h2>Going deeper</h2>{block}'
                 f'<div class="pager">{prev_link}{next_link}</div></div></section>')

    return shell(
        f"{name} — Stage {sid} of AI | AI Apprentice",
        snap["Definition"],
        "\n".join(parts),
        depth=1,
        canonical=f"https://aiapprentice.io/stages/{DEEP[sid]}.html",
    )


# ------------------------------------------------------------- overview page
def overview_page(data):
    parts = []
    parts.append("""<div class="pagehead">
  <div class="wrap">
    <p class="eyebrow">THE LADDER</p>
    <h1>Seven stages of AI<span class="stop">.</span></h1>
    <p class="standfirst">What each stage actually is, what it is used for, how to
    learn it, and what it is worth at work. Most people reading this need stages 4
    and 5 — but it helps to know what the others are, because vendors use all seven
    words interchangeably.</p>
  </div>
</div>""")

    items = []
    for row in data["overview"]:
        n = row["#"]
        slug = DEEP.get(n)
        name = row["Stage"]
        heading = (f'<a href="{slug}.html">{esc(name)}</a>' if slug else esc(name))
        cls = " has-book" if n in BOOKS else ""
        items.append(
            f'<li class="{cls.strip()}"><div class="num">{n}</div><div>'
            f"<h3>{heading}</h3><p>{esc(row['Definition'])}</p>"
            f'<p class="meta">{esc(row["Era"])}'
            + (" · full guide" if slug else " · overview only")
            + (" · covered by the books" if n in BOOKS else "")
            + "</p></div></li>")
    parts.append(f'<section><div class="wrap"><h2>The seven stages</h2>'
                 f'<ol class="ladder">{"".join(items)}</ol></div></section>')

    parts.append('<section><div class="wrap"><h2>A practical order to learn in</h2>'
                 "<p>Not the historical order. This is the sequence that pays off "
                 "fastest if you are starting today.</p>" + table(
                     "", ["Step", "Focus", "Time", "What you gain", "Project"],
                     [(f'<strong>{r["Step"]}. {esc(r["Focus Area"])}</strong>',
                       esc(r["Free / Low-Cost Resources"]),
                       esc(r["Suggested Time"]),
                       esc(r["Skill You Gain"]),
                       esc(r["Portfolio Project"]))
                      for r in data["learning_roadmap"]]) + "</div></section>")

    parts.append('<section><div class="wrap"><h2>How the terms nest</h2>'
                 "<p>These are not seven separate technologies. Each sits inside the "
                 "one before it, which is why people use the words interchangeably and "
                 "why that causes so much confusion.</p>" + table(
                     "", ["Layer", "What it means", "Example"],
                     [(f'<strong>{esc(r["Layer"])}</strong>', esc(r["Meaning"]), esc(r["Example"]))
                      for r in data["ai_hierarchy"]]) + "</div></section>")

    parts.append('<section><div class="wrap"><h2>Two other ways people slice it</h2>'
                 + table("By capability", ["Type", "What it means", "Status today"],
                         [(f'<strong>{esc(r["Type"])}</strong>', esc(r["Definition"]),
                           esc(r["Status Today"])) for r in data["types_by_capability"]])
                 + '<div style="height:2rem"></div>'
                 + table("By functionality", ["Type", "What it means", "Status today"],
                         [(f'<strong>{esc(r["Type"])}</strong>', esc(r["Definition"]),
                           esc(r["Status Today"])) for r in data["types_by_functionality"]])
                 + "</div></section>")

    return shell(
        "The seven stages of AI — a learning guide | AI Apprentice",
        "What each stage of AI actually is, how to learn it, and what it is worth at "
        "work. Rule-based systems through machine learning, deep learning, generative "
        "AI, agents, AGI and ASI.",
        "\n".join(parts),
        depth=1,
        canonical="https://aiapprentice.io/stages/",
    )


def main():
    data = json.loads(DATA.read_text(encoding="utf-8"))
    OUT.mkdir(parents=True, exist_ok=True)

    (OUT / "index.html").write_text(overview_page(data), encoding="utf-8")
    print("  site/stages/index.html")

    ordered = sorted(DEEP)
    for sid in ordered:
        stage = next(s for s in data["stages"] if s["id"] == sid)
        i = ordered.index(sid)
        prev = (f'<a href="{DEEP[ordered[i-1]]}.html">← Stage {ordered[i-1]}</a>'
                if i else '<a href="index.html">← All stages</a>')
        nxt = (f'<a href="{DEEP[ordered[i+1]]}.html">Stage {ordered[i+1]} →</a>'
               if i < len(ordered) - 1 else '<a href="index.html">All stages →</a>')
        (OUT / f"{DEEP[sid]}.html").write_text(stage_page(stage, prev, nxt), encoding="utf-8")
        print(f"  site/stages/{DEEP[sid]}.html")


if __name__ == "__main__":
    main()
