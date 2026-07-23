terraform {
  required_version = ">= 1.0.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 4.0.0"
    }
  }
}

resource "google_logging_project_bucket_config" "main" {
  project     = var.project_id
  location    = var.region
  bucket_id   = var.resource_name
  description = var.description
}
