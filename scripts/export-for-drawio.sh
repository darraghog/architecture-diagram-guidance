#!/usr/bin/env bash
# Export Structurizr workspace for use in Draw.io: PlantUML + usage notes and AWS icon reference.
# Usage: ./export-for-drawio.sh [workspace-file] [output-dir]
# Defaults: ../structurizr/workspace.dsl, ../output/drawio

set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GUIDANCE_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
WORKSPACE="${1:-$GUIDANCE_DIR/structurizr/workspace.dsl}"
OUTPUT="${2:-$GUIDANCE_DIR/output/drawio}"

if [[ ! -f "$WORKSPACE" ]]; then
  echo "Workspace not found: $WORKSPACE"
  exit 1
fi

mkdir -p "$OUTPUT"

# Export to PlantUML (same as export-plantuml.sh) so Draw.io can import via Insert > PlantUML
if command -v structurizr >/dev/null 2>&1; then
  structurizr export -workspace "$WORKSPACE" -format plantuml/c4plantuml -output "$OUTPUT"
else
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

# Write Draw.io usage notes and AWS icon reference
cat > "$OUTPUT/DRAWIO-USAGE.md" << 'DRAWIO_NOTES'
# Using these diagrams in Draw.io (diagrams.net)

## C4 and deployment diagrams (PlantUML)

1. Open Draw.io (https://app.diagrams.net or desktop).
2. **Arrange → Insert → Advanced → PlantUML**.
3. Paste the contents of the `.puml` file you want (e.g. SystemContext-*.puml, Deployment-*.puml).
4. Click **Insert** to add the diagram. You can then resize and position it.

## AWS shapes and icons

- **Official AWS Architecture Icons**: https://aws.amazon.com/architecture/icons/
  - Download the set (e.g. SVG/PNG or the Draw.io-compatible library if available).
- In Draw.io: **File → Open Library from → URL** or **Import** and add an AWS shape library.
- For deployment diagrams, place AWS service icons on or next to deployment nodes for clarity.
- **AWS icons for PlantUML** (for use when rendering PlantUML outside Draw.io, or for reference):
  https://github.com/awslabs/aws-icons-for-plantuml

## Mermaid alternative

If your Draw.io version supports Mermaid: use the Mermaid export from `../output/mermaid/` and **Insert → Advanced → Mermaid**, then paste the `.mmd` content.
DRAWIO_NOTES

echo "Draw.io-ready PlantUML and usage notes written to: $OUTPUT"
echo "See $OUTPUT/DRAWIO-USAGE.md for how to import into Draw.io and use AWS icons."
