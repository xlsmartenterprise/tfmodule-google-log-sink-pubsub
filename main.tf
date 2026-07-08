
resource "google_pubsub_topic" "this" {
  project = var.project_id
  name    = "${var.name}-topic"
}

resource "google_pubsub_subscription" "this" {
  project              = var.project_id
  name                 = "${var.name}-subs"
  topic                = google_pubsub_topic.this.id
  ack_deadline_seconds = var.ack_deadline_seconds
}

resource "google_pubsub_subscription_iam_member" "subscriber" {
  count = var.grant_explicit_subscriber_iam ? 1 : 0

  project      = var.project_id
  subscription = google_pubsub_subscription.this.name
  role         = "roles/pubsub.subscriber"
  member       = "serviceAccount:${var.sa_email}"
}

resource "google_logging_organization_sink" "this" {
  name             = "sink-${var.name}-to-pubsub"
  org_id           = var.org_id
  destination      = "pubsub.googleapis.com/${google_pubsub_topic.this.id}"
  filter           = var.log_filter
  include_children = true
}

resource "google_pubsub_topic_iam_member" "publisher" {
  project = var.project_id
  topic   = google_pubsub_topic.this.name
  role    = "roles/pubsub.publisher"
  member  = google_logging_organization_sink.this.writer_identity
}
