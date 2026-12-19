// LinkedIn document carousel — the seven stages of AI.
//
//   typst compile tools/carousel.typ build/seven-stages-carousel.pdf
//
// LinkedIn renders an uploaded PDF as swipeable slides. Those reach further than
// link posts because people stay on-platform, which is the whole reason to use
// the format rather than just posting the URL.
//
// 1920x1080 pages: LinkedIn's document viewer is landscape, and 16:9 is what it
// shows without letterboxing. Type is sized to be read on a phone at roughly a
// third of that, so nothing here is small.
//
// Same ink, amber and type as the book and the site, so all three read as one
// thing. The last slide is the only one that sells anything.

#let ink = rgb("#26292B")
#let accent = rgb("#F0B323")
#let muted = rgb("#8A939C")
#let dim = rgb("#C4C9CD")
#let sans = ("Segoe UI", "Calibri", "Arial")

#set page(width: 19.2cm, height: 10.8cm, margin: 0cm, fill: ink)
#set text(font: sans, fill: white)
#set par(justify: false)

// ---- furniture ------------------------------------------------------------
#let slide(n, body) = page[
  #place(top + left, dx: 1.6cm, dy: 1.1cm)[
    #text(size: 8.5pt, fill: muted, weight: "bold", tracking: 3.5pt)[
      #upper("AI Apprentice")
    ]
  ]
  #place(bottom + left, dx: 1.6cm, dy: -0.9cm)[
    #text(size: 8pt, fill: muted)[aiapprentice.io]
  ]
  #place(bottom + right, dx: -1.6cm, dy: -0.9cm)[
    #text(size: 8pt, fill: muted, weight: "bold")[#n / 10]
  ]
  #body
]

#let heading-xl(s, sub: none) = {
  place(top + left, dx: 1.6cm, dy: 2.6cm)[
    #block(width: 16cm)[
      #set par(leading: 0.3em)
      #text(size: 40pt, weight: "bold", tracking: -1.4pt, fill: accent)[#s]
    ]
  ]
  if sub != none {
    place(top + left, dx: 1.65cm, dy: 6.1cm)[
      #block(width: 15cm)[
        #set par(leading: 0.62em)
        #text(size: 15pt, fill: white, weight: "bold")[#sub]
      ]
    ]
  }
}

#let heading-m(s) = place(top + left, dx: 1.6cm, dy: 2.5cm)[
  #block(width: 16cm)[
    #set par(leading: 0.34em)
    #text(size: 28pt, weight: "bold", tracking: -0.8pt, fill: accent)[#s]
  ]
]

#let body-text(s, dy: 4.6cm, size: 14pt, width: 15.2cm) = place(
  top + left, dx: 1.65cm, dy: dy,
)[
  #block(width: width)[
    #set par(leading: 0.68em)
    #text(size: size, fill: dim)[#s]
  ]
]

// a labelled rung, used on the ladder slides
#let rung(n, label, note, lit) = grid(
  columns: (1cm, 1fr),
  align: (left + horizon, left + horizon),
  text(size: 13pt, weight: "bold", fill: if lit { accent } else { rgb("#4A5157") })[#n],
  block(
    width: 100%,
    inset: (x: 10pt, y: 5pt),
    fill: if lit { rgb("#3A3C33") } else { rgb("#32373A") },
    stroke: (left: 2.5pt + (if lit { accent } else { rgb("#464D53") })),
    radius: 2pt,
  )[
    #text(size: 11.5pt, weight: "bold", fill: white)[#label]
    #h(0.4em)
    #text(size: 9.5pt, fill: muted)[#note]
  ],
)

// ======================================================================== 1
#slide(1)[
  #heading-xl(
    [Seven stages of AI#text(fill: white)[.]],
    sub: [Vendors use all seven words interchangeably. Here is what each one
          actually means — and which one you probably need.],
  )
  #place(bottom + left, dx: 1.6cm, dy: -2.1cm)[
    #text(size: 10.5pt, fill: muted)[Swipe →]
  ]
]

// ======================================================================== 2
#slide(2)[
  #heading-m[The problem is not that AI is complicated.]
  #body-text(
    [It is that one word covers seventy years of different machines.

    A 1985 chess engine, a spam filter, a face-unlock model and something that
    writes a cover letter are all called "AI". They have almost nothing in
    common mechanically.

    So "is it AI?" settles nothing. These seven stages do.],
    dy: 4.3cm,
  )
]

// ======================================================================== 3
#slide(3)[
  #place(top + left, dx: 1.6cm, dy: 1.95cm)[
    #text(size: 28pt, weight: "bold", tracking: -0.8pt, fill: accent)[The ladder]
  ]
  #place(top + left, dx: 1.6cm, dy: 3.25cm)[
    #block(width: 16cm)[
      #stack(
        dir: ttb,
        spacing: 5pt,
        rung("1", "Rule-based", "humans write the rules · 1950s", false),
        rung("2", "Machine learning", "rules learned from data · 1990s", false),
        rung("3", "Deep learning", "neural networks, many layers · 2010s", false),
        rung("4", "Generative AI", "makes content, not labels · 2020s", true),
        rung("5", "Agentic AI", "plans and uses tools · 2024", true),
        rung("6", "AGI", "hypothetical", false),
        rung("7", "ASI", "theoretical", false),
      )
    ]
  ]
]

// ======================================================================== 4
#slide(4)[
  #heading-m[Stages 1 and 2: the line that matters at work]
  #body-text(
    [*Automation follows rules a person wrote. Machine learning derives the
    rules from data.*

    A flow routing expense claims over \$5,000 to a director is automation.
    Somebody chose \$5,000 and typed it in. There is no intelligence in it
    anywhere — and that is fine.

    A system that learns which claims finance queried, and flags ones like
    them, is machine learning. Nobody picked a threshold.

    Both are useful. Only one justifies the price difference.],
    dy: 4.1cm, size: 13.5pt,
  )
]

// ======================================================================== 5
#slide(5)[
  #heading-m[Stage 3: deep learning]
  #body-text(
    [Machine learning using neural networks with many layers. The depth is the
    point — each layer builds on the last, so early layers learn simple
    patterns and later ones learn combinations.

    That is why it handles messy input: images, audio, language. Older
    techniques needed a human to engineer the features first.

    Face unlock. Medical scans. Speech-to-text. All this stage.],
    dy: 4.3cm,
  )
]

// ======================================================================== 6
#slide(6)[
  #heading-m[Stage 4: generative AI — the one you mean]
  #body-text(
    [A language model predicts the next chunk of text, given everything before
    it. That is the whole mechanism.

    Everything that looks like reasoning emerges from that loop at scale.

    Which also explains the failures. It is optimising for *plausible*, not for
    *true* — so when it invents a policy that does not exist, it is working
    exactly as designed. There is no patch coming.],
    dy: 4.1cm, size: 13.5pt,
  )
]

// ======================================================================== 7
#slide(7)[
  #heading-m[Stage 5: agents]
  #body-text(
    [An agent reasons about a goal, uses tools to act, observes what happened,
    and decides what to do next. The defining feature is the loop, not the
    model.

    A chatbot answers and stops. An agent answers, calls an API, reads the
    result, drafts a summary and sends it.

    So the question is never "is it an agent?" It is: *what can it actually do,
    and where is the human?*],
    dy: 4.1cm, size: 13.5pt,
  )
]

// ======================================================================== 8
#slide(8)[
  #heading-m[Stages 6 and 7 do not exist yet]
  #body-text(
    [AGI — human-level across most intellectual tasks. Not achieved by any
    widely agreed definition, and the definitions keep moving.

    ASI — far beyond the best human minds. Entirely theoretical.

    Both are worth reading about and neither is worth planning around. If a
    vendor's pitch depends on either, that tells you something.],
    dy: 4.3cm,
  )
]

// ======================================================================== 9
#slide(9)[
  #heading-m[Where to actually start]
  #body-text(
    [Not at stage 1 and not at stage 7.

    Start at *stage 4*, because it is the one you can use this week and the
    only one that needs no maths. Learn prompting properly, then how the thing
    works, then how to tell whether what you built is any good.

    Stage 5 after that. Stages 2 and 3 only if your job needs prediction rather
    than generation — and the free courses for those are better than anything
    I would write.],
    dy: 4.1cm, size: 13.5pt,
  )
]

// ======================================================================== 10
#slide(10)[
  #heading-m[The full guide is free]
  #body-text(
    [Every stage: what it is, how to learn it, which courses are worth your
    time, what to build, and what goes wrong.],
    dy: 4.2cm,
  )
  #place(top + left, dx: 1.65cm, dy: 6.0cm)[
    #block(
      width: 15.2cm, inset: (x: 13pt, y: 11pt),
      fill: rgb("#32373A"), stroke: (left: 3pt + accent), radius: 2pt,
    )[
      #text(size: 15pt, weight: "bold", fill: accent)[aiapprentice.io/stages]
      #linebreak()
      #v(3pt)
      #text(size: 11.5pt, fill: dim)[
        No sign-up. Five of the seven stages recommend somebody else's course.
      ]
    ]
  ]
  #place(bottom + left, dx: 1.65cm, dy: -1.45cm)[
    #block(width: 15.2cm)[
      #text(size: 11pt, fill: muted)[
        I write #text(fill: white, weight: "bold")[AI Apprentice], a three-book
        series for people who work in IT rather than research. Book I is out.
      ]
    ]
  ]
]
