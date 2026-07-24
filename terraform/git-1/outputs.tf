output "connection_profile_id" {
  description = "The ID of the created DMS target connection profile."
  value       = google_clouddms_connection_profile.migration_target.connection_profile_id
}

output "connection_profile_name" {
  description = "The fully qualified resource name of the target connection profile."
  value       = google_clouddms_connection_profile.migration_target.name
}

output "connection_profile_state" {
  description = "The state of the target connection profile."
  value       = google_clouddms_connection_profile.migration_target.state
}
