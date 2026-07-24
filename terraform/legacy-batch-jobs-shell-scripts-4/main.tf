resource "google_service_account" "scheduler_sa" {
  account_id   = "${var.resource_name}-scheduler-sa"
  display_name = "Cloud Scheduler SA for ${var.resource_name}"
  project      = var.project_id
}

resource "google_cloud_run_v2_job" "default" {
  name     = var.resource_name
  location = var.region
  project  = var.project_id

  template {
    template {
      containers {
        image = "us-docker.pkg.dev/cloudrun/container/job:latest"
      }
    }
  }
}

resource "google_cloud_run_v2_job_iam_member" "scheduler_invoker" {
  project  = var.project_id
  location = google_cloud_run_v2_job.default.location
  name     = google_cloud_run_v2_job.default.name
  role     = "roles/run.invoker"
  member   = "serviceAccount:${google_service_account.scheduler_sa.email}"
}

resource "google_cloud_scheduler_job" "default" {
  name        = "${var.resource_name}-scheduler"
  description = "Mapped GCP migration target"
  schedule    = "0 0 * * *"
  time_zone   = "Etc/UTC"
  region      = var.region
  project     = var.project_id

  http_target {
    http_method = "POST"
    uri         = "https://${var.region}-run.googleapis.com/v2/projects/${var.project_id}/locations/${var.region}/jobs/${google_cloud_run_v2_job.default.name}:run"

    oauth_token {
      service_account_email = google_service_account.scheduler_sa.email
      scope                 = "https://www.googleapis.com/auth/cloud-platform"
    }
  }
}