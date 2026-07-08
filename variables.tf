variable "project_id" {
  type        = string
  description = "GCP project ID where the Pub/Sub topic & subscription are created"
}

variable "org_id" {
  type        = string
  description = "GCP Organization ID for the log sink (organization level)"
}

variable "name" {
  type        = string
  description = "Short log type name, used for resource naming (e.g. \"ngfw\", \"cloudsql\", \"audit\")"
}

variable "log_filter" {
  type        = string
  description = "Cloud Logging filter expression (inclusion filter) for this sink"
}

variable "ack_deadline_seconds" {
  type        = number
  default     = 60
  description = "Ack deadline for the Pub/Sub subscription"
}

variable "sa_email" {
  type        = string
  description = "Service account email (elastic-sa) that will subscribe to this subscription"
}

variable "grant_explicit_subscriber_iam" {
  type        = bool
  default     = true
  description = "Explicitly grant roles/pubsub.subscriber per-subscription to elastic_sa_email. More auditable for compliance, even though elastic-sa may already have a broad grant at the project level"
}
