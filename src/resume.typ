#import "@preview/scienceicons:0.1.0": orcid-icon

#let web-url(value) = if value.starts-with(regex("(?i)https?://")) {
  value
} else {
  "https://" + value
}

#let resume(
  author: "",
  author-position: left,
  personal-info-position: left,
  pronouns: "",
  location: "",
  email: "",
  github: "",
  linkedin: "",
  phone: "",
  personal-site: "",
  orcid: "",
  accent-color: "#000000",
  font: "New Computer Modern",
  paper: "us-letter",
  author-font-size: 20pt,
  font-size: 10pt,
  lang: "en",
  body,
) = {
  // Sets document metadata
  set document(author: author, title: author)

  // Document-wide formatting, including font and margins
  set text(
    // LaTeX style font
    font: font,
    size: font-size,
    lang: lang,
    // Disable ligatures so ATS systems do not get confused when parsing fonts.
    ligatures: false,
  )

  // Reccomended to have 0.5in margin on all sides
  set page(
    margin: 0.5in,
    paper: paper,
  )

  // Link styles
  show link: underline


  // Small caps for section titles
  show heading.where(level: 2): it => [
    #pad(top: 0pt, bottom: -10pt, [#smallcaps(it.body)])
    #line(length: 100%, stroke: 1pt)
  ]

  // Accent Color Styling
  show heading: set text(
    fill: rgb(accent-color),
  )

  show link: set text(
    fill: rgb(accent-color),
  )

  // Name will be aligned left, bold and big
  show heading.where(level: 1): it => [
    #set align(author-position)
    #set text(
      weight: 700,
      size: author-font-size,
    )
    #pad(it.body)
  ]

  // Level 1 Heading
  [= #(author)]

  // Personal Info Helper
  let contact-item(value, destination: none) = {
    if value != "" {
      if destination != none {
        link(destination(value), value)
      } else {
        value
      }
    }
  }

  // Personal Info
  pad(
    top: 0.25em,
    align(personal-info-position)[
      #{
        let items = (
          contact-item(pronouns),
          contact-item(phone, destination: value => "tel:" + value),
          contact-item(location),
          contact-item(email, destination: value => "mailto:" + value),
          contact-item(github, destination: web-url),
          contact-item(linkedin, destination: web-url),
          contact-item(personal-site, destination: web-url),
          if orcid != "" {
            let id = orcid.replace(regex("(?i)^(https?://)?orcid\\.org/"), "")
            link(web-url("orcid.org/" + id))[
              #orcid-icon(color: rgb("#AECD54"))orcid.org/#id
            ]
          },
        )
        items.filter(x => x != none).join("  |  ")
      }
    ],
  )

  // Main body.
  set par(justify: true)

  body
}

// Section components below
#let summary(
  content: "",
) = {
  pad(
    top: 0.5em,
    bottom: 0.5em,
    content,
  )
}

#let entry-row(left, right) = {
  let empty = ("", none, [])
  if left not in empty or right not in empty {
    [#left #h(1fr) #right]
  }
}

// Generic two by two component for resume
#let generic-two-by-two(
  top-left: "",
  top-right: "",
  bottom-left: "",
  bottom-right: "",
) = {
  let rows = (
    entry-row(top-left, top-right),
    entry-row(bottom-left, bottom-right),
  ).filter(row => row != none)
  if rows.len() > 0 {
    block(spacing: 0.65em, rows.join(linebreak()))
  }
}

// Generic one by two component for resume
#let generic-one-by-two(
  left: "",
  right: "",
) = {
  generic-two-by-two(top-left: left, top-right: right)
}

// Cannot just use normal --- ligature because ligatures are disabled for good reasons
#let dates-helper(
  start-date: "",
  end-date: "",
) = {
  if start-date == "" {
    end-date
  } else if end-date == "" {
    start-date
  } else {
    start-date + " " + sym.dash.em + " " + end-date
  }
}

// Section components below
#let edu(
  institution: "",
  dates: "",
  degree: "",
  gpa: "",
  location: "",
  // Makes dates on upper right like rest of components
  consistent: false,
) = {
  let details = (
    if degree != "" { emph(degree) },
    if gpa != "" { [GPA: #gpa] },
  ).filter(value => value != none).join(" | ")
  let lower-right = if consistent { location } else { dates }
  generic-two-by-two(
    top-left: if institution != "" { strong(institution) },
    top-right: if consistent { dates } else { location },
    bottom-left: details,
    bottom-right: if lower-right != "" { emph(lower-right) },
  )
}

#let work(
  title: "",
  dates: "",
  company: "",
  location: "",
) = {
  generic-two-by-two(
    top-left: if title != "" { strong(title) },
    top-right: dates,
    bottom-left: company,
    bottom-right: if location != "" { emph(location) },
  )
}

#let project(
  role: "",
  name: "",
  url: "",
  dates: "",
) = {
  let title = if role == "" {
    if name != "" { strong(name) }
  } else if name == "" {
    strong(role)
  } else {
    [*#role*, #name]
  }
  let url-link = if url != "" { link(web-url(url), url) }
  generic-one-by-two(
    left: if url-link == none or dates == "" { title } else if title == none {
      url-link
    } else {
      [#title (#url-link)]
    },
    right: if dates == "" { url-link } else { dates },
  )
}

#let certificates(
  name: "",
  issuer: "",
  url: "",
  date: "",
) = {
  let label = (
    if name != "" { strong(name) },
    if issuer != "" { issuer },
  ).filter(value => value != none).join(", ")
  let url-link = if url != "" { link(web-url(url), url) }
  generic-one-by-two(
    left: if url-link == none { label } else if label == none {
      url-link
    } else {
      [#label (#url-link)]
    },
    right: date,
  )
}

#let extracurriculars(
  activity: "",
  dates: "",
) = {
  generic-one-by-two(
    left: if activity != "" { strong(activity) },
    right: dates,
  )
}
