# Changelog

All notable changes to this module will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-07-08

### Added

#### Core Functionality
- Initial release of the `tfmodule-google-log-sink-pubsub` module
- Organization-level Cloud Logging sink (`google_logging_organization_sink`) with configurable `log_filter` and `include_children = true`

#### Pub/Sub
- Dedicated Pub/Sub topic per log type, named `${var.name}-topic`
- Dedicated Pub/Sub pull subscription per log type, named `${var.name}-subs`, with configurable `ack_deadline_seconds` (default `60`)

#### Security / IAM
- Automatic `roles/pubsub.publisher` grant on the topic to the log sink's `writer_identity`
- Optional explicit `roles/pubsub.subscriber` grant on the subscription to a consumer service account via `sa_email`, toggled by `grant_explicit_subscriber_iam` (default `true`)

### Requirements
- Terraform >= 1.5.0
- Google Provider >= 7.0.0, < 8.0.0
- Google Beta Provider >= 7.0.0, < 8.0.0