// Channel avatar for AI Apprentice.
//
//   typst compile --format png --ppi 254 tools/avatar.typ build/avatar.png
//
// 800 x 800. YouTube wants at least 98 x 98 and renders it as a circle, but it
// shows at roughly 48 px beside comments and in search. So this has to be one
// legible mark, not a design -- the book's square thumbnail carries three lines
// of text and becomes a smear at that size.
//
// The mark is the series device: the amber full stop that ends "Foundations.",
// "aiapprentice.io" and the site's favicon. "AI" plus that stop reads at 48 px
// and ties the channel to everything else without naming one book.
//
// 8cm at 254 ppi is 800 px: 8cm is 3.15in, and 3.15 x 254 = 800.

#let ink = rgb("#26292B")
#let accent = rgb("#F0B323")

#set page(width: 8cm, height: 8cm, margin: 0cm, fill: ink)
#set text(font: ("Segoe UI", "Calibri", "Arial"), fill: white)

// Centred as a unit: the glyphs plus the stop, not the glyphs alone, so the
// mark sits visually central once YouTube crops it to a circle.
#place(center + horizon, dy: -0.1cm)[
  #text(size: 112pt, weight: "bold", tracking: -5pt)[
    AI#text(fill: accent)[.]
  ]
]
