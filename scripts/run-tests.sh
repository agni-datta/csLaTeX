#!/bin/sh
# Compile every package test document, so a change that breaks a package fails.
# Run from anywhere: sh scripts/run-tests.sh [output-folder]
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
out=${1:-$(mktemp -d)}
mkdir -p "$out"
paths=""
for package in "$root"/*/; do paths="$paths${package%/}:"; done
status=0
for test in "$root"/*/tests/*.tex; do
	name=$(basename "$test" .tex)
	folder=$(dirname "$test")
	if (cd "$folder" && TEXINPUTS="$paths" BIBINPUTS="$root:" latexmk -r "$root/latexmkrc" -pdf -quiet \
		-outdir="$out/$name" "$name.tex" >"$out/$name.log" 2>&1); then
		echo "ok    ${test#"$root"/}"
	else
		echo "FAIL  ${test#"$root"/} (log: $out/$name.log)"
		tail -n 20 "$out/$name.log"
		status=1
	fi
done
exit $status
