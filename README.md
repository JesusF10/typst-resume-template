# Typst Resume Template

A single-column Typst resume template designed for clear PDF text extraction.
The sample uses a fictional candidate and placeholder contact information.

![Sample resume for Alex Example](thumbnail.png)

## Build from this checkout

Install Typst, then run these commands from the repository root.

```sh
./generate.sh --init
# Edit resume.typ with your information.
./generate.sh --input resume.typ --name "My Resume"
```

`--init` creates an ignored `resume.typ` that imports `src/lib.typ` and preserves
any existing copy. Running `./generate.sh` by itself builds the sample resume
as `resume.pdf`.

## Start a standalone project

Install the template under Typst's local package namespace from the checkout.
Then run `typst init` wherever you want the new project.

```sh
./scripts/package @local
typst init @local/typst-resume-template:0.2.9 my-resume
cd my-resume
typst watch main.typ
```

A minimal document using the locally installed package looks like this.

```typst
#import "@local/typst-resume-template:0.2.9": *

#show: resume.with(
  author: "Alex Example",
  email: "alex@example.com",
  personal-site: "https://example.com/alex",
)

== Experience

#work(
  title: "Software Engineer",
  company: "Alder Creek Software",
  dates: dates-helper(start-date: "Jun 2024", end-date: "Present"),
)
- Built a dashboard that helped support teams resolve failed imports.
```

## Credits

The layout library originated in [Basic Resume by Stephen Xu](https://github.com/stuxf/basic-typst-resume-template).
