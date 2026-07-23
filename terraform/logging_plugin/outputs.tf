output "log_bucket_id" {
  description = "The identifier for the Cloud Logging bucket."
  value       = google_logging_project_bucket_config.main.id
}

output "log_bucket_name" {
  description = "The resource name of the Cloud Logging bucket."
  value       = google_logging_project_bucket_config.main.name
}
