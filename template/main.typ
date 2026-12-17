#import "@preview/typst-resume-template:0.2.9": *

// Replace these fictional details with your own.
#let name = "Alex Example"
#let location = "Portland, OR"
#let email = "alex@example.com"
#let phone = "+1 (202) 555-0142"
#let personal-site = "https://example.com/alex"

#show: resume.with(
  author: name,
  location: location,
  email: email,
  phone: phone,
  personal-site: personal-site,
  accent-color: "#26428b",
  font: "New Computer Modern",
  paper: "us-letter",
)

// Use == for section headings. Contact fields can be omitted.
== Summary

#summary(content: [
  Software engineer who builds tools that make data easier to collect,
  validate, and use. Experience with web applications and internal platforms.
])

== Work Experience

#work(
  title: "Software Engineer",
  company: "Alder Creek Software",
  location: "Portland, OR",
  dates: dates-helper(start-date: "Jun 2024", end-date: "Present"),
)
- Built a dashboard that helped support teams find and resolve failed imports.
- Automated data validation and reduced the time spent reviewing weekly imports by 30%.
- Added keyboard navigation and descriptive error messages to the onboarding flow.

#work(
  title: "Software Engineering Intern",
  company: "Juniper Harbor Labs",
  location: "Remote",
  dates: dates-helper(start-date: "May 2023", end-date: "Aug 2023"),
)
- Wrote integration tests for a Python API and added them to the pull request checks.
- Documented the local development setup and collected feedback from new contributors.

== Projects

#project(
  name: "Transit Notebook",
  role: "Maintainer",
  dates: dates-helper(start-date: "Oct 2023", end-date: "Present"),
  url: "https://example.com/transit-notebook",
)
- Built a web app for comparing transit timetables by route and time of day.
- Added import validation and published a sample dataset so contributors could try the app locally.

== Education

#edu(
  institution: "Cedar Vale Institute",
  location: "Portland, OR",
  dates: dates-helper(start-date: "Sep 2020", end-date: "May 2024"),
  degree: "B.S. in Computer Science",
  gpa: "3.8/4.0",
)
- Coursework in databases, human-computer interaction, and software testing.

== Community

#extracurriculars(
  activity: "Volunteer, Oak Street Coding Workshops",
  dates: dates-helper(start-date: "Jan 2025", end-date: "Present"),
)
- Helped beginners build their first websites and wrote short exercises for each session.

// Add a certificates(...) entry here if you have a relevant credential.

== Skills

- *Languages:* Python, TypeScript, SQL
- *Tools:* React, FastAPI, PostgreSQL, Git, Docker
