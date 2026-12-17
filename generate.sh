#!/bin/bash
#
# Generate the resume PDF using Typst
set -o pipefail

usage() {
  printf 'Usage: %s [--input FILE] [--name FILENAME]\n       %s --init\n' "$0" "$0"
}

write-local-starter() {
  local package_import
  IFS= read -r package_import || return 1
  if [[ $package_import != '#import "@'*'": *' ]]; then
    printf 'Error: expected a package import at the top of template/main.typ.\n' >&2
    return 1
  fi
  printf '#import "%s": *\n' "$1"
  cat
}

repo_root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd) || exit 1
starter="$repo_root/template/main.typ"
input=
output=resume.pdf

if [[ ${1:-} == --init && $# == 1 ]]; then
  source=$(write-local-starter "src/lib.typ" < "$starter") || exit 1
  if (set -o noclobber; printf '%s\n' "$source" > "$repo_root/resume.typ"); then
    printf 'Created %s\n' "$repo_root/resume.typ"
    exit 0
  fi
  exit 1
fi

while (( $# )); do
  case "$1" in
    --input|--name)
      if [[ $# -lt 2 || -z $2 || $2 == -* ]]; then
        printf 'Error: %s requires a filename.\n' "$1" >&2
        usage >&2
        exit 2
      fi
      if [[ $1 == --input ]]; then
        input=$2
      else
        output=$2
        [[ $output == *.pdf ]] || output+=.pdf
      fi
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      printf 'Error: unknown argument: %s\n' "$1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

if [[ -z $input || $input -ef $starter ]]; then
  write-local-starter "/src/lib.typ" < "$starter" |
    typst compile --root "$repo_root" - "$output"
else
  typst compile --root "$repo_root" "$input" "$output"
fi
