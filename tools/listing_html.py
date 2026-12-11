"""Render the storefront description as HTML you can paste with formatting.

    python tools/listing_html.py

Gumroad's description field is a rich-text editor, not a Markdown one: paste
Markdown into it and the asterisks and dashes arrive as literal characters.
Pasting from a rendered browser page carries the formatting across instead.

Writes build/listing-description.html. Open it, select all, copy, paste.
listing.md stays the source of truth -- edit there and re-run this.
"""
import re
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LISTING = ROOT / "books/book-1-foundations/listing.md"
OUT = ROOT / "build/listing-description.html"


def pandoc():
    found = shutil.which("pandoc")
    if found:
        return found
    for candidate in [
        Path.home() / "AppData/Local/Pandoc/pandoc.exe",
        Path("C:/Program Files/Pandoc/pandoc.exe"),
    ]:
        if candidate.is_file():
            return str(candidate)
    sys.exit("pandoc not found -- winget install JohnMacFarlane.Pandoc")


def description(text):
    """Everything between the Description heading and the next rule."""
    m = re.search(r"^## Description\n(.*?)^---$", text, re.S | re.M)
    if not m:
        sys.exit("No '## Description' section found in listing.md")
    return m.group(1).strip()


def main():
    body = description(LISTING.read_text(encoding="utf-8"))
    OUT.parent.mkdir(parents=True, exist_ok=True)

    # Plain styling on purpose. Gumroad keeps the structure -- headings, bold,
    # lists, links -- and applies its own theme, so anything fancier is lost.
    css = (
        "body{font:16px/1.6 -apple-system,Segoe UI,sans-serif;"
        "max-width:40em;margin:3em auto;padding:0 1.5em;color:#26292B}"
        "h2,h3{font-size:1.1em;margin-top:1.8em}"
        "hr{border:0;border-top:1px solid #D8DCE0;margin:2.5em 0}"
        ".hint{background:#FDF8EC;border-left:3px solid #F0B323;"
        "padding:0.8em 1em;font-size:0.9em;color:#5A6269}"
    )
    hint = (
        '<p class="hint">Select everything below the line, copy, and paste into '
        "Gumroad's description field. Formatting carries over; Markdown pasted "
        "straight from listing.md would not.</p><hr>"
    )

    subprocess.run(
        [pandoc(), "--from=markdown", "--to=html", "--standalone",
         f"--metadata=title:AI Apprentice Foundations — storefront description",
         f"--css=data:text/css,{css}",
         "--output", str(OUT)],
        input=body,
        text=True, encoding="utf-8", check=True,
    )

    # pandoc's --css wants a URL; simpler to inject the style and the note here.
    html = OUT.read_text(encoding="utf-8")
    html = html.replace("</head>", f"<style>{css}</style></head>", 1)
    html = html.replace("<body>", f"<body>{hint}", 1)
    OUT.write_text(html, encoding="utf-8")

    print(f"  wrote {OUT.relative_to(ROOT)}")
    print("  open it, select below the rule, copy, paste into Gumroad")


if __name__ == "__main__":
    main()
