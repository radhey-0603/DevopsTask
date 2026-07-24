resource "google_pubsub_topic" "main" {
  name    = var.topic_name
  project = var.project_id

  message_storage_policy {
    allowed_persistence_regions = [
      var.region
    ]
  }

  labels = {
    description = "mapped-gcp-migration-target"
    managed_by  = "terraform"
  }
}