# tfmodule-google-log-sink-pubsub

Creates an organization-level Cloud Logging sink that routes filtered logs to a dedicated Pub/Sub topic, along with the supporting subscription and IAM bindings required for a consumer (e.g. an SIEM service account) to pull messages.

## Features

- Organization-level log sink (`google_logging_organization_sink`) with `include_children = true`, so logs from all folders and projects under the org are captured
- Dedicated Pub/Sub topic and pull subscription created per log type/name
- Automatically grants `roles/pubsub.publisher` on the topic to the log sink's writer identity, so the sink can publish without manual IAM steps
- Optional, explicit `roles/pubsub.subscriber` grant on the subscription for a consumer service account (`grant_explicit_subscriber_iam`), useful for auditability even if that service account already has a broader project-level grant
- Configurable Pub/Sub subscription ack deadline
- Naming convention based on a short `name` input (e.g. `ngfw`, `cloudsql`, `audit`) to keep topic/subscription/sink names consistent and easy to identify

## Usage

### Basic Example
```hcl
module "log_sink_audit" {
  source = "./tfmodule-google-log-sink-pubsub"

  project_id = "my-logging-project"
  org_id     = "123456789012"
  name       = "audit"
  log_filter = "logName:\"cloudaudit.googleapis.com\""
  sa_email   = "elastic-sa@my-logging-project.iam.gserviceaccount.com"
}
```

### Examples 2
```hcl
module "log_sink_ngfw" {
  source = "./tfmodule-google-log-sink-pubsub"

  project_id = "my-logging-project"
  org_id     = "123456789012"
  name       = "ngfw"
  log_filter = <<-EOT
    resource.type="gce_subnetwork"
    AND logName:"compute.googleapis.com%2Ffirewall"
  EOT

  ack_deadline_seconds          = 120
  sa_email                      = "elastic-sa@my-logging-project.iam.gserviceaccount.com"
  grant_explicit_subscriber_iam = true
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| project_id | GCP project ID where the Pub/Sub topic & subscription are created | `string` | n/a | yes |
| org_id | GCP Organization ID for the log sink (organization level) | `string` | n/a | yes |
| name | Short log type name, used for resource naming (e.g. "ngfw", "cloudsql", "audit") | `string` | n/a | yes |
| log_filter | Cloud Logging filter expression (inclusion filter) for this sink | `string` | n/a | yes |
| ack_deadline_seconds | Ack deadline for the Pub/Sub subscription | `number` | `60` | no |
| sa_email | Service account email (elastic-sa) that will subscribe to this subscription | `string` | n/a | yes |
| grant_explicit_subscriber_iam | Explicitly grant roles/pubsub.subscriber per-subscription to elastic_sa_email. More auditable for compliance, even though elastic-sa may already have a broad grant at the project level | `bool` | `true` | no |

## Outputs

| Name | Description |
|------|-------------|
| topic_name | Name of the created Pub/Sub topic |
| subscription_name | Name of the created Pub/Sub subscription |
| sink_writer_identity | Writer identity service account of this log sink |

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.5.0 |
| google | >= 7.0.0, < 8.0.0 |
| google-beta | >= 7.0.0, < 8.0.0 |

## Changelog

See [CHANGELOG.md](./CHANGELOG.md) for version history and changes.
