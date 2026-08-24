#let meta = (
  university: "VIETNAM NATIONAL UNIVERSITY HO CHI MINH CITY",
  school: "UNIVERSITY OF SCIENCE",
  faculty: "FACULTY OF ELECTRONICS AND TELECOMMUNICATIONS",
  course: "NETWORK SECURITY",
  title: "FINAL REVIEW GUIDE",
  subtitle: "Source-faithful review of the supplied HCMUS Moodle quizzes",
  student: "LUONG HAI LONG",
  student-id: "22207056",
  date: "August 2026",
)

#let ink = rgb("#111827")
#let navy = rgb("#123B68")
#let blue = rgb("#1769AA")
#let blue-soft = rgb("#EEF5FB")
#let green = rgb("#16724A")
#let green-soft = rgb("#EAF7F0")
#let amber = rgb("#9A5B00")
#let amber-soft = rgb("#FFF7E6")
#let gray-1 = luma(98%)
#let gray-2 = luma(94%)
#let gray-3 = luma(83%)
#let gray-4 = luma(42%)
#let thin-rule = 0.45pt + gray-3
#let strong-rule = 0.7pt + ink

#let page-header = context {
  if counter(page).get().first() > 1 {
    set text(size: 8.2pt, fill: gray-4)
    grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      [NETWORK SECURITY FINAL REVIEW GUIDE], [LUONG HAI LONG - 22207056],
    )
    v(3pt)
    line(length: 100%, stroke: 0.45pt + gray-3)
  }
}

#let page-footer = context {
  if counter(page).get().first() > 1 {
    line(length: 100%, stroke: 0.45pt + gray-3)
    v(3pt)
    set text(size: 8pt, fill: gray-4)
    grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      [HCMUS - Faculty of Electronics and Telecommunications],
      [Page #counter(page).display("1")],
    )
  }
}

#let metric(value, label, tone: "blue") = {
  let accent = if tone == "green" { green } else if tone == "amber" {
    amber
  } else { blue }
  let fill-color = if tone == "green" { green-soft } else if tone == "amber" {
    amber-soft
  } else { blue-soft }
  block(
    width: 100%,
    inset: (x: 8pt, y: 7pt),
    fill: fill-color,
    stroke: 0.55pt + accent,
    radius: 2pt,
  )[
    #set par(first-line-indent: 0pt)
    #align(center)[
      #text(size: 15pt, weight: "bold", fill: accent)[#value]
      #v(2pt)
      #text(size: 7.8pt, weight: "bold", fill: ink)[#label]
    ]
  ]
}

#let scope-note(body) = block(
  width: 100%,
  inset: (x: 10pt, y: 8pt),
  fill: blue-soft,
  stroke: 0.65pt + blue,
  radius: 2pt,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, leading: 0.42em)
  #text(size: 8.4pt, weight: "bold", fill: blue)[SOURCE BOUNDARY]
  #v(3pt)
  #body
]

#let legend-item(label, body, correct: false) = {
  let accent = if correct { green } else { gray-4 }
  let fill-color = if correct { green-soft } else { gray-1 }
  block(
    width: 100%,
    inset: (x: 7pt, y: 5pt),
    fill: fill-color,
    stroke: 0.5pt + accent,
    radius: 2pt,
  )[
    #set par(first-line-indent: 0pt)
    #text(size: 8.4pt, weight: "bold", fill: accent)[#label]
    #h(5pt)
    #text(size: 8.4pt)[#body]
  ]
}

#let option-letter(index) = (
  "A",
  "B",
  "C",
  "D",
  "E",
  "F",
  "G",
  "H",
).at(index)

#let option-row(text-value, index, is-correct) = {
  let accent = if is-correct { green } else { gray-3 }
  let fill-color = if is-correct { green-soft } else { white }
  block(
    width: 100%,
    inset: (x: 7pt, y: 5.2pt),
    fill: fill-color,
    stroke: 0.45pt + accent,
    radius: 2pt,
    breakable: true,
  )[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.38em)
    #grid(
      columns: (20pt, 1fr, 16pt),
      column-gutter: 6pt,
      align: (center + horizon, left + horizon, center + horizon),
      box(
        width: 18pt,
        height: 18pt,
        fill: if is-correct { green } else { gray-2 },
        stroke: 0.45pt + accent,
        radius: 50%,
      )[
        #align(center + horizon)[#text(
          size: 8.3pt,
          weight: "bold",
          fill: if is-correct { white } else { ink },
        )[#option-letter(index)]]
      ],
      text(size: 9.35pt, lang: "en")[#text-value],
      if is-correct {
        text(size: 8pt, weight: "bold", fill: green)[OK]
      } else { [] },
    )
  ]
}

#let short-answer-box(answer) = block(
  width: 100%,
  inset: (x: 8pt, y: 7pt),
  fill: green-soft,
  stroke: 0.6pt + green,
  radius: 2pt,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.42em)
  #text(size: 8.2pt, weight: "bold", fill: green)[MOODLE REFERENCE ANSWER]
  #v(4pt)
  #text(font: ("Cascadia Mono", "Consolas"), size: 8.8pt)[#answer]
]

#let question-card(item, global-number) = block(
  width: 100%,
  inset: 8pt,
  fill: gray-1,
  stroke: thin-rule,
  radius: 2.5pt,
  breakable: false,
  below: 8pt,
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (auto, 1fr, auto),
    column-gutter: 8pt,
    align: (left + top, left + top, right + top),
    box(
      inset: (x: 6pt, y: 3pt),
      fill: navy,
      radius: 2pt,
    )[#text(size: 8.5pt, weight: "bold", fill: white)[Q#item.number]],
    text(size: 10.4pt, weight: "bold", lang: "en")[#item.short_question],
    text(size: 7.8pt, fill: gray-4)[#global-number],
  )
  #v(6pt)
  #if item.type == "multichoice" [
    #for index in range(item.options.len()) {
      option-row(
        item.options.at(index),
        index,
        item.correct_indices.any(value => value == index),
      )
      if index + 1 < item.options.len() { v(2.7pt) }
    }
  ] else [
    #for index in range(item.correct_answers.len()) {
      short-answer-box(item.correct_answers.at(index))
      if index + 1 < item.correct_answers.len() { v(3pt) }
    }
  ]
]

#let section-banner(title, count) = [
  #v(2pt)
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align: (left + horizon, right + horizon),
    [
      #text(size: 8.2pt, weight: "bold", fill: blue)[SOURCE QUIZ SET]
      #v(3pt)
      #text(size: 16pt, weight: "bold", fill: ink)[#title]
    ],
    box(
      inset: (x: 8pt, y: 5pt),
      fill: blue-soft,
      stroke: 0.55pt + blue,
      radius: 2pt,
    )[#text(size: 8.6pt, weight: "bold", fill: blue)[#count questions]],
  )
  #v(5pt)
  #line(length: 100%, stroke: 1.2pt + navy)
  #v(8pt)
]
