output "instance_name" {
  description = "The name of the database instance"
  value       = google_sql_database_instance.main.name
}

output "instance_connection_name" {
  description = "The connection name of the instance to be used in connection strings"
  value       = google_sql_database_instance.main.connection_name
}

output "database_name" {
  description = "The name of the created database"
  value       = google_sql_database.main.name
}

output "public_ip_address" {
  description = "The public IPv4 address assigned for the Cloud SQL instance"
  value       = google_sql_database_instance.main.public_ip_address
}
