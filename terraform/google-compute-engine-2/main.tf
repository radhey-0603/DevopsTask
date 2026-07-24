# Note: Requires human review before deployment.

resource "google_clouddms_connection_profile" "migration_target" {
  connection_profile_id = var.resource_name
  location              = var.region
  display_name          = var.description

  labels = {
    review_required = "true"
    status          = "manual-review-needed"
  }

  postgresql {
    host     = "127.0.0.1"
    port     = 5432
    username = "postgres"
  }
}
