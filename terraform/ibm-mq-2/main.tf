resource "terraform_data" "manual_review" {
  input = {
    target_service = "Pub/Sub"
    plugin         = "generic_gcp_plugin"
    resource_name  = "migration-target-1"
  }
}
