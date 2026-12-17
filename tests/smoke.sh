#!/usr/bin/env bash
set -euo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
. "$root/scripts/setup"

scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT
cd -- "$scratch"

"$root/generate.sh" --name checkout.pdf
pdfinfo -url checkout.pdf > checkout-urls.txt
grep -Fq 'tel:' checkout-urls.txt

package_path="$scratch/packages"
"$root/scripts/package" "$package_path/preview"
package="$package_path/preview/$PKG_PREFIX/$VERSION"
(cd -- "$package" && find . -type f) | sed 's|^\./||' | LC_ALL=C sort > package-files.txt
cat > expected-files.txt <<'EOF'
CHANGELOG.md
LICENSE
README.md
src/lib.typ
src/resume.typ
template/main.typ
thumbnail.png
typst.toml
EOF
if [[ -f "$root/docs/manual.pdf" ]]; then
  printf '%s\n' docs/manual.pdf >> expected-files.txt
fi
LC_ALL=C sort -o expected-files.txt expected-files.txt
diff -u expected-files.txt package-files.txt

typst init --package-path "$package_path" "@preview/$PKG_PREFIX:$VERSION" packaged-starter
typst compile --package-path "$package_path" packaged-starter/main.typ packaged.pdf
pdfinfo -url packaged.pdf > packaged-urls.txt
diff -u checkout-urls.txt packaged-urls.txt

typst compile --root "$root" - fields.pdf <<'TYP'
#import "/src/lib.typ": *
#show: resume.with(
  author: "Test Resume",
  github: "github.com/example",
  linkedin: "http://example.org/profile",
  personal-site: "https://example.org",
  orcid: "https://orcid.org/0000-0002-1825-0097",
)

== Education
#edu(institution: "First School", degree: "First Degree", gpa: "3.99")
#edu(institution: "Second School", degree: "Second Degree", gpa: "3.98", consistent: true)

== Experience
#work(title: "First Role", dates: dates-helper(start-date: "May 2024"))
#work(title: "Second Role", dates: dates-helper(end-date: "May 2025"))

== Projects
#project(name: "First Project", url: "https://example.org/project", dates: "2026")
#project(role: "Maintainer", url: "example.org/other")

== Certificates
#certificates(name: "First Certificate", url: "https://example.org/cert")
#certificates(issuer: "Second Issuer")
TYP

pdfinfo -url fields.pdf > field-urls.txt
awk '/Annotation/ { print $3 }' field-urls.txt > destinations.txt
for url in https://github.com/example http://example.org/profile https://example.org \
  https://orcid.org/0000-0002-1825-0097 https://example.org/project \
  https://example.org/other https://example.org/cert; do
  grep -Fqx "$url" destinations.txt
done

pdftotext -layout fields.pdf fields.txt
grep -Fq 'First Degree | GPA: 3.99' fields.txt
grep -Fq 'Second Degree | GPA: 3.98' fields.txt
grep -Eq '^First Role +May 2024$' fields.txt
grep -Eq '^Second Role +May 2025$' fields.txt
grep -Eq '^Maintainer +example.org/other$' fields.txt
grep -Fxq 'First Certificate (https://example.org/cert)' fields.txt
grep -Fxq 'Second Issuer' fields.txt
