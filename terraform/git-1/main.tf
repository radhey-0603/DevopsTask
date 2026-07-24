# Terraform configuration for GCP Database Migration Target Connection Profile.
# MANUAL REVIEW REQUIRED: Verify target database engine and configuration parameters prior to deployment.

terraform {
  required_version = ">= 1.3.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 5.0.0"
    }
  }
}

resource "google_clouddms_connection_profile" "migration_target" {
  project               = var.project_id
  connection_profile_id = var.resource_name
  location              = var.region
  display_name          = var.description

  labels = {
    status          = "manual-review-required"
    managed_by      = "terraform"
    migration_stage = "target-definition"
  }

  # Default target template set to Cloud SQL PostgreSQL. 
  # Review and update details (e.g. database_version, tier, network) for target environment.
  cloudsql {
    settings {
      database_version = "POSTGRES_15"
      tier             = "db-custom-2-7680"
      ip_configuration {
        ipv4_enabled = false
        require_ssl  = true
      }
    }
  }
}
