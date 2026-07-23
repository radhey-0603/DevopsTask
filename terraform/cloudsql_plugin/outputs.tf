output "instance_connection_name" {
  description = "The connection name of the Cloud SQL instance to be used in connection strings."
  value       = google_sql_database_instance.main.connection_name
}

output "instance_self_link" {
  description = "The URI of the created Cloud SQL instance."
  value       = google_sql_database_instance.main.self_link
}

output "database_name" {
  description = "The name of the created database."
  value       = google_sql_database.main.name
}
