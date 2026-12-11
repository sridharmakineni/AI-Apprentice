// Horizontal storefront banner for the AI Apprentice series.
//
//   typst compile --format png --ppi 254 tools/banner.typ build/banner-book-1.png
//
// Gumroad's cover carousel asks for horizontal images of at least 1280x720.
// tools/cover.typ is 1600x2560 -- the right shape for a thumbnail and the wrong
// shape here, where it would float in the middle of a wide frame. 19.2cm x
// 10.8cm at 254 ppi is 1920x1080, which is 16:9 and comfortably over the floor.
//
// Same ink, same accent, same type as the book, so the two read as one product.

#let ink = rgb("#26292B")
#let accent = rgb("#F0B323")
#let muted = rgb("#8A939C")
#let sans = ("Segoe UI", "Calibri", "Arial")

#let volume = "Book I of three"
#let title = "Foundations"
#let subtitle = "LLMs, Prompts, and Python for Microsoft Developers"

#set page(width: 19.2cm, height: 10.8cm, margin: 0cm, fill: ink)
#set text(font: sans, fill: white)

// ---- the nesting, laid on its side as a quiet backdrop --------------------
#place(right + horizon, dx: -1.2cm)[
  #let bar(w, tint) = block(
    width: w, height: 0.68cm,
    fill: tint,
    stroke: (left: 2pt + accent),
    radius: 1pt,
  )
  #block[
    #bar(6.2cm, rgb("#32373A"))
    #v(6pt)
    #pad(left: 0.6cm, bar(5.6cm, rgb("#3A4044")))
    #v(6pt)
    #pad(left: 1.2cm, bar(5.0cm, rgb("#444B50")))
    #v(6pt)
    #pad(left: 1.8cm, bar(4.4cm, rgb("#5A5433")))
    #v(6pt)
    #pad(left: 2.4cm, bar(3.8cm, rgb("#7A6520")))
  ]
]

// ---- series mark ----------------------------------------------------------
#place(top + left, dx: 1.5cm, dy: 1.5cm)[
  #text(size: 9pt, fill: muted, weight: "bold", tracking: 3.5pt)[#upper("AI Apprentice")]
]

// ---- title ----------------------------------------------------------------
#place(top + left, dx: 1.5cm, dy: 2.7cm)[
  #text(size: 42pt, fill: accent, weight: "bold", tracking: -1.5pt)[
    #title#text(fill: white)[.]
  ]
]

// ---- subtitle -------------------------------------------------------------
#place(top + left, dx: 1.5cm, dy: 5.2cm)[
  #block(width: 9.2cm)[
    #set par(justify: false, leading: 0.6em)
    #text(size: 13pt, fill: white, weight: "bold")[#subtitle]
  ]
]

// ---- volume ---------------------------------------------------------------
#place(bottom + left, dx: 1.5cm, dy: -1.5cm)[
  #stack(
    dir: ttb,
    spacing: 6pt,
    line(length: 2cm, stroke: 2.5pt + accent),
    text(size: 9pt, fill: accent, weight: "bold", tracking: 2.5pt)[#upper(volume)],
  )
]
