# Using AWS icons with C4-PlantUML deployment diagrams

Structurizr CLI exports deployment views to C4-PlantUML (`.puml`) without AWS icons. To render with **standard AWS icons**, use [awslabs/aws-icons-for-plantuml](https://github.com/awslabs/aws-icons-for-plantuml) and either a wrapper diagram or post-processing.

## Option 1: Include AWS sprites in a wrapper

1. Clone or download [awslabs/aws-icons-for-plantuml](https://github.com/awslabs/aws-icons-for-plantuml) (e.g. under `vendor/` or `plantuml/aws-icons`).
2. Create a wrapper `.puml` that:
   - Includes the AWS common and service-specific files (e.g. S3, Lambda).
   - Includes your Structurizr-exported deployment diagram, or redefines deployment nodes to use AWS sprites.

Example (adjust paths to your export and AWS icons dist):

```plantuml
@startuml
!define AWSPuml path/to/aws-icons-for-plantuml/dist
!include AWSPuml/AWSCommon.puml
!include AWSPuml/Storage/AmazonS3.puml
!include AWSPuml/Compute/AWSLambda.puml

' Then include the Structurizr-exported deployment .puml, or redraw nodes using
' Rectangle2(s3, "S3", "Transcript bucket", $AWS_S3) etc. See awslabs/aws-icons-for-plantuml examples.
!include path/to/structurizr-Deployment-Development.puml
@enduml
```

The exported C4-PlantUML file uses `Deployment_Node()`; replacing those with AWS sprite macros (where the library provides them) yields AWS-styled nodes. See the [aws-icons-for-plantuml documentation](https://github.com/awslabs/aws-icons-for-plantuml#usage) for exact macro names and usage.

## Option 2: URL includes (for PlantUML server)

If you render via a PlantUML server that can fetch URLs:

```plantuml
!define AWSPuml https://raw.githubusercontent.com/awslabs/aws-icons-for-plantuml/v20.0/dist
!includeurl AWSPuml/AWSCommon.puml
!includeurl AWSPuml/Storage/AmazonS3.puml
!includeurl AWSPuml/Compute/AWSLambda.puml
```

Then include your deployment diagram or redraw with AWS macros.

## C4 + AWS standards

For full AWS deployment diagram standards and icon usage in Structurizr, Mermaid, PlantUML, and Draw.io, see [AWS-DEPLOYMENT-DIAGRAM-STANDARDS.md](../AWS-DEPLOYMENT-DIAGRAM-STANDARDS.md).
