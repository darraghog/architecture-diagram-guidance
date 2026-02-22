/*
 * Example Structurizr DSL workspace for a project deploying to AWS.
 * Demonstrates: system context, container, component, and deployment views.
 * Use as a template; copy into your project and rename system/containers.
 */
workspace "Example AWS System" "An example workspace following C4 and AWS deployment conventions." {

    model {
        /* ---------- People ---------- */
        user = person "User" "Uses the system."

        /* ---------- Software system (your system) ---------- */
        sys = softwareSystem "Transcription Demo" "Processes audio uploads, transcribes, and summarizes." {
            /* Containers = deployable units */
            s3 = container "Transcript Store" "Stores source audio and transcript JSON." "S3"
            lambda = container "Summarization Function" "Triggered by new transcripts; calls Bedrock for summary." "AWS Lambda" {
                handler = component "Handler" "Entry point; parses event and delegates."
                transcriptReader = component "TranscriptReader" "Loads and parses transcript from S3."
                summarizer = component "Summarizer" "Calls Bedrock and formats summary."
                resultWriter = component "ResultWriter" "Writes summary back to S3."
            }
        }

        /* ---------- External systems ---------- */
        transcribe = softwareSystem "Amazon Transcribe" "Speech-to-text."
        bedrock = softwareSystem "Amazon Bedrock" "LLM summarization."

        /* ---------- Relationships (context level) ---------- */
        user -> sys "Uploads audio, retrieves results"
        sys -> transcribe "Sends audio for transcription"
        sys -> bedrock "Sends transcript for summarization"

        /* ---------- Container-level relationships ---------- */
        s3 -> lambda "Triggers on new transcript object"
        lambda -> s3 "Reads transcript, writes summary"
        lambda -> bedrock "Invokes model for summarization"

        /* ---------- Component-level relationships (within Lambda) ---------- */
        handler -> transcriptReader "Delegates load"
        transcriptReader -> summarizer "Passes transcript"
        summarizer -> resultWriter "Passes summary"
        resultWriter -> s3 "Writes object"

        /* ---------- Deployment: Development environment (AWS) ---------- */
        dev = deploymentEnvironment "Development" {
            deploymentNode "AWS" "us-east-1" "Amazon Web Services" {
                deploymentNode "S3" "Transcript bucket" "S3" {
                    containerInstance s3
                }
                deploymentNode "Lambda" "Summarization function" "AWS Lambda" {
                    containerInstance lambda
                }
            }
        }

        /* ---------- Deployment: Production (optional; same shape, different env) ---------- */
        prod = deploymentEnvironment "Production" {
            deploymentNode "AWS" "us-east-1" "Amazon Web Services" {
                deploymentNode "S3" "Transcript bucket" "S3" {
                    containerInstance s3
                }
                deploymentNode "Lambda" "Summarization function" "AWS Lambda" {
                    containerInstance lambda
                }
            }
        }
    }

    views {
        /* System context: one diagram, system as one box */
        systemContext sys "SystemContext" "Context for the Transcription Demo system." {
            include *
            autoLayout tb
        }

        /* Container: deployable units inside the system */
        container sys "Containers" "Containers for the Transcription Demo." {
            include *
            autoLayout tb
        }

        /* Component: zoom into Lambda (example) */
        component lambda "Components" "Internal components of the Summarization Function." {
            include *
            autoLayout lr
        }

        /* Deployment view: Development */
        deployment sys dev "Deployment-Development" "Development deployment on AWS." {
            include *
            autoLayout lr
        }

        /* Deployment view: Production */
        deployment sys prod "Deployment-Production" "Production deployment on AWS." {
            include *
            autoLayout lr
        }
    }
}
