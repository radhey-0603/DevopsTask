output "service_url" {
  description = "The main URL at which the deployed Cloud Run service is available."
  value       = google_cloud_run_v2_service.main.uri
}

output "service_name" {
  description = "The name of the deployed Cloud Run service."
  value       = google_cloud_run_v2_service.main.name
}

output "service_location" {
  description = "The region where the Cloud Run service is deployed."
  value       = google_cloud_run_v2_service.main.location
}
