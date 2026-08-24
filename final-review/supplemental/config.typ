#let meta = (
  university: "VIETNAM NATIONAL UNIVERSITY HO CHI MINH CITY",
  school: "UNIVERSITY OF SCIENCE",
  faculty: "FACULTY OF ELECTRONICS AND TELECOMMUNICATIONS",
  course: "NETWORK SECURITY",
  title: "SUPPLEMENTAL REVIEW GUIDE",
  subtitle: "Source-faithful compilation of seven supplied HTML sets",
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
      [SUPPLEMENTAL REVIEW GUIDE - NETWORK SECURITY],
      [LUONG HAI LONG - 22207056],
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
    inset: (x: 7pt, y: 7pt),
    fill: fill-color,
    stroke: 0.55pt + accent,
    radius: 2pt,
  )[
    #set par(first-line-indent: 0pt)
    #align(center)[
      #text(size: 15pt, weight: "bold", fill: accent)[#value]
      #v(2pt)
      #text(size: 7.5pt, weight: "bold", fill: ink)[#label]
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

#let source-summary-row(index, section) = block(
  width: 100%,
  inset: (x: 8pt, y: 5.5pt),
  fill: if calc.rem(index, 2) == 0 { gray-1 } else { white },
  stroke: (bottom: 0.4pt + gray-3),
)[
  #set par(first-line-indent: 0pt, justify: false)
  #grid(
    columns: (22pt, 1fr, auto),
    column-gutter: 7pt,
    align: (center + top, left + top, right + top),
    text(size: 8.2pt, weight: "bold", fill: blue)[#index],
    [
      #text(size: 8.8pt, weight: "bold")[#section.title]
      #v(1.5pt)
      #text(size: 7.3pt, fill: gray-4, lang: "en")[#section.source_file]
    ],
    box(
      inset: (x: 6pt, y: 2pt),
      fill: blue-soft,
      radius: 2pt,
    )[#text(
      size: 7.8pt,
      weight: "bold",
      fill: blue,
    )[#section.question_count questions]],
  )
]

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

#let source-text(value, size: 9.15pt, mono: false) = {
  let lines = value.split("\n")
  for index in range(lines.len()) {
    text(
      font: if mono { ("Cascadia Mono", "Consolas") } else {
        ("Times New Roman", "Libertinus Serif")
      },
      size: size,
      lang: "en",
    )[#lines.at(index)]
    if index + 1 < lines.len() { linebreak() }
  }
}

#let option-row(text-value, index, is-correct) = {
  let accent = if is-correct { green } else { gray-3 }
  let fill-color = if is-correct { green-soft } else { white }
  let multi-line = text-value.contains("\n")
  block(
    width: 100%,
    inset: (x: 7pt, y: 4.8pt),
    fill: fill-color,
    stroke: 0.45pt + accent,
    radius: 2pt,
    breakable: true,
  )[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.36em)
    #grid(
      columns: (20pt, 1fr, 16pt),
      column-gutter: 6pt,
      align: (center + top, left + top, center + top),
      box(
        width: 18pt,
        height: 18pt,
        fill: if is-correct { green } else { gray-2 },
        stroke: 0.45pt + accent,
        radius: 50%,
      )[
        #align(center + horizon)[#text(
          size: 8.2pt,
          weight: "bold",
          fill: if is-correct { white } else { ink },
        )[#option-letter(index)]]
      ],
      source-text(
        text-value,
        size: if multi-line { 8.25pt } else { 9.15pt },
        mono: multi-line,
      ),
      if is-correct {
        text(size: 8pt, weight: "bold", fill: green)[OK]
      } else { [] },
    )
  ]
}

#let answer-row(value, index) = block(
  width: 100%,
  inset: (x: 8pt, y: 5.5pt),
  fill: green-soft,
  stroke: 0.5pt + green,
  radius: 2pt,
  breakable: true,
)[
  #set par(first-line-indent: 0pt, justify: false, leading: 0.38em)
  #grid(
    columns: (24pt, 1fr),
    column-gutter: 6pt,
    align: (center + top, left + top),
    box(
      inset: (x: 4pt, y: 2pt),
      fill: green,
      radius: 2pt,
    )[#text(size: 7.5pt, weight: "bold", fill: white)[#(index + 1)]],
    source-text(value, size: 8.8pt),
  )
]

#let exhibit(image-data, matching: false) = {
  let max-width = 15.3cm
  let natural-height = max-width * image-data.height_px / image-data.width_px
  let max-height = if matching { 8.2cm } else { 6.4cm }
  let display-height = calc.min(natural-height, max-height)
  block(
    width: 100%,
    inset: 5pt,
    fill: white,
    stroke: 0.45pt + gray-3,
    radius: 2pt,
    breakable: false,
  )[
    #align(center)[
      #image(
        image-data.local_path,
        width: max-width,
        height: display-height,
        fit: "contain",
      )
    ]
  ]
}

#let question-card(item, global-number) = {
  block(
    width: 100%,
    inset: 8pt,
    fill: gray-1,
    stroke: thin-rule,
    radius: 2.5pt,
    // Every supplied question fits on one A4 page at the chosen scale. Keeping
    // the card atomic prevents an orphaned prompt or detached answer choices.
    breakable: false,
    below: 7pt,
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
      )[#text(size: 8.3pt, weight: "bold", fill: white)[Q#item.number]],
      source-text(item.question, size: 10.15pt),
      text(size: 7.5pt, fill: gray-4)[#global-number],
    )

    #if item.images.len() > 0 [
      #v(6pt)
      #text(size: 7.4pt, weight: "bold", fill: blue)[SOURCE FIGURE]
      #v(3pt)
      #for image-index in range(item.images.len()) {
        exhibit(item.images.at(image-index), matching: item.type == "matching")
        if image-index + 1 < item.images.len() { v(3pt) }
      }
    ]

    #v(6pt)
    #if item.type == "multichoice" [
      #for index in range(item.options.len()) {
        option-row(
          item.options.at(index),
          index,
          item.correct_indices.any(value => value == index),
        )
        if index + 1 < item.options.len() { v(2.5pt) }
      }
    ] else [
      #text(
        size: 7.7pt,
        weight: "bold",
        fill: green,
      )[SOURCE MATCHING / ORDER ANSWER]
      #v(3pt)
      #for index in range(item.answer_rows.len()) {
        answer-row(item.answer_rows.at(index), index)
        if index + 1 < item.answer_rows.len() { v(2.5pt) }
      }
    ]
  ]
}

#let section-banner(section) = block(
  width: 100%,
  inset: (bottom: 8pt),
  breakable: false,
)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 10pt,
    align: (left + horizon, right + horizon),
    [
      #text(size: 8.1pt, weight: "bold", fill: blue)[HTML SOURCE SET]
      #v(3pt)
      #text(size: 16pt, weight: "bold", fill: ink)[#section.title]
      #v(2.5pt)
      #text(size: 7.4pt, fill: gray-4, lang: "en")[#section.source_file]
    ],
    box(
      inset: (x: 8pt, y: 5pt),
      fill: blue-soft,
      stroke: 0.55pt + blue,
      radius: 2pt,
    )[#text(
      size: 8.5pt,
      weight: "bold",
      fill: blue,
    )[#section.question_count questions]],
  )
  #v(5pt)
  #line(length: 100%, stroke: 1.2pt + navy)
]
