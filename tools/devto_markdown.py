"""Emit a post in dev.to's own front-matter format, ready to paste.

    python tools/devto_markdown.py posts/five-questions-ai-vendor.md

dev.to's API refuses article creation from new accounts with a bare 403, and
its markdown editor accepts the same front matter the API takes as JSON. This
converts a post plus its sidecar into that format so the first article can go
up by hand; once the account has standing, publish_devto.py takes over and
updates the same post by id.

The H1 is dropped because dev.to renders the title from front matter -- leaving
it in gives the published page two headings.
"""
import re
import sys
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parent.parent


def unwrap(text):
    """Join each paragraph onto one line.

    dev.to renders a single newline as a line break, so prose hard-wrapped at
    88 characters for the manuscript arrives on its page broken mid-sentence.
    Headings and rules are already one line; lists and code blocks would need
    care, and there are none in posts/ today -- add handling before there are.
    """
    out = []
    for block in text.split("\n\n"):
        block = block.strip("\n")
        if not block:
            continue
        if block.startswith("#") or block.strip() == "---":
            out.append(block)
        else:
            out.append(" ".join(line.strip() for line in block.split("\n")))
    return "\n\n".join(out) + "\n"


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)

    post = ROOT / sys.argv[1]
    sidecar = post.with_suffix(".publish.yml")
    if not sidecar.exists():
        sys.exit(f"No sidecar beside {post.name}")

    meta = yaml.safe_load(sidecar.read_text(encoding="utf-8"))
    body = post.read_text(encoding="utf-8")

    # dev.to shows the front-matter title as the page heading; a leading H1
    # would be a second one.
    body = re.sub(r"\A#\s+.*?\n+", "", body, count=1)
    body = unwrap(body)

    front = [
        "---",
        f"title: {meta['title']}",
        f"published: {str(bool(meta.get('published', False))).lower()}",
        f"tags: {', '.join(meta.get('tags', []))}",
    ]
    if meta.get("series"):
        front.append(f"series: {meta['series']}")
    if meta.get("canonical_url"):
        front.append(f"canonical_url: {meta['canonical_url']}")
    front.append("---")

    out = ROOT / "build" / f"{post.stem}.devto.md"
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text("\n".join(front) + "\n\n" + body.lstrip(), encoding="utf-8")

    print(f"  wrote {out.relative_to(ROOT)}")
    print("  paste the whole file into dev.to's markdown editor")
    print(f"  published: {meta.get('published', False)} — it will save as a draft"
          if not meta.get("published") else "  published: true — it will go LIVE")


if __name__ == "__main__":
    main()
