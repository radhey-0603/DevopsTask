output "migration_target_id" {
  description = "The ID of the created Database Migration Service connection profile."
  value       = google_clouddms_connection_profile.migration_target.id
}

output "migration_target_name" {
  description = "The full resource name of the migration target connection profile."
  value       = google_clouddms_connection_profile.migration_target.name
}
