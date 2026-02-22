#!/usr/bin/env bash
# Export Structurizr workspace to Mermaid (.mmd) for C4 and deployment views.
# Usage: ./export-mermaid.sh [workspace-file] [output-dir]
# Defaults: ../structurizr/workspace.dsl, ../output/mermaid

set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GUIDANCE_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
WORKSPACE="${1:-$GUIDANCE_DIR/structurizr/workspace.dsl}"
OUTPUT="${2:-$GUIDANCE_DIR/output/mermaid}"

if [[ ! -f "$WORKSPACE" ]]; then
  echo "Workspace not found: $WORKSPACE"
  exit 1
fi

mkdir -p "$OUTPUT"

if command -v structurizr >/dev/null 2>&1; then
  structurizr export -workspace "$WORKSPACE" -format mermaid -output "$OUTPUT"
else
  echo "Using Structurizr CLI via Docker (structurizr not on PATH)."
  WORK_REL="${WORKSPACE#$GUIDANCE_DIR/}"
  OUT_REL="${OUTPUT#$GUIDANCE_DIR/}"
  if [[ "$WORK_REL" == "$WORKSPACE" || "$OUT_REL" == "$OUTPUT" ]]; then
    echo "When using Docker, workspace and output must be under: $GUIDANCE_DIR"
    exit 1
  fi
  docker run --rm -v "$GUIDANCE_DIR:/usr/local/structurizr" -w /usr/local/structurizr \
    structurizr/cli:latest export \
    -workspace "$WORK_REL" \
    -format mermaid \
    -output "$OUT_REL"
fi

echo "Mermaid diagrams written to: $OUTPUT"
echo "Use mermaid-config.json (securityLevel: loose) when rendering."
