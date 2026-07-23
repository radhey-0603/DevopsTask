resource "terraform_data" "manual_review" {
  input = {
    target_service = "Cloud Scheduler + Cloud Run Jobs"
    plugin         = "generic_gcp_plugin"
    resource_name  = "migration-target-1"
  }
}
