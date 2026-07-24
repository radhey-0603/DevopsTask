output "cloud_run_job_name" {
  description = "The name of the created Cloud Run Job."
  value       = google_cloud_run_v2_job.default.name
}

output "cloud_scheduler_job_name" {
  description = "The name of the created Cloud Scheduler Job."
  value       = google_cloud_scheduler_job.default.name
}

output "service_account_email" {
  description = "The email of the Service Account used by Cloud Scheduler."
  value       = google_service_account.scheduler_sa.email
}