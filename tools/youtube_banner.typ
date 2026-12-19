// YouTube channel banner for AI Apprentice.
//
//   typst compile --format png --ppi 254 tools/youtube_banner.typ build/youtube-banner.png
//
// YouTube wants 2560 x 1440. Only a centred 1546 x 423 strip is guaranteed to be
// visible -- that is what a phone shows. Desktop shows roughly 2560 x 423, and a
// TV shows the whole 2560 x 1440. So everything that must be read lives inside
// the safe strip, and the rest of the canvas is background that can be cropped
// away without losing anything.
//
// 25.6cm x 14.4cm at 254 ppi gives exactly 2560 x 1440.
//
// This is the channel's banner, not the book's. The book's banner says
// "Foundations, Book I of three", which would make the channel look like it is
// about one book rather than the subject.

#let ink = rgb("#26292B")
#let accent = rgb("#F0B323")
#let muted = rgb("#8A939C")
#let sans = ("Segoe UI", "Calibri", "Arial")

#set page(width: 25.6cm, height: 14.4cm, margin: 0cm, fill: ink)
#set text(font: sans, fill: white)
#set par(justify: false)

// ---- the safe strip -------------------------------------------------------
// 1546 x 423 px = 15.46cm x 4.23cm, centred. Top-left corner therefore sits at
// ((25.6 - 15.46) / 2, (14.4 - 4.23) / 2) = (5.07cm, 5.085cm).
#let safe-x = 5.07cm
#let safe-y = 5.085cm

// ---- background: the ladder, far enough out to be cropped away ---------------
#place(top + left, dx: 1.1cm, dy: 1.3cm)[
  #let bar(w, tint) = box(width: w, height: 0.52cm, fill: tint, radius: 1pt)
  #stack(
    dir: ttb, spacing: 7pt,
    bar(3.4cm, rgb("#2E3235")),
    pad(left: 0.5cm, bar(2.9cm, rgb("#31363A"))),
    pad(left: 1.0cm, bar(2.4cm, rgb("#3A3C33"))),
  )
]
#place(bottom + right, dx: -1.1cm, dy: -1.3cm)[
  #let bar(w, tint) = box(width: w, height: 0.52cm, fill: tint, radius: 1pt)
  #stack(
    dir: ttb, spacing: 7pt,
    pad(left: 1.0cm, bar(2.4cm, rgb("#3A3C33"))),
    pad(left: 0.5cm, bar(2.9cm, rgb("#31363A"))),
    bar(3.4cm, rgb("#2E3235")),
  )
]

// ---- everything readable, inside the safe strip ---------------------------
#place(top + left, dx: safe-x, dy: safe-y + 0.18cm)[
  #text(size: 10pt, fill: muted, weight: "bold", tracking: 4.5pt)[
    #upper("AI Apprentice")
  ]
]

#place(top + left, dx: safe-x, dy: safe-y + 1.0cm)[
  #text(size: 38pt, weight: "bold", tracking: -1.4pt, fill: accent)[
    AI, explained properly#text(fill: white)[.]
  ]
]

#place(top + left, dx: safe-x + 0.05cm, dy: safe-y + 2.75cm)[
  #block(width: 15.2cm)[
    #set par(leading: 0.6em)
    #text(size: 13pt, fill: rgb("#C4C9CD"))[
      For people who work in IT, not research. No hype, no magic words.
    ]
    #linebreak()
    #v(1pt)
    #text(size: 12pt, fill: muted, weight: "bold")[aiapprentice.io]
  ]
]
