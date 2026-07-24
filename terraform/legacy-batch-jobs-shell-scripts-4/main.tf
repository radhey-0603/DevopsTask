terraform {
  required_version = ">= 1.3.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 4.80.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

# Service Account for Cloud Scheduler to execute Cloud Run Job
resource "google_service_account" "scheduler_sa" {
  account_id   = "${var.resource_name}-scheduler-sa"
  display_name = "Cloud Scheduler Service Account for ${var.resource_name}"
  description  = "Dedicated service account used by Cloud Scheduler to trigger the Cloud Run job."
}

# Cloud Run v2 Job
resource "google_cloud_run_v2_job" "job" {
  name     = var.resource_name
  location = var.region

  template {
    template {
      containers {
        image = var.container_image
      }
    }
  }

  labels = {
    managed_by = "terraform"
    target     = var.resource_name
  }
}

# IAM Binding allowing Scheduler SA to run the Cloud Run Job
resource "google_cloud_run_v2_job_iam_member" "scheduler_invoker" {
  project  = google_cloud_run_v2_job.job.project
  location = google_cloud_run_v2_job.job.location
  name     = google_cloud_run_v2_job.job.name
  role     = "roles/run.invoker"
  member   = "serviceAccount:${google_service_account.scheduler_sa.email}"
}

# Cloud Scheduler Job triggering the Cloud Run Job via REST API
resource "google_cloud_scheduler_job" "scheduler" {
  name        = "${var.resource_name}-schedule"
  description = "Mapped GCP migration target - Triggers ${var.resource_name}"
  schedule    = var.schedule_cron
  time_zone   = var.time_zone
  region      = var.region

  http_target {
    http_method = "POST"
    uri         = "https://${var.region}-run.googleapis.com/v2/projects/${var.project_id}/locations/${var.region}/jobs/${google_cloud_run_v2_job.job.name}:run"

    oauth_token {
      service_account_email = google_service_account.scheduler_sa.email
      scope                 = "https://www.googleapis.com/auth/cloud-platform"
    }
  }
}
