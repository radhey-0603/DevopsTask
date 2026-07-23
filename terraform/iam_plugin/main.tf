terraform {
  required_version = ">= 1.0.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 4.0.0"
    }
  }
}

resource "google_project_iam_member" "main" {
  project = var.project_id
  role    = var.role
  member  = var.principal
}
