# Architecture diagram export scripts

These scripts export a Structurizr DSL workspace to **Mermaid**, **PlantUML** (C4-PlantUML), and formats suitable for **Draw.io**, so you can render diagrams in your preferred tool with C4 and (optionally) AWS-style shapes and icons.

## Prerequisites

**Structurizr CLI** — use either:

1. **Docker** (recommended): `docker pull structurizr/cli:latest`
2. **Local install**: [Structurizr CLI installation](https://docs.structurizr.com/cli/installation) (Java 21+)

Scripts auto-detect: if `structurizr` is on `PATH`, they use it; otherwise they use Docker with the project directory mounted.

## Usage

From this directory (`architecture-diagram-guidance/scripts/`):

```bash
# Export to all targets (default workspace: ../structurizr/workspace.dsl)
./export-all.sh

# Or run individually:
./export-mermaid.sh [workspace.dsl] [output-dir]
./export-plantuml.sh [workspace.dsl] [output-dir]
./export-for-drawio.sh [workspace.dsl] [output-dir]
```

Optional arguments:

- **Workspace**: path to `.dsl` or `.json` (default: `../structurizr/workspace.dsl`).
- **Output dir**: where to write files (default: `../output/<format>/`).

## Outputs

| Script              | Output directory   | Contents |
|---------------------|--------------------|----------|
| `export-mermaid.sh` | `../output/mermaid/` | One `.mmd` file per view. |
| `export-plantuml.sh`| `../output/plantuml/` | One `.puml` file per view (C4-PlantUML). |
| `export-for-drawio.sh` | `../output/drawio/` | PlantUML files + AWS icon/setup notes for Draw.io. |

## Rendering

### Mermaid

- **GitHub/GitLab**: Paste `.mmd` into a fenced code block with `mermaid` language.
- **Local**: Use [Mermaid Live](https://mermaid.live/) or a Mermaid-capable editor.
- **Config**: For Structurizr-generated diagrams you must set **`"securityLevel": "loose"`** (see `mermaid-config.json` in this folder). Example:

  ```json
  { "securityLevel": "loose" }
  ```

### PlantUML (C4-PlantUML)

- **Server**: Use a PlantUML server (e.g. [plantuml.com](https://www.plantuml.com/plantuml)) and include C4-PlantUML (e.g. `!include https://raw.githubusercontent.com/plantuml-stdlib/C4-PlantUML/master/C4_Context.puml`).
- **CLI**: `plantuml -tpng output/plantuml/*.puml` (ensure C4-PlantUML and, if used, AWS icons are on the include path).
- **AWS icons**: For deployment diagrams with **standard AWS icons**, use [awslabs/aws-icons-for-plantuml](https://github.com/awslabs/aws-icons-for-plantuml). Use a wrapper `.puml` that includes the AWS dist and your exported view, or redraw nodes with the library’s macros. See [../plantuml/README-AWS-ICONS.md](../plantuml/README-AWS-ICONS.md) and [../AWS-DEPLOYMENT-DIAGRAM-STANDARDS.md](../AWS-DEPLOYMENT-DIAGRAM-STANDARDS.md).

### Draw.io (diagrams.net)

- **PlantUML**: In Draw.io use **Arrange → Insert → Advanced → PlantUML**, paste the contents of a `.puml` file from `output/drawio/` (or `output/plantuml/`). Adjust layout as needed.
- **AWS shapes**: Use **File → Open Library from → URL** and add an AWS shape library (e.g. from [AWS Architecture Icons](https://aws.amazon.com/architecture/icons/)). For PlantUML-based diagrams you can add AWS icons via the AWS PlantUML library and then insert the resulting PlantUML; for hand-drawn deployment diagrams, use the Draw.io AWS library.
- **Mermaid**: If your Draw.io version supports it, **Insert → Advanced → Mermaid** and paste `.mmd` content.

## C4 and cloud provider conventions

- **C4**: The Structurizr workspace and exports follow C4 (system context, container, component, deployment). Use the same `.dsl` as the single source of truth.
- **AWS**: Deployment nodes in the `.dsl` use names/tags that align with AWS (e.g. "S3", "Lambda"). Use the AWS icon set in PlantUML or Draw.io for deployment diagrams so nodes match familiar AWS shapes.

## Files in this directory

- `export-mermaid.sh` — export to Mermaid.
- `export-plantuml.sh` — export to PlantUML (C4-PlantUML).
- `export-for-drawio.sh` — export PlantUML + generate Draw.io usage notes (and optional AWS icon reference).
- `export-all.sh` — run all of the above.
- `mermaid-config.json` — Mermaid config with `securityLevel: "loose"` for Structurizr exports.
- `README.md` — this file.
