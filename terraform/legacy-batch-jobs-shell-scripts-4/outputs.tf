output "cloud_run_job_name" {
  description = "The name of the created Cloud Run Job."
  value       = google_cloud_run_v2_job.job.name
}

output "cloud_scheduler_job_name" {
  description = "The name of the created Cloud Scheduler Job."
  value       = google_cloud_scheduler_job.scheduler.name
}

output "service_account_email" {
  description = "The email of the dedicated service account invoking the job."
  value       = google_service_account.scheduler_sa.email
}
