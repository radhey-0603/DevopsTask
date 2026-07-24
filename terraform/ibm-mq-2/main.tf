resource "google_pubsub_topic" "main" {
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
