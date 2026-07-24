terraform {
  required_version = ">= 1.3.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 5.0.0"
    }
  }
}

resource "google_pubsub_topic" "main" {
  name    = var.topic_name
  project = var.project_id

  labels = {
    description = "mapped-gcp-migration-target"
    managed_by  = "terraform"
  }

  message_storage_policy {
    allowed_persistence_regions = [
      var.region
    ]
  }
}

resource "google_pubsub_subscription" "main" {
  name    = "${var.topic_name}-subscription"
  topic   = google_pubsub_topic.main.name
  project = var.project_id

  ack_deadline_seconds = 20

  labels = {
    description = "mapped-gcp-migration-target"
    managed_by  = "terraform"
  }
}
