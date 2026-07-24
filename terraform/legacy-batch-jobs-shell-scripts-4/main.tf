resource "google_service_account" "scheduler" {
  account_id   = "${var.resource_name}-scheduler-sa"
  display_name = "Cloud Scheduler Service Account for ${var.resource_name}"
}

resource "google_cloud_run_v2_job" "default" {
  name     = var.resource_name
  location = var.region

  template {
    template {
      containers {
        image = var.container_image
      }
    }
  }
}

resource "google_cloud_run_v2_job_iam_member" "invoker" {
  project  = google_cloud_run_v2_job.default.project
  location = google_cloud_run_v2_job.default.location
  name     = google_cloud_run_v2_job.default.name
  role     = "roles/run.invoker"
  member   = "serviceAccount:${google_service_account.scheduler.email}"
}

resource "google_cloud_scheduler_job" "default" {
  name        = "${var.resource_name}-scheduler"
  description = "Mapped GCP migration target"
  schedule    = var.schedule
  time_zone   = "UTC"
  region      = var.region

  http_target {
    http_method = "POST"
    uri         = "https://${var.region}-run.googleapis.com/apis/run.googleapis.com/v1/namespaces/${google_cloud_run_v2_job.default.project}/jobs/${google_cloud_run_v2_job.default.name}:run"

    oidc_token {
      service_account_email = google_service_account.scheduler.email
    }
  }
}