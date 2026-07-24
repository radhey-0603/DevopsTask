# Service account for Cloud Scheduler to invoke Cloud Run Job
resource "google_service_account" "scheduler_sa" {
  account_id   = "${var.resource_name}-scheduler-sa"
  display_name = "Cloud Scheduler SA for ${var.resource_name}"
  description  = "Mapped GCP migration target - Requires human review before deployment."
  project      = var.project_id
}

# Cloud Run Job
resource "google_cloud_run_v2_job" "job" {
  name        = var.resource_name
  location    = var.region
  project     = var.project_id
  description = "Mapped GCP migration target - Requires human review before deployment."

  template {
    template {
      containers {
        image = var.container_image
      }
    }
  }
}

# IAM member allowing Cloud Scheduler to trigger the Cloud Run Job
resource "google_cloud_run_v2_job_iam_member" "invoker" {
  project  = google_cloud_run_v2_job.job.project
  location = google_cloud_run_v2_job.job.location
  name     = google_cloud_run_v2_job.job.name
  role     = "roles/run.invoker"
  member   = "serviceAccount:${google_service_account.scheduler_sa.email}"
}

# Cloud Scheduler Job to execute Cloud Run Job
resource "google_cloud_scheduler_job" "scheduler" {
  name        = "${var.resource_name}-scheduler"
  description = "Mapped GCP migration target - Requires human review before deployment."
  schedule    = var.schedule
  time_zone   = "UTC"
  region      = var.region
  project     = var.project_id

  http_target {
    http_method = "POST"
    uri         = "https://${var.region}-run.googleapis.com/v2/projects/${var.project_id}/locations/${var.region}/jobs/${google_cloud_run_v2_job.job.name}:run"

    oidc_token {
      service_account_email = google_service_account.scheduler_sa.email
      audience              = "https://${var.region}-run.googleapis.com/"
    }
  }

  depends_on = [
    google_cloud_run_v2_job_iam_member.invoker
  ]
}