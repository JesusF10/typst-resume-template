#import "../../src/lib.typ": *

#show: resume.with(
  author: "Visual Test Candidate",
  pronouns: "they/them",
  location: "Example City",
  email: "candidate@example.org",
  github: "example.org/code",
  linkedin: "example.org/profile",
  phone: "+1 (202) 555-0164",
  personal-site: "https://example.org/portfolio",
  accent-color: "#26428b",
)

== Education

#edu(
  institution: "Example Institute",
  location: "Example City",
  dates: dates-helper(start-date: "Sep 2019", end-date: "May 2023"),
  degree: "B.S. in Computer Science",
  gpa: "3.9/4.0",
)
- Coursework in databases and operating systems.

#edu(
  institution: "Example Technical College",
  location: "Remote",
  dates: dates-helper(end-date: "Jun 2019"),
  degree: "Diploma in Software Development",
  consistent: true,
)

== Work Experience

#work(
  title: "Software Engineer",
  company: "Example Studio",
  location: "Remote",
  dates: dates-helper(start-date: "Jun 2023", end-date: "Present"),
)
- Shipped an import tool for a sample inventory application.
  - Added checks for duplicate records and missing identifiers.
- Documented how to configure the tool and interpret its reports.

#work(title: "Engineering Intern", company: "Example Lab")

== Projects

#project(
  role: "Maintainer",
  name: "Sample Scheduler",
  url: "example.org/scheduler",
  dates: dates-helper(start-date: "Jan 2024", end-date: "Present"),
)
- Designed a weekly calendar view with keyboard shortcuts for common actions.

== Certifications

#certificates(
  name: "Example Developer Certificate",
  issuer: "Example Training Program",
  url: "https://example.org/certificate",
  date: "Oct 2024",
)

== Community

#extracurriculars(
  activity: "Volunteer, Example Coding Group",
  dates: dates-helper(start-date: "Mar 2024", end-date: "Present"),
)
- Led small-group exercises and wrote a guide for first-time participants.
