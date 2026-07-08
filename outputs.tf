output "topic_name" {
  value       = google_pubsub_topic.this.name
  description = "Name of the created Pub/Sub topic"
}

output "subscription_name" {
  value       = google_pubsub_subscription.this.name
  description = "Name of the created Pub/Sub subscription"
}

output "sink_writer_identity" {
  value       = google_logging_organization_sink.this.writer_identity
  description = "Writer identity service account of this log sink"
}
