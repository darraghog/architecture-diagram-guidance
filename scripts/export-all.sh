#!/usr/bin/env bash
# Export Structurizr workspace to Mermaid, PlantUML, and Draw.io targets.
# Usage: ./export-all.sh [workspace-file]
# Output dirs: ../output/mermaid, ../output/plantuml, ../output/drawio

set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE="${1:-}"

"$SCRIPT_DIR/export-mermaid.sh" $WORKSPACE
"$SCRIPT_DIR/export-plantuml.sh" $WORKSPACE
"$SCRIPT_DIR/export-for-drawio.sh" $WORKSPACE

echo "All exports complete. See ../output/ for mermaid, plantuml, and drawio."
