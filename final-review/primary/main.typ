#import "config.typ": *

#let quiz = json("quiz_data.json")

#set document(
  title: meta.title + " - " + meta.course,
  author: meta.student,
  keywords: (
    "Network Security",
    "HCMUS",
    "Moodle Quiz",
    "ACL",
    "AAA",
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

#v(1.15cm)
#align(center)[
  #line(length: 62%, stroke: 0.8pt + navy)
  #v(10pt)
  #text(size: 14pt, weight: "bold", fill: navy)[#meta.course]
  #v(8pt)
  #text(size: 23pt, weight: "bold", fill: ink)[#meta.title]
  #v(7pt)
  #text(size: 11pt, style: "italic", fill: gray-4)[#meta.subtitle]
  #v(10pt)
  #line(length: 62%, stroke: 0.8pt + navy)
]

#v(1.05cm)
#grid(
  columns: (1fr, 1fr, 1fr, 1fr),
  column-gutter: 6pt,
  metric(quiz.document.question_count, [QUESTIONS]),
  metric(quiz.document.multiple_choice_count, [MULTIPLE CHOICE], tone: "green"),
  metric(quiz.document.short_answer_count, [COMMAND ITEMS], tone: "amber"),
  metric(quiz.document.section_count, [QUIZ SETS]),
)

#v(1.15cm)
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
  #text(size: 18pt, weight: "bold")[Review guide structure]
  #v(5pt)
  #line(length: 5.5cm, stroke: 0.8pt + navy)
]

#v(11pt)
#scope-note[
  Question prompts, choices, and answer keys come only from the ten supplied Moodle
  _Attempt review_ pages. Prompts were shortened for efficient revision. Choice order,
  technical literals, and answer markings remain tied to the source. No outside questions
  or explanations were added.
]

#v(8pt)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 7pt,
  legend-item([A-H], [Choices retain the Moodle order.]),
  legend-item(
    [OK],
    [Answer marked correct in the Moodle review.],
    correct: true,
  ),
)

#v(10pt)
#block(
  width: 100%,
  inset: 10pt,
  stroke: thin-rule,
  fill: gray-1,
  radius: 2pt,
)[
  #set par(first-line-indent: 0pt, leading: 0.42em)
  #text(size: 9pt, weight: "bold", fill: navy)[QUIZ INDEX]
  #v(5pt)
  #set text(size: 9.2pt)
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
          #section-banner(section.title, section.question_count)
          #question-card(item, global-number)
        ]
      } else {
        question-card(item, global-number)
      }
    }
  }
}
