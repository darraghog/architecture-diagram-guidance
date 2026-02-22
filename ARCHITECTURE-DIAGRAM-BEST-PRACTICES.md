# Architecture Diagram Best Practices

Guidance for creating and maintaining architecture diagrams for projects that deploy to AWS, using the **C4 model** and **Structurizr** as the single source of truth.

---

## 1. C4 model levels

### 1.1 System context (Level 1)

**Purpose:** Show the system as a single box and its relationship to users and external systems.

**Best practices:**
- **One diagram per system** — one context diagram per software system.
- **Minimal elements** — only: users (people), your system (one box), external systems. No internal components.
- **Active relationship labels** — e.g. "sends transcripts to", "invokes", "reads from"; avoid "connects to" or "uses".
- **Quick to read** — aim for comprehension in under 30 seconds; 5–9 elements is a good target.
- **Stable** — context changes slowly; update when system boundaries or external integrations change.

### 1.2 Container (Level 2)

**Purpose:** Show deployable units (web apps, APIs, databases, workers) and how they communicate.

**Best practices:**
- **One container diagram per system** — this is the most useful diagram for most teams (context + container is often enough).
- **Containers = deployable units** — e.g. "Web App", "API", "Database", "Lambda", "S3 Bucket" (when it has clear behaviour).
- **Label technology** — include tech in description or tag (e.g. "Lambda", "S3", "PostgreSQL") for deployment and ops.
- **Consistent with deployment** — container names and boundaries should align with what you deploy (e.g. one Lambda = one container).

### 1.3 Component (Level 3)

**Purpose:** Zoom into one container to show internal building blocks.

**Best practices:**
- **One component diagram per container** (only for containers that need it).
- **Components = cohesive modules** — not individual classes; think "bounded context" or "module".
- **Use sparingly** — only for critical or complex containers; many systems need only context + container.
- **Update often** — component structure can change during development; consider generating from code or keeping close to code.

### 1.4 Code (Level 4)

**Purpose:** Show classes/interfaces inside a component.

**Best practices:**
- **Optional** — often replaced by IDE navigation and code; include only when it adds value (e.g. onboarding, critical modules).

---

## 2. Deployment diagrams (cloud provider conventions)

Deployment diagrams show where containers run: regions, nodes, managed services.

### 2.1 AWS deployment diagram conventions

- **Environments** — Use clear deployment environment names: e.g. `Development`, `Staging`, `Production`.
- **Hierarchy** — Model AWS hierarchy where it matters:
  - **Region** (e.g. "us-east-1") as top-level `deploymentNode`.
  - **Availability zone** or **account** as child nodes if you show them.
  - **Service/node** — e.g. "Lambda", "S3", "RDS", "ECS" as deployment nodes; put `containerInstance` on the node that actually runs that container.
- **Naming** — Use names that match AWS concepts (e.g. "Amazon Lambda", "Amazon S3") so exports and icon sets align.
- **Tags** — For **Structurizr** (Lite/Cloud): tag deployment nodes with the AWS theme tag format `Amazon Web Services - <Service>` (e.g. `Amazon Web Services - S3`, `Amazon Web Services - Lambda`) so the AWS theme applies standard icons. For other renderers, see [AWS-DEPLOYMENT-DIAGRAM-STANDARDS.md](AWS-DEPLOYMENT-DIAGRAM-STANDARDS.md).
- **Relationships** — Show data flow or dependency between deployment nodes (e.g. Lambda → S3, API → RDS) with clear labels.
- **No over-detail** — Omit low-level details (e.g. every ENI) unless necessary; focus on what ops and developers need.

**Standard AWS icons:** See [AWS-DEPLOYMENT-DIAGRAM-STANDARDS.md](AWS-DEPLOYMENT-DIAGRAM-STANDARDS.md) for detailed standards and for using standard AWS icons in Structurizr, Mermaid, PlantUML, and Draw.io.

### 2.2 Structurizr deployment view

- Define a `deploymentEnvironment` per environment.
- Use `deploymentNode` for infrastructure; nest for hierarchy (e.g. Region → Lambda).
- Use `containerInstance <container>` to place a container on a node.
- Use `deployment * <environment>` view and `include *` (or explicit include/exclude) to show the deployment view.

---

## 3. Structurizr as single source of truth

- **Define once** in Structurizr DSL (`.dsl`).
- **Export** to Mermaid, PlantUML, or Draw.io via scripts (see `scripts/README.md`).
- **Version control** the `.dsl` (and optionally exported files) so diagrams stay in sync with the codebase.
- **Layout** — Use `autoLayout tb` or `autoLayout lr` in views for consistent exports; avoid manual layout in the DSL if you rely on export.

---

## 4. Relationship and diagram hygiene

- **Dependencies vs data flow** — Decide whether edges are "depends on" or "data flow"; keep arrow direction and labels consistent.
- **No redundant diagrams** — Create only diagrams that add value; prefer fewer, clearer diagrams.
- **Align with reality** — Keep container and deployment boundaries aligned with actual deployment (e.g. IaC and runbooks).

---

## 5. References

- [C4 model](https://c4model.com/) — Context, container, component, code.
- [Structurizr DSL](https://docs.structurizr.com/dsl) — Language reference and cookbook.
- [Structurizr export](https://docs.structurizr.com/cli/export) — Mermaid, PlantUML, etc.
- [AWS Architecture Icons](https://aws.amazon.com/architecture/icons/) — Official icons.
- [AWS-DEPLOYMENT-DIAGRAM-STANDARDS.md](AWS-DEPLOYMENT-DIAGRAM-STANDARDS.md) — AWS deployment diagram standards and rendering with standard AWS icons (Structurizr, Mermaid, PlantUML, Draw.io).
