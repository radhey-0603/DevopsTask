terraform {
  required_version = ">= 1.0.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

resource "google_monitoring_custom_service" "main" {
  project      = var.project_id
  service_id   = var.resource_name
  display_name = var.resource_name

  user_labels = {
    description = "custom-gcp-cloud-resource"
    region      = var.region
  }
}
