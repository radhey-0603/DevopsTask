output "instance_name" {
  description = "The name of the database instance"
  value       = google_sql_database_instance.default.name
}

output "instance_connection_name" {
  description = "The connection name of the Cloud SQL instance"
  value       = google_sql_database_instance.default.connection_name
}

output "database_name" {
  description = "The name of the created database"
  value       = google_sql_database.default.name
}

output "public_ip_address" {
  description = "The public IP address assigned to the Cloud SQL instance"
  value       = google_sql_database_instance.default.public_ip_address
}
