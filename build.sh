#!/usr/bin/env bash
# Rebuild the figures and the PDF. LaTeX logs go to build/, which is removed at the end.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p build
(
  cd figures
  for f in fig*.tex; do
    xelatex -interaction=nonstopmode -halt-on-error -output-directory=../build "$f" >/dev/null
    cp "../build/${f%.tex}.pdf" .
  done
)
MDTEXPDF_TOOL_ONLY=1 mdtexpdf convert --read-metadata --lint=report paper.md perfect-cancellation-bridge.pdf
rm -rf -- ./build ./perfect-cancellation-bridge.lint.json ./perfect-cancellation-bridge.mtl
