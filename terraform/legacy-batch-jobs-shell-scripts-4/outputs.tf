output "cloud_run_job_id" {
  description = "The ID of the created Cloud Run Job."
  value       = google_cloud_run_v2_job.job.id
}

output "cloud_scheduler_job_id" {
  description = "The ID of the created Cloud Scheduler Job."
  value       = google_cloud_scheduler_job.scheduler.id
}

output "service_account_email" {
  description = "The service account email used by Cloud Scheduler."
  value       = google_service_account.scheduler_sa.email
}