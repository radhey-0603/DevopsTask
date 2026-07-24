output "migration_group_id" {
  description = "The unique identifier of the Migration Center group."
  value       = google_migration_center_group.main.id
}

output "migration_group_name" {
  description = "The resource name of the Migration Center group."
  value       = google_migration_center_group.main.name
}
