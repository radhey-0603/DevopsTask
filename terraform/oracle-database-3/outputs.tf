output "instance_name" {
  description = "The name of the Cloud SQL instance."
  value       = google_sql_database_instance.main.name
}

output "instance_connection_name" {
  description = "The connection name of the Cloud SQL instance for proxy connections."
  value       = google_sql_database_instance.main.connection_name
}

output "instance_self_link" {
  description = "The URI of the Cloud SQL instance resource."
  value       = google_sql_database_instance.main.self_link
}

output "database_name" {
  description = "The name of the created database."
  value       = google_sql_database.main.name
}
