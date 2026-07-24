output "service_url" {
  description = "The URL of the deployed Cloud Run service"
  value       = google_cloud_run_v2_service.main.uri
}

output "service_id" {
  description = "The ID of the deployed Cloud Run service"
  value       = google_cloud_run_v2_service.main.id
}
