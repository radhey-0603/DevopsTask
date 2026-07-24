terraform {
  required_version = ">= 1.3.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 4.80.0, < 6.0.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

# Migration Center Group representing the migration target
resource "google_migration_center_group" "main" {
  project      = var.project_id
  location     = var.region
  group_id     = var.resource_name
  display_name = var.resource_name
  description  = var.description

  labels = {
    environment = "migration"
    managed_by  = "terraform"
    status      = "requires-human-review"
  }
}
