output "instance_name" {
  description = "The name of the Cloud SQL instance."
  value       = google_sql_database_instance.main.name
}

output "instance_connection_name" {
  description = "The connection name of the Cloud SQL instance used for Cloud SQL Proxy."
  value       = google_sql_database_instance.main.connection_name
}

output "public_ip_address" {
  description = "The public IP address assigned to the Cloud SQL instance."
  value       = google_sql_database_instance.main.public_ip_address
}

output "database_name" {
  description = "The name of the created database."
  value       = google_sql_database.main.name
}