output "cloud_run_job_id" {
  description = "The ID of the created Cloud Run Job."
  value       = google_cloud_run_v2_job.default.id
}

output "cloud_scheduler_job_id" {
  description = "The ID of the created Cloud Scheduler Job."
  value       = google_cloud_scheduler_job.default.id
}