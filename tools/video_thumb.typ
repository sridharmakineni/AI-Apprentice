// YouTube video thumbnail — video 1, the seven stages.
//
//   typst compile --format png --ppi 254 tools/video_thumb.typ build/video-1-thumb.png
//
// 1280 x 720. YouTube shows it at about 360 x 202 in search results and 210 x 118
// in the sidebar, so the rule is three or four words at most, very large. Anything
// that needs reading at full size is wasted.
//
// No face, no arrows, no shocked expression. Those work and they work on a
// different audience -- an IT professional searching "stages of AI" is more likely
// to click something that looks like a reference than something that looks like
// entertainment. The restraint is the differentiator in that search result page.
//
// 12.8cm x 7.2cm at 254 ppi gives exactly 1280 x 720.

#let ink = rgb("#26292B")
#let accent = rgb("#F0B323")
#let muted = rgb("#8A939C")
#let sans = ("Segoe UI", "Calibri", "Arial")

#set page(width: 12.8cm, height: 7.2cm, margin: 0cm, fill: ink)
#set text(font: sans, fill: white)
#set par(justify: false)

// ---- the ladder, right, as texture rather than information ----------------
#place(right + horizon, dx: -0.75cm)[
  #let bar(w, tint) = box(width: w, height: 0.52cm, fill: tint, radius: 1.5pt)
  #stack(
    dir: ttb, spacing: 6pt,
    bar(4.1cm, rgb("#32373A")),
    pad(left: 0.42cm, bar(3.68cm, rgb("#383E43"))),
    pad(left: 0.84cm, bar(3.26cm, rgb("#454C52"))),
    pad(left: 1.26cm, bar(2.84cm, rgb("#5A5433"))),
    pad(left: 1.68cm, bar(2.42cm, rgb("#8A6E18"))),
  )
]

// ---- the number, which is the whole promise -------------------------------
#place(top + left, dx: 0.9cm, dy: 0.85cm)[
  #text(size: 15pt, fill: muted, weight: "bold", tracking: 3.2pt)[
    #upper("AI Apprentice")
  ]
]

#place(top + left, dx: 0.85cm, dy: 1.75cm)[
  #block(width: 7.4cm)[
    #set par(leading: 0.12em)
    #text(size: 54pt, weight: "bold", tracking: -2.2pt, fill: accent)[7]
    #text(size: 34pt, weight: "bold", tracking: -1.2pt)[ STAGES]
    #linebreak()
    #text(size: 34pt, weight: "bold", tracking: -1.2pt)[OF AI]
    #text(size: 34pt, weight: "bold", fill: accent)[.]
  ]
]

// ---- the qualifier --------------------------------------------------------
#place(bottom + left, dx: 0.9cm, dy: -0.95cm)[
  #block(width: 7.2cm)[
    #text(size: 14pt, fill: rgb("#C4C9CD"), weight: "bold")[
      Which one you actually need
    ]
  ]
]
