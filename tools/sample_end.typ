// The closing page of the free sample.
//
//   typst compile tools/sample_end.typ build/_sample-end.pdf
//
// us-letter to match the book exactly, so the appended page does not jump in a
// reader. Dark field like the chapter openers, so it reads as part of the book
// rather than an advert stapled to the end of one.
//
// Assembled into the sample by tools/build_sample.sh.

#let ink = rgb("#26292B")
#let accent = rgb("#F0B323")
#let muted = rgb("#8A939C")
#let sans = ("Segoe UI", "Calibri", "Arial")

#set page(paper: "us-letter", margin: 0cm, fill: ink)
#set text(font: sans, fill: white)
#set par(justify: false)

#place(left + top, dx: 2.6cm, dy: 5.2cm)[
  #text(size: 10pt, fill: accent, weight: "bold", tracking: 3pt)[
    #upper("End of sample")
  ]
  #v(1.1cm)
  #block(width: 13cm)[
    #set par(leading: 0.42em)
    #text(size: 34pt, fill: white, weight: "bold", tracking: -0.8pt)[
      There are forty more pages#text(fill: accent)[.]
    ]
  ]
  #v(0.9cm)
  #block(width: 12.4cm)[
    #set par(leading: 0.62em)
    #text(size: 11.5pt, fill: rgb("#C4C9CD"))[
      The rest of chapter 1 covers why hallucination cannot be patched out, what
      separates an agent from a chatbot, and five questions worth asking any vendor.

      Then: the fifteen percent of Python every AI SDK assumes you know. Tokens,
      context windows, temperature and embeddings — what you are billed for and what
      constrains your design. Prompting as specification writing, structured output,
      injection, and how to tell a working prompt from a lucky one.

      And four projects. They are the point; the chapters are scaffolding around them.
    ]
  ]
]

#place(left + top, dx: 2.6cm, dy: 16.3cm)[
  #block(
    width: 12.4cm,
    inset: (x: 14pt, y: 13pt),
    fill: rgb("#32373A"),
    stroke: (left: 3pt + accent),
    radius: 2pt,
  )[
    #text(size: 15pt, weight: "bold", fill: accent)[aiapprentice.io]
    #v(5pt)
    #set par(leading: 0.6em)
    #text(size: 10.5pt, fill: rgb("#C4C9CD"))[
      47 pages, PDF. Corrections and anything that has gone stale go into the next
      edition, which you get free.
    ]
  ]
]

#place(left + bottom, dx: 2.6cm, dy: -2.4cm)[
  #set par(leading: 0.5em)
  #text(size: 8.5pt, fill: muted)[
    AI Apprentice · Foundations · free sample
  ]
]
