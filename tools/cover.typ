// Storefront cover for the AI Apprentice series.
//
//   typst compile --format png --ppi 254 tools/cover.typ build/cover-book-1.png
//
// 16cm x 25.6cm at 254 ppi lands on exactly 1600 x 2560 px, the 1:1.6 that
// Gumroad and every other storefront renders thumbnails at. The interior title
// page in book.typ is letter-shaped and cannot be cropped to this without
// cutting through the title.
//
// Artwork is the nesting from chapter 1 -- AI wrapping ML wrapping deep
// learning wrapping generative AI wrapping LLMs. It carries the series design
// and says something about the contents, which a plain field does not.

#let ink = rgb("#26292B")
#let accent = rgb("#F0B323")
#let muted = rgb("#8A939C")
#let sans = ("Segoe UI", "Calibri", "Arial")

// Per-book: II is teal, III magenta. Only these four lines change.
#let volume = "Book I"
#let title = "Foundations"
#let subtitle = "LLMs, Prompts, and Python\nfor Microsoft Developers"

#set page(width: 16cm, height: 25.6cm, margin: 0cm, fill: ink)
#set text(font: sans, fill: white)

// ---- artwork: the nesting, five rings, receding ---------------------------
#place(top + left, dx: 1.9cm, dy: 12.5cm)[
  #let ring(w, tint, label) = block(
    width: w,
    inset: (x: 11pt, y: 13pt),
    fill: tint,
    stroke: (left: 2.5pt + accent),
  )[
    #set par(justify: false)
    #text(size: 8.5pt, weight: "bold", tracking: 0.9pt, fill: white)[#upper(label)]
  ]

  #block(width: 12.2cm)[
    #ring(12.2cm, rgb("#32373A"), "Artificial intelligence")
    #v(9pt)
    #pad(left: 1.1cm, ring(10.0cm, rgb("#3A4044"), "Machine learning"))
    #v(9pt)
    #pad(left: 2.2cm, ring(7.8cm, rgb("#444B50"), "Deep learning"))
    #v(9pt)
    #pad(left: 3.3cm, ring(5.6cm, rgb("#5A5433"), "Generative AI"))
    #v(9pt)
    #pad(left: 4.4cm, ring(3.4cm, rgb("#7A6520"), "LLMs"))
  ]
]

// ---- series mark ----------------------------------------------------------
#place(top + left, dx: 1.9cm, dy: 2.5cm)[
  #text(size: 10pt, fill: muted, weight: "bold", tracking: 4pt)[#upper("AI Apprentice")]
]

// ---- title ----------------------------------------------------------------
#place(top + left, dx: 1.9cm, dy: 4.1cm)[
  #block(width: 12.6cm)[
    #set par(justify: false, leading: 0.3em)
    #text(size: 62pt, fill: accent, weight: "bold", tracking: -2pt)[
      #title#text(fill: white)[.]
    ]
  ]
]

// ---- subtitle -------------------------------------------------------------
#place(top + left, dx: 1.9cm, dy: 7.4cm)[
  #block(width: 11.5cm)[
    #set par(justify: false, leading: 0.62em)
    #text(size: 15pt, fill: white, weight: "bold")[#subtitle]
  ]
]

// ---- volume, sat on its own rule ------------------------------------------
#place(top + left, dx: 1.9cm, dy: 10.1cm)[
  #stack(
    dir: ttb,
    spacing: 7pt,
    line(length: 2.4cm, stroke: 2.5pt + accent),
    text(size: 10pt, fill: accent, weight: "bold", tracking: 3pt)[#upper(volume + " of three")],
  )
]

// ---- author ---------------------------------------------------------------
#place(bottom + left, dx: 1.9cm, dy: -2.3cm)[
  #stack(
    dir: ttb,
    spacing: 9pt,
    text(size: 17pt, fill: white, weight: "bold")[Sridhar Makineni],
    text(size: 10pt, fill: muted)[aiapprentice.io],
  )
]
