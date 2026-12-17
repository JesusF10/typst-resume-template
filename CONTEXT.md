# Repository Context

This independent repository contains the `typst-resume-template` package.
The reusable library lives in `src/` and the fictional starter lives in
`template/`.

Personal content lives in the ignored `resume.typ` file. Shared layout,
styles, and formatting components live in `src/resume.typ`.

## High-Level Layout

- `typst.toml`: Typst package metadata (name/version/entrypoint/template info).
- `src/lib.typ`: package entrypoint; re-exports everything from `src/resume.typ`.
- `src/resume.typ`: main implementation.
  - `resume(...)`: page setup, typography, heading/link styling, header + contact line.
  - helper components: `generic-two-by-two`, `generic-one-by-two`, `dates-helper`.
  - section components: `summary`, `edu`, `work`, `project`, `certificates`, `extracurriculars`.
- `template/main.typ`: fictional starter and source for the sample PDF and previews.
- `tests/debug/test.typ`: local debug document that imports `../../src/lib.typ` (this repo’s code).
- `scripts/` + `Justfile`: packaging/install/test utilities.
- `.github/workflows/*`: CI for tests/docs and a release workflow for pushing to a package registry.

## What To Edit (Personalization Guide)

### Change your resume content

Run `./generate.sh --init` if you need a local `resume.typ`. Edit that file
to set your name, add sections, and write bullet points.

### Change styling / layout globally

Edit `src/resume.typ`.

Common tweak points in `resume(...)`:
- Page: `set page(margin: (0.5in), paper: paper)`
- Font/ATS behavior: `set text(font: font, ligatures: false, ...)`
- Section headings: `show heading.where(level: 2): ...` and `show heading: set text(fill: rgb(accent-color))`
- Name header: `show heading.where(level: 1): ...`
- Contact line composition: `contact-item(...)` and the `items.filter(...).join("  |  ")` logic

Component formatting tweaks:
- `edu(...)`: supports `consistent: true` to move dates/location to match the other components.
- `project(...)`: conditional rendering of role/url/dates.

## Building / Testing

Run `./generate.sh` to build the generic starter against this checkout as
`resume.pdf` in your current directory. Run
`./generate.sh --input resume.typ --name "My Resume"` to build your local copy.

### Primary task runner

`Justfile` defines the common workflows:
- `just test [args...]`: runs `typst-test run ...`
- `just update [args...]`: updates reference outputs via `typst-test update ...`
- `just doc`: builds `docs/manual.pdf` from `docs/manual.typ`

Note: `docs/manual.typ` is currently empty in this repo, so `just doc` will produce an empty PDF unless you add manual content.

### CI

`.github/workflows/tests.yml`:
- installs `typst`, `typst-test`, `just`, and image tooling
- runs `just test`
- builds the starter from the checkout and the staged package, then checks PDF links and optional fields
- uploads test diffs on failures
- runs `just doc`

## Packaging / Installing (Local Development)

The package metadata is in `typst.toml`:
- package name: `typst-resume-template`
- version: `0.2.9`
- entrypoint: `src/lib.typ`
- template entrypoint: `template/main.typ`

Packaging is done by `scripts/package`, which:
- reads name/version from `typst.toml`
- selects the files listed in the script and includes `docs/manual.pdf` when present
- copies files into `<target>/<name>/<version>`

Useful commands:
- `just install`: package into your local Typst packages under `@local`
- `just uninstall`: remove it

Run `./generate.sh --name example-resume.pdf` from the repository root to
refresh the sample PDF. Render its first page at 144 DPI for
`example-resume.png` and `thumbnail.png`.

## Template Imports

`template/main.typ` uses the `@preview` namespace for registry packages.
`scripts/package @local` changes that namespace to `@local` in the installed
template. Checkout builds and local copies import `src/lib.typ`.

## Publishing

Keep the version in `typst.toml` and `template/main.typ` in sync before tagging
a release. To push to a Typst package registry, set the GitHub Actions
repository variable `TYPST_REGISTRY_REPO` to `owner/repo` and configure the
`REGISTRY_TOKEN` secret for that repository.
