#let meta = (
  university_top: "VIETNAM NATIONAL UNIVERSITY - HO CHI MINH CITY",
  university_name: "UNIVERSITY OF SCIENCE",
  faculty_name: "FACULTY OF ELECTRONICS AND TELECOMMUNICATIONS",
  department_name: "DEPARTMENT OF TELECOMMUNICATIONS - NETWORKS",
  course_name: "NETWORKING SECURITY",
  report_type: "LABORATORY REPORT",
  lab_no: "Lab 1",
  title_en: "Configure Secure Passwords and SSH",
  student_name: "Luong Hai Long",
  student_id: "22207056",
  class_name: "22DTV_CLC1",
  major: "Electronics and Telecommunications Engineering",
  lecturer: "Dr. Nguyen Minh Tri",
  lecturer_role: "Deputy Head, Telecommunications - Networks",
  lecturer_email: "ngmtri@hcmus.edu.vn",
  city: "Ho Chi Minh City",
  date: "May 2026",
)

#let page_footer = context align(right)[#counter(page).display()]

#let title_rule(width: 4.2cm, thickness: 0.65pt) = [
  #align(center)[#rect(width: width, height: thickness, fill: black)]
]

#let centered_title(body) = [
  #align(center)[#text(16pt, weight: "bold")[#body]]
  #v(0.12cm)
  #title_rule()
  #v(0.18cm)
]

#let outline_entry(title) = [
  #{
    show heading: none
    heading(numbering: none)[#title]
  }
]

#let noindent(body) = [
  #set par(first-line-indent: 0pt)
  #body
]

#let compact(body) = [
  #set par(first-line-indent: 0pt, leading: 0.74em)
  #body
]

#let cellhead(body) = [
  #set par(first-line-indent: 0pt, justify: false)
  #text(weight: "bold")[#body]
]

#let cell(body) = [
  #set par(first-line-indent: 0pt, justify: true)
  #body
]

#let callout(title, body) = block(
  width: 100%,
  inset: 9pt,
  fill: rgb("#f7f8fa"),
  stroke: 0.55pt + rgb("#656b73"),
  radius: 3pt,
  breakable: true,
  [
    #set par(first-line-indent: 0pt, justify: true)
    #text(12.5pt, weight: "bold")[#title]
    #v(0.06cm)
    #body
  ],
)

#let photo(path, cap, width: 100%, height: auto) = figure(
  align(center)[#image(path, width: width, height: height, fit: "contain")],
  kind: image,
  caption: cap,
)

#let two_photos(path_a, path_b, cap, height: 7.2cm) = figure(
  align(center)[
    #grid(
      columns: (1fr, 1fr),
      gutter: 0.35cm,
      [#image(path_a, width: 100%, height: height, fit: "contain")],
      [#image(path_b, width: 100%, height: height, fit: "contain")],
    )
  ],
  kind: image,
  caption: cap,
)

#let tbl(body, cap) = figure(
  body,
  kind: table,
  caption: cap,
)
