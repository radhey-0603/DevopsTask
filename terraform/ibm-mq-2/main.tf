terraform {
  required_version = ">= 1.3.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

resource "google_pubsub_topic" "topic" {
  name    = var.topic_name
  project = var.project_id

  labels = {
    environment = "migration"
    managed_by  = "terraform"
  }

  message_storage_policy {
    allowed_persistence_regions = [
      var.region
    ]
  }
}
