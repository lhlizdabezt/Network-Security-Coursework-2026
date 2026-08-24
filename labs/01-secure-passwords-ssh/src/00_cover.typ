#import "../config.typ": meta

#let cover_pages() = [
  #set page(numbering: none, footer: none)
  #rect(
    stroke: 4.0pt,
    inset: 7pt,
    width: 100%,
    height: 100%,
    [
      #rect(
        stroke: 1.0pt,
        inset: 13pt,
        width: 100%,
        height: 100%,
        [
          #align(center)[
            #stack(
              dir: ttb,
              spacing: 0.13cm,
              text(12pt, weight: "bold")[#meta.university_top],
              text(12pt, weight: "bold")[#meta.university_name],
              text(12pt, weight: "bold")[#meta.faculty_name],
              text(11.5pt, weight: "bold")[#meta.department_name],
            )
          ]

          #v(0.74cm)
          #align(center)[#text(13pt, weight: "bold")[#meta.report_type]]
          #v(0.12cm)
          #align(center)[#text(12pt)[Course: #meta.course_name]]
          #align(center)[#text(12pt)[#meta.lab_no]]

          #v(0.62cm)
          #align(center)[#rect(width: 3.8cm, height: 0.7pt, fill: black)]
          #v(0.30cm)
          #align(center)[
            #pad(left: 0.42cm, right: 0.42cm)[
              #text(17pt, weight: "bold")[#upper(meta.title_en)]
            ]
          ]
          #v(0.26cm)
          #align(center)[#rect(width: 10.8cm, height: 0.7pt, fill: black)]

          #v(0.72cm)
          #grid(
            columns: (4.25cm, 0.28cm, 1fr),
            row-gutter: 0.14cm,
            [Student], [:], [#meta.student_name],
            [Student ID], [:], [#meta.student_id],
            [Class], [:], [#meta.class_name],
            [Major], [:], [#meta.major],
            [Lecturer], [:], [#meta.lecturer],
            [], [], [#meta.lecturer_role],
            [], [], [#meta.lecturer_email],
          )

          #v(1fr)
          #align(center)[#text(12pt, weight: "bold")[#meta.city - #meta.date]]
        ],
      )
    ],
  )
  #pagebreak()
]
