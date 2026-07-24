terraform {
  required_version = ">= 1.3.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 4.50.0"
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