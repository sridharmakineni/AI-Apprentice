// Square thumbnail for the AI Apprentice series.
//
//   typst compile --format png --ppi 254 tools/thumb.typ build/thumb-book-1.png
//
// Gumroad's Library, Discover and Profile pages want a square image of at
// least 600x600. 12cm at 254 ppi is 1200x1200, which gives those pages room
// to downscale cleanly. Neither of the other two assets survives a square
// crop: the 1600x2560 cover loses its top and bottom, the 1920x1080 banner
// loses both ends of the title.
//
// Designed to be read small. The subtitle is deliberately shortened and the
// nesting reduced to a motif -- at Discover size, detail becomes noise.

#let ink = rgb("#26292B")
#let accent = rgb("#F0B323")
#let muted = rgb("#8A939C")
#let sans = ("Segoe UI", "Calibri", "Arial")

#let volume = "Book I of three"
#let title = "Foundations"
#let descriptor = "LLMs, Prompts & Python"

#set page(width: 12cm, height: 12cm, margin: 0cm, fill: ink)
#set text(font: sans, fill: white)

// ---- series mark ----------------------------------------------------------
#place(top + left, dx: 1.3cm, dy: 1.5cm)[
  #text(size: 10pt, fill: muted, weight: "bold", tracking: 4pt)[#upper("AI Apprentice")]
]

// ---- title, the one thing that must read at 300px -------------------------
#place(top + left, dx: 1.3cm, dy: 2.9cm)[
  #block(width: 10cm)[
    #set par(justify: false, leading: 0.28em)
    #text(size: 50pt, fill: accent, weight: "bold", tracking: -1.8pt)[
      #title#text(fill: white)[.]
    ]
  ]
]

// ---- descriptor -----------------------------------------------------------
#place(top + left, dx: 1.35cm, dy: 5.3cm)[
  #text(size: 13pt, fill: white, weight: "bold")[#descriptor]
]

// ---- the nesting, reduced to a motif --------------------------------------
// Positioned from the top and stacked with explicit spacing: nested blocks
// inherit default block spacing, which pushed this up into the descriptor.
#place(top + left, dx: 1.3cm, dy: 6.5cm)[
  #let bar(w, tint) = box(
    width: w, height: 0.42cm,
    fill: tint,
    stroke: (left: 2pt + accent),
    radius: 1pt,
  )
  #stack(
    dir: ttb,
    spacing: 5pt,
    bar(9.4cm, rgb("#32373A")),
    pad(left: 0.7cm, bar(8.7cm, rgb("#3C4247"))),
    pad(left: 1.4cm, bar(8.0cm, rgb("#5A5433"))),
    pad(left: 2.1cm, bar(7.3cm, rgb("#7A6520"))),
  )
]

// ---- volume ---------------------------------------------------------------
#place(bottom + left, dx: 1.3cm, dy: -1.3cm)[
  #stack(
    dir: ttb,
    spacing: 6pt,
    line(length: 1.8cm, stroke: 2.5pt + accent),
    text(size: 9pt, fill: accent, weight: "bold", tracking: 2.5pt)[#upper(volume)],
  )
]
