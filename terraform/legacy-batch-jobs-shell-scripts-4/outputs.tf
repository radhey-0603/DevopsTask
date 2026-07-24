output "cloud_run_job_name" {
  description = "The name of the created Cloud Run Job"
  value       = google_cloud_run_v2_job.default.name
}

output "cloud_run_job_location" {
  description = "The region of the Cloud Run Job"
  value       = google_cloud_run_v2_job.default.location
}

output "cloud_scheduler_job_id" {
  description = "The ID of the Cloud Scheduler Job"
  value       = google_cloud_scheduler_job.default.id
}