#import "config.typ": *

#let quiz = json("quiz_data.json")

#set document(
  title: meta.title + " - " + meta.course,
  author: meta.student,
  keywords: (
    "Network Security",
    "HCMUS",
    "CCNA Security",
    "CyberOps",
    "ACL",
    "IPS",
    "VPN",
  ),
)

#set page(
  paper: "a4",
  margin: (top: 1.75cm, bottom: 1.65cm, left: 1.85cm, right: 1.75cm),
  header: page-header,
  footer: page-footer,
  header-ascent: 30%,
  footer-descent: 30%,
)

#set text(
  font: ("Times New Roman", "Libertinus Serif"),
  size: 10.5pt,
  lang: "en",
  fill: ink,
  top-edge: 0.8em,
  bottom-edge: -0.2em,
)

#set par(justify: true, leading: 0.48em, first-line-indent: 0pt)
#set heading(outlined: true)
#show heading.where(level: 1): it => []

// Cover
#align(center)[
  #text(size: 11pt, weight: "bold")[#meta.university]
  #v(2pt)
  #text(size: 12.5pt, weight: "bold")[#meta.school]
  #v(2pt)
  #text(size: 11.5pt, weight: "bold", fill: navy)[#meta.faculty]
]

#v(1.05cm)
#align(center)[
  #line(length: 62%, stroke: 0.8pt + navy)
  #v(10pt)
  #text(size: 14pt, weight: "bold", fill: navy)[#meta.course]
  #v(8pt)
  #text(size: 21.5pt, weight: "bold", fill: ink)[#meta.title]
  #v(7pt)
  #text(size: 10.7pt, style: "italic", fill: gray-4)[#meta.subtitle]
  #v(10pt)
  #line(length: 62%, stroke: 0.8pt + navy)
]

#v(0.9cm)
#grid(
  columns: (1fr, 1fr, 1fr, 1fr),
  column-gutter: 6pt,
  metric(quiz.document.question_count, [QUESTIONS]),
  metric(quiz.document.multiple_choice_count, [MULTIPLE CHOICE], tone: "green"),
  metric(quiz.document.matching_count, [MATCHING / ORDER], tone: "amber"),
  metric(quiz.document.image_count, [SOURCE FIGURES]),
)

#v(1.05cm)
#align(center)[
  #block(
    width: 72%,
    inset: (x: 14pt, y: 11pt),
    stroke: strong-rule,
    radius: 2pt,
  )[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.52em)
    #grid(
      columns: (1fr, 1.55fr),
      row-gutter: 5pt,
      [Student:], [#strong[#meta.student]],
      [Student ID:], [#strong[#meta.student-id]],
      [Course:], [#strong[#meta.course]],
    )
  ]
]

#v(1fr)
#align(center)[#text(
  size: 10.5pt,
  fill: gray-4,
)[Ho Chi Minh City - #meta.date]]

#pagebreak()

#align(center)[
  #text(size: 8.5pt, weight: "bold", fill: blue)[READING GUIDE]
  #v(4pt)
  #text(size: 18pt, weight: "bold")[Supplemental guide structure]
  #v(5pt)
  #line(length: 5.5cm, stroke: 0.8pt + navy)
]

#v(10pt)
#scope-note[
  This document uses only the seven supplied HTML sources: prompts, choices, choice order,
  answer markings, matching tables, and figures. No outside questions, explanations, or
  technical content were added. English source text is retained; spacing and presentation
  were normalized only for print readability.
]

#v(7pt)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 7pt,
  legend-item([A-H], [Choices retain their source order.]),
  legend-item(
    [OK],
    [Answer marked correct in the source page.],
    correct: true,
  ),
)

#v(7pt)
#block(
  width: 100%,
  inset: 9pt,
  fill: amber-soft,
  stroke: 0.55pt + amber,
  radius: 2pt,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.4em)
  #text(size: 8.1pt, weight: "bold", fill: amber)[EDITORIAL CONVENTIONS]
  #v(3pt)
  #text(size: 8.35pt)[
    Correct answers use a green background and an OK marker; answer text is unchanged.
    Matching and ordering answers are presented one row at a time, and supplied source
    figures remain attached to their questions.
  ]
]

#v(9pt)
#text(size: 9pt, weight: "bold", fill: navy)[INDEX OF SEVEN SOURCE SETS]
#v(3pt)
#for index in range(quiz.sections.len()) {
  source-summary-row(index + 1, quiz.sections.at(index))
}

#pagebreak()

#align(center)[
  #text(size: 8.5pt, weight: "bold", fill: blue)[CONTENTS]
  #v(4pt)
  #text(size: 18pt, weight: "bold")[Question sets]
  #v(5pt)
  #line(length: 5.5cm, stroke: 0.8pt + navy)
]

#v(10pt)
#block(
  width: 100%,
  inset: 10pt,
  stroke: thin-rule,
  fill: gray-1,
  radius: 2pt,
)[
  #set text(size: 9.3pt)
  #outline(title: none, depth: 1, indent: 16pt)
]

#pagebreak()

#{
  let global-number = 0
  for section in quiz.sections {
    heading(
      level: 1,
      outlined: true,
      bookmarked: true,
    )[#section.title]
    for index in range(section.questions.len()) {
      let item = section.questions.at(index)
      global-number += 1
      if index == 0 {
        block(width: 100%, breakable: false)[
          #section-banner(section)
          #question-card(item, global-number)
        ]
      } else {
        question-card(item, global-number)
      }
    }
  }
}
