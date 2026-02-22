#!/usr/bin/env bash
# Export Structurizr workspace to PlantUML (.puml) using C4-PlantUML.
# Usage: ./export-plantuml.sh [workspace-file] [output-dir]
# Defaults: ../structurizr/workspace.dsl, ../output/plantuml

set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GUIDANCE_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
WORKSPACE="${1:-$GUIDANCE_DIR/structurizr/workspace.dsl}"
OUTPUT="${2:-$GUIDANCE_DIR/output/plantuml}"

if [[ ! -f "$WORKSPACE" ]]; then
  echo "Workspace not found: $WORKSPACE"
  exit 1
fi

mkdir -p "$OUTPUT"

if command -v structurizr >/dev/null 2>&1; then
  structurizr export -workspace "$WORKSPACE" -format plantuml/c4plantuml -output "$OUTPUT"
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
    -format plantuml/c4plantuml \
    -output "$OUT_REL"
fi

echo "PlantUML (C4-PlantUML) diagrams written to: $OUTPUT"
echo "Use C4-PlantUML includes when rendering; for AWS icons see awslabs/aws-icons-for-plantuml."
