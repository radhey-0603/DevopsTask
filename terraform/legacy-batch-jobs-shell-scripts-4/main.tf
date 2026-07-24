resource "google_cloud_run_v2_job" "default" {
  name     = var.resource_name
  location = var.region

  template {
    template {
      containers {
        image = "us-docker.pkg.dev/cloudrun/container/job:latest"

        resources {
          limits = {
            cpu    = "1000m"
            memory = "512Mi"
          }
        }
      }
    }
  }
}

resource "google_service_account" "scheduler_sa" {
  account_id   = "${var.resource_name}-sched-sa"
  display_name = "Cloud Scheduler SA for ${var.resource_name}"
}

resource "google_cloud_run_v2_job_iam_member" "invoker" {
  project  = google_cloud_run_v2_job.default.project
  location = google_cloud_run_v2_job.default.location
  name     = google_cloud_run_v2_job.default.name
  role     = "roles/run.invoker"
  member   = "serviceAccount:${google_service_account.scheduler_sa.email}"
}

resource "google_cloud_scheduler_job" "default" {
  name        = "${var.resource_name}-scheduler"
  description = "${var.description} - Managed by Terraform"
  region      = var.region
  schedule    = "0 0 * * *"
  time_zone   = "UTC"

  http_target {
    http_method = "POST"
    uri         = "https://${var.region}-run.googleapis.com/apis/run.googleapis.com/v1/namespaces/${var.project_id}/jobs/${google_cloud_run_v2_job.default.name}:run"

    oauth_token {
      service_account_email = google_service_account.scheduler_sa.email
      scope                 = "https://www.googleapis.com/auth/cloud-platform"
    }
  }
}
