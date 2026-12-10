// PDF layout for the CV. Students: you do not need to edit this file.
// Pandoc turns cv.md into Typst and inserts it at $$body$$ below.

#let accent = rgb("#1f3a5f")

// Definitions that pandoc's Typst output may use
#let horizontalrule = line(length: 100%, stroke: 0.4pt + luma(170))
#show terms.item: it => block(breakable: false)[
  #text(weight: "bold")[#it.term]
  #block(inset: (left: 1.5em, top: -0.4em))[#it.description]
]
#set table(inset: 6pt, stroke: none)

// Page and text
#set document(title: "$pagetitle$")
#set page(paper: "a4", margin: (x: 1.8cm, y: 1.5cm))
#set text(font: "Libertinus Serif", size: 10.5pt, lang: "en", region: "gb")
#set par(leading: 0.55em, spacing: 0.75em)
#set list(indent: 0.3em, body-indent: 0.5em, spacing: 0.5em)
#set image(width: 40%)
#show link: set text(fill: accent)

// Name
#show heading.where(level: 1): it => block(below: 0.6em)[
  #text(size: 24pt, weight: "bold", fill: accent)[#it.body]
]
// Section, e.g. Education
#show heading.where(level: 2): it => block(above: 1.2em, below: 0.6em, sticky: true)[
  #text(size: 11.5pt, weight: "bold", fill: accent, tracking: 0.05em)[#upper(it.body)]
  #v(-0.55em)
  #line(length: 100%, stroke: 0.6pt + accent)
]
// Entry, e.g. a degree or a job
#show heading.where(level: 3): it => block(above: 0.9em, below: 0.45em, sticky: true)[
  #text(size: 10.5pt, weight: "bold")[#it.body]
]

$body$
