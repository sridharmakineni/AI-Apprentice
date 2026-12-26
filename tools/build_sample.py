"""Build the free sample from the built book.

    python tools/build_sample.py

Pages come out of the real PDF rather than being typeset separately, so the
sample IS the book: same typesetting, same diagrams, no second source to drift.
Run tools/build_book.sh first.

Pages 1-10 are the title, the contents, the front matter saying who the book is
for, chapter 1's opener, the nesting diagram, and the automation-versus-machine-
learning distinction. It stops mid-chapter on purpose, before the payoff, and
closes on one page rendered from tools/sample_end.typ.

Ten of forty-seven is more than Amazon's ten percent, deliberately: three of
those pages are front matter that is marketing anyway, and a sample too short to
judge the writing by is worth nothing.

This replaced a pdfseparate/pdfunite/pdftocairo pipeline. That worked, but
pdfunite does not deduplicate font objects -- the joined file came out at 5.1 MB,
seven times the whole book -- and the pdftocairo pass that fixed the size dropped
the document metadata, leaving the sample untitled in a reader. pypdf does both
correctly in one pass.
"""
import subprocess
import sys
from pathlib import Path

from pypdf import PdfReader, PdfWriter

ROOT = Path(__file__).resolve().parent.parent
BOOK = ROOT / "build" / "AI-Apprentice-Foundations.pdf"
END_SRC = ROOT / "tools" / "sample_end.typ"
END_PDF = ROOT / "build" / "_sample-end.pdf"
OUT = ROOT / "site" / "AI-Apprentice-Foundations-sample.pdf"

LAST_PAGE = 10


def typst():
    local = Path(
        subprocess.run(["cygpath", "-u", "/"], capture_output=True, text=True).stdout
        or "/"
    )
    candidates = [
        Path.home()
        / "AppData/Local/Microsoft/WinGet/Packages"
        / "Typst.Typst_Microsoft.Winget.Source_8wekyb3d8bbwe"
        / "typst-x86_64-pc-windows-msvc/typst.exe",
    ]
    for c in candidates:
        if c.is_file():
            return str(c)
    return "typst"  # on PATH, or fail loudly


def main():
    if not BOOK.is_file():
        sys.exit(f"No book at {BOOK} — run tools/build_book.sh first")

    subprocess.run([typst(), "compile", str(END_SRC), str(END_PDF)], check=True)

    book = PdfReader(BOOK)
    end = PdfReader(END_PDF)
    writer = PdfWriter()

    for page in book.pages[:LAST_PAGE]:
        writer.add_page(page)
    for page in end.pages:
        writer.add_page(page)

    # Carry the book's identity across. Without this the sample is "untitled" in
    # every reader and PDF library it lands in -- the same gap that was fixed on
    # the book itself, and just as easy to miss.
    writer.add_metadata({
        "/Title": "AI Apprentice: Foundations — free sample",
        "/Author": "Sridhar Makineni",
        "/Subject": "The first ten pages. The full book is at aiapprentice.io",
        "/Creator": "aiapprentice.io",
    })

    OUT.parent.mkdir(parents=True, exist_ok=True)
    with OUT.open("wb") as f:
        writer.write(f)

    END_PDF.unlink(missing_ok=True)

    check = PdfReader(OUT)
    size_kb = OUT.stat().st_size / 1024
    print(f"  {OUT.relative_to(ROOT)}")
    print(f"    {len(check.pages)} pages, {size_kb:.0f} KB")
    print(f"    title : {check.metadata.title}")
    print(f"    author: {check.metadata.author}")


if __name__ == "__main__":
    main()
