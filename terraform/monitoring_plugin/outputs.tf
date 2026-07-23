output "custom_service_id" {
  description = "The service ID of the created custom monitoring service."
  value       = google_monitoring_custom_service.main.service_id
}

output "custom_service_name" {
  description = "The full resource name of the custom monitoring service."
  value       = google_monitoring_custom_service.main.name
}
