# Architecture diagram guidance (C4 + AWS)

Reusable guidance and tooling for architecture diagrams on projects that deploy to AWS: **C4 model** (system context, container, component) plus **deployment diagrams** using cloud provider conventions. All diagrams are defined as **Structurizr DSL** and exported to Mermaid, PlantUML, and Draw.io.

## Contents

| Item | Description |
|------|-------------|
| **ARCHITECTURE-DIAGRAM-BEST-PRACTICES.md** | Best practices for C4 (context, container, component) and AWS deployment diagrams. |
| **AWS-DEPLOYMENT-DIAGRAM-STANDARDS.md** | Standards for detailed AWS deployment diagrams; C4 DSL conventions; rendering with standard AWS icons (Structurizr, Mermaid, PlantUML, Draw.io). |
| **structurizr/workspace.dsl** | Example Structurizr workspace: context, container, component, and deployment views. |
| **plantuml/README-AWS-ICONS.md** | Using awslabs/aws-icons-for-plantuml with C4-PlantUML deployment exports. |
| **scripts/** | Export scripts and config: Mermaid, PlantUML (C4-PlantUML), Draw.io. |

## Quick start

1. **Copy or link** this folder into your repo (or use it as a reference).
2. **Edit** `structurizr/workspace.dsl` (or your own `.dsl`) to match your system and AWS deployment.
3. **Export** from `scripts/`:
   ```bash
   cd scripts
   ./export-all.sh
   ```
4. **Render** the outputs (see `scripts/README.md`):
   - **Mermaid**: use `mermaid-config.json` with `securityLevel: "loose"`.
   - **PlantUML**: use C4-PlantUML includes; optionally AWS icons for PlantUML.
   - **Draw.io**: Insert → Advanced → PlantUML (paste `.puml`); add AWS shape library as needed.

## Cursor rule

To use this as Cursor rules in a project, add a rule that points at your Structurizr and architecture docs (see the `architecture-diagrams.mdc` example in a project’s `.cursor/rules/` and set `globs` or paths to your `.dsl` and architecture files).

## References

- [C4 model](https://c4model.com/)
- [Structurizr DSL](https://docs.structurizr.com/dsl)
- [Structurizr CLI export](https://docs.structurizr.com/cli/export)
- [AWS Architecture Icons](https://aws.amazon.com/architecture/icons/)
- [AWS icons for PlantUML](https://github.com/awslabs/aws-icons-for-plantuml)
