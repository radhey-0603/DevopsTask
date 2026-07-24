output "service_url" {
  description = "The main URL at which the deployed Cloud Run service is available."
  value       = google_cloud_run_v2_service.main.uri
}

output "service_name" {
  description = "The name of the deployed Cloud Run service."
  value       = google_cloud_run_v2_service.main.name
}
