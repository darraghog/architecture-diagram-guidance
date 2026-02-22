# AWS deployment diagram standards and C4 DSL guidance

Standards for **detailed AWS deployment diagrams** and how to render them with **standard AWS icons** when using C4 model and Structurizr DSL, in **Structurizr**, **Mermaid**, **PlantUML**, and **Draw.io**.

---

## 1. AWS deployment diagram standards

These align with AWS Architecture Center practice and common enterprise documentation needs.

### 1.1 What to document

- **Environments** — Distinct deployment environments (e.g. Development, Staging, Production) with clear naming.
- **Account and region** — Which AWS account and region(s); model Region as a top-level deployment node where it matters.
- **Service topology** — Which AWS services host your containers (Lambda, S3, ECS, RDS, etc.) and how they connect.
- **Data flow** — Direction of data (e.g. S3 → Lambda, API → RDS) with labels, not just “connects to”.
- **Key integrations** — External systems (e.g. Amazon Transcribe, Amazon Bedrock), other accounts, or VPC/network boundaries if relevant. In Structurizr deployment views, add **infrastructure nodes** for external AWS services used by your containers (deployment views can only include deployment nodes, infrastructure nodes, and container instances—not other software systems). Tag them with the AWS theme so they get the correct icons.

### 1.2 Hierarchy and naming

- **Region** — Use official region names (e.g. `us-east-1`). Prefer one deployment environment per diagram (one region per view unless you explicitly show multi-region).
- **Service nodes** — Name deployment nodes after the AWS service (e.g. “S3”, “Lambda”, “RDS”) and add a short description (e.g. “Transcript bucket”, “Summarization function”).
- **Consistency** — Use the same naming and hierarchy in IaC (e.g. CloudFormation) and runbooks so diagrams match reality.

### 1.3 Standard AWS icon usage

- Use **official AWS Architecture Icons** where the tool supports them: [AWS Architecture Icons](https://aws.amazon.com/architecture/icons/) (download, or use tool-specific libraries below).
- Prefer **simple, flat icons** for diagrams; reserve 3D/isometric for presentations if needed.
- **One icon per service type** — e.g. one S3 icon for the bucket node, one Lambda icon for the function node — so readers instantly recognise the service.

### 1.4 Scope and detail

- **Enough for ops and onboarding** — Show deployable units, main AWS services, and critical data paths. Omit low-level details (e.g. every ENI, every IAM role) unless necessary.
- **Update with code** — Prefer a single source of truth (e.g. Structurizr DSL) and regenerate or review diagrams when infrastructure or containers change.

---

## 2. C4 DSL conventions for AWS deployment diagrams

In Structurizr DSL, deployment views are the right place for AWS-specific detail. Use these conventions so **tags and names** map cleanly to AWS icons in every renderer.

### 2.1 Deployment environment and hierarchy

- One `deploymentEnvironment` per environment (e.g. `Development`, `Production`).
- Model **Region** as the first child `deploymentNode` under the environment (name = region, e.g. `us-east-1`; description/technology = “Amazon Web Services” or “AWS”).
- Model **AWS services** as child deployment nodes of the region (or of an AZ/node if you show AZs). Use the **technology** parameter and **tags** (see below) so renderers can apply the correct icon.

Example pattern:

```
deploymentEnvironment "Production" {
    deploymentNode "AWS" "us-east-1" "Amazon Web Services" {
        deploymentNode "S3" "Transcript bucket" "S3" { ... }
        deploymentNode "Lambda" "Summarization function" "AWS Lambda" { ... }
    }
}
```

### 2.2 Tags for Structurizr (AWS theme)

Structurizr’s **Amazon Web Services theme** uses **tags** to assign icons and colours. Tag **deployment nodes** (and infrastructure nodes) with the exact tag string the theme expects.

**Format:** `Amazon Web Services - <Service>` (exact spelling and hyphenation matter).

**Common tags (check theme JSON for full list; 2023.01.31 theme uses exact strings below):**

| AWS service / concept | Structurizr theme tag (2023.01.31) |
|----------------------|-------------------------------------|
| Cloud (top-level)     | `Amazon Web Services - Cloud` |
| Region               | `Amazon Web Services - Region` |
| S3 (bucket)          | `Amazon Web Services - Simple Storage Service S3 Standard` (theme has no plain "S3" tag) |
| Lambda               | `Amazon Web Services - Lambda` |
| EC2                  | `Amazon Web Services - EC2` |
| RDS                  | `Amazon Web Services - RDS` |
| RDS MySQL instance   | `Amazon Web Services - RDS MySQL instance` |
| Route 53             | `Amazon Web Services - Route 53` |
| Elastic Load Balancing | `Amazon Web Services - Elastic Load Balancing` |
| API Gateway          | `Amazon Web Services - API Gateway` |
| DynamoDB             | `Amazon Web Services - DynamoDB` |
| CloudWatch           | (see theme) |
| Bedrock              | (see theme) |

**Apply theme in DSL:**

```
views {
    deployment sys prod "Deployment-Production" "..." {
        include *
        autoLayout lr
    }
    theme https://static.structurizr.com/themes/amazon-web-services-2023.01.31/theme.json
}
```

**Apply tags in model:** add a `tags` block to each deployment node, e.g.:

```
deploymentNode "S3" "Transcript bucket" "S3" {
    tags "Amazon Web Services - Simple Storage Service S3 Standard"
    containerInstance s3
}
```

**External AWS systems (Transcribe, Bedrock, etc.):** Tag **software system** elements too so they get AWS icons in system context and container views, e.g. `softwareSystem "Amazon Transcribe" "..." { tags "Amazon Web Services - Transcribe" }`. Use the theme JSON to find the exact tag (e.g. Transcribe is `Amazon Web Services - Transcribe`). Note: the 2023.01.31 theme has no dedicated **Amazon Bedrock** tag; use `Amazon Web Services - Category Machine Learning` as a fallback until a newer theme adds Bedrock.

Use the **theme browser** or the theme JSON to get the exact tag string for each service; the 2023 theme uses specific names (e.g. S3 is "Simple Storage Service S3 Standard", not "S3").

**Full tag list:** Use the [Structurizr theme browser](https://structurizr.com/help/themes) and open the AWS theme JSON to see all supported element tags.

### 2.3 Naming for export (Mermaid, PlantUML, Draw.io)

- **Technology** — Set the third parameter of `deploymentNode` to the service name (e.g. `S3`, `AWS Lambda`, `Amazon RDS`). Exports often use this for layout; icon mapping may use tags (Structurizr) or technology (PlantUML wrappers).
- **Consistent service names** — Use names that match the icon libraries: “S3”, “Lambda”, “RDS”, “API Gateway”, etc., so post-processing or wrapper diagrams can map them to AWS icons.

---

## 3. Rendering with standard AWS icons

### 3.1 Structurizr (Lite / Cloud / on-premises)

- **Use the AWS theme** — Add `theme https://static.structurizr.com/themes/amazon-web-services-2023.01.31/theme.json` (or the “icons only” variant) to your views.
- **Tag every deployment node** with the matching `Amazon Web Services - <Service>` tag.
- **Result:** Deployment diagrams render with official AWS icons and (with the full theme) colours. Works in Structurizr Lite, Cloud, and on-premises; **not** in the Mermaid/PlantUML/DOT exports from the CLI (exports are unstyled).

### 3.2 Mermaid

- **Limitation:** Structurizr CLI export to Mermaid does **not** include AWS icons. Mermaid’s own **architecture diagram** type can use Iconify’s `logos` set (e.g. `logos:aws-lambda`, `logos:aws-s3`) but coverage is limited and not the full AWS set.
- **Options:**
  1. **Use Mermaid for structure only** — Export from Structurizr for C4 structure; accept generic shapes, or add a note “For AWS icons, use Structurizr Lite or PlantUML”.
  2. **Hand-author Mermaid** — For a single deployment diagram, use [architecture-beta](https://mermaid.js.org/syntax/architecture.html) and reference Iconify logos, e.g. `service lambda(logos:aws-lambda)[Lambda]`. Icon set: [Iconify logos](https://icon-sets.iconify.design/logos/).
- **Config:** For Structurizr-generated Mermaid, set `"securityLevel": "loose"` in Mermaid config.

### 3.3 PlantUML (C4-PlantUML + AWS icons)

- **C4-PlantUML:** Structurizr CLI export produces `.puml` files that `!include` C4-PlantUML (e.g. `C4_Deployment.puml`). These do **not** include AWS icons by default.
- **AWS icons:** Use [awslabs/aws-icons-for-plantuml](https://github.com/awslabs/aws-icons-for-plantuml). Download the release or clone the repo; sprites are under `dist/`.
- **Two ways to get AWS icons:**

  **A) Wrapper diagram (recommended)** — Create a wrapper `.puml` that includes the AWS common/sprite definitions and then includes the Structurizr-generated deployment diagram. Override or wrap `Deployment_Node` so nodes use AWS sprites by service name/type. This requires a small amount of PlantUML (or a script that injects `!include` and sprite usage into the exported file).

  **B) Post-process export** — After export, prepend to the deployment `.puml` something like:

  ```
  !define AWSPuml https://raw.githubusercontent.com/awslabs/aws-icons-for-plantuml/v20.0/dist
  !includeurl AWSPuml/AWSCommon.puml
  !includeurl AWSPuml/Storage/AmazonS3.puml
  !includeurl AWSPuml/Compute/AWSLambda.puml
  ```

  Then adjust the diagram to use the AWS macros/sprites for the deployment nodes (e.g. by matching node name/technology to the AWS icon macro). Exact syntax depends on the aws-icons-for-plantuml API (see their examples).

- **Rendering:** Use PlantUML server or CLI with access to C4-PlantUML and the AWS icons repo (local path or URL). Result: C4 deployment diagram with standard AWS icons.

### 3.4 Draw.io (diagrams.net)

- **Built-in AWS shapes** — Draw.io includes AWS architecture shape libraries. Enable them via **More Shapes** → **Networking** (or **Cloud**) → enable the AWS library (e.g. “AWS 2024” or the version your organisation uses).
- **Using Structurizr export in Draw.io:**
  1. Export deployment view to **PlantUML** (C4-PlantUML) from Structurizr CLI.
  2. In Draw.io: **Arrange → Insert → Advanced → PlantUML** and paste the `.puml` content. You get the C4 structure but PlantUML’s default C4 styling (no AWS icons inside the inserted diagram).
  3. **Add AWS icons:** Open the AWS shape library, then drag standard AWS icons (S3, Lambda, etc.) onto the canvas. Align them with or replace the PlantUML-generated nodes, or use them as a legend.
- **Alternative:** Use Draw.io’s **Arrange → Insert → Template → Cloud → AWS** to start from an AWS template, then manually recreate the deployment topology from your C4/Structurizr model so that every node is a standard AWS shape. Keeps diagrams fully in Draw.io with official icons; the Structurizr DSL remains the single source of truth for what to draw.

### 3.5 Summary: where you get AWS icons

| Renderer      | Standard AWS icons? | How |
|---------------|---------------------|-----|
| **Structurizr** (Lite/Cloud) | Yes | Use AWS theme + tag deployment nodes with `Amazon Web Services - <Service>`. |
| **Mermaid**   | Partial (Iconify logos) | Use architecture diagram + `logos:aws-*`; or use Mermaid for structure only. |
| **PlantUML**  | Yes | C4-PlantUML export + [awslabs/aws-icons-for-plantuml](https://github.com/awslabs/aws-icons-for-plantuml); use wrapper or post-process to attach sprites to deployment nodes. |
| **Draw.io**   | Yes | Enable built-in AWS shape library; use with PlantUML insert or redraw from DSL. |

---

## 4. Checklist for C4 DSL AWS deployment diagrams

- [ ] One `deploymentEnvironment` per environment; deployment view per environment.
- [ ] Region modelled as top-level deployment node (e.g. “AWS” / “us-east-1”) with appropriate tag.
- [ ] Every AWS service as a deployment node with **technology** set (e.g. “S3”, “AWS Lambda”).
- [ ] For **Structurizr**: AWS theme URL in `views`; every deployment node tagged with `Amazon Web Services - <Service>`.
- [ ] Relationships between deployment nodes labelled (e.g. “S3 event”, “Reads/writes”).
- [ ] **External services** that deployed components use are shown in the deployment view as **infrastructure nodes** (with AWS theme tags) and related from the appropriate container(s).
- [ ] Container instances placed on the node that runs them (e.g. Lambda container on Lambda node).
- [ ] Names align with IaC and runbooks; diagram updated when infrastructure changes.

---

## 5. References

- [AWS Architecture Icons](https://aws.amazon.com/architecture/icons/)
- [AWS Reference Architecture Diagrams](https://aws.amazon.com/architecture/reference-architecture-diagrams)
- [Document and centralize architecture diagrams (Security IR)](https://docs.aws.amazon.com/security-ir/latest/userguide/document-and-centralize-architecture-diagrams.html)
- [Structurizr – Amazon Web Services (cookbook)](https://docs.structurizr.com/dsl/cookbook/amazon-web-services)
- [Structurizr – Themes](https://docs.structurizr.com/dsl/cookbook/themes)
- [Structurizr theme browser](https://structurizr.com/help/themes)
- [C4-PlantUML](https://github.com/plantuml-stdlib/C4-PlantUML)
- [awslabs/aws-icons-for-plantuml](https://github.com/awslabs/aws-icons-for-plantuml)
- [Draw.io – AWS diagrams](https://www.drawio.com/blog/aws-diagrams)
- [Mermaid – Architecture diagrams](https://mermaid.js.org/syntax/architecture.html)
