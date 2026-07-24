variable "project_id" {
  description = "The GCP project ID to deploy resources into."
  type        = string
  default     = null
}

variable "region" {
  description = "The GCP region for the migration target resource."
  type        = string
  default     = "us-central1"
}

variable "resource_name" {
  description = "The name/ID of the migration target resource."
  type        = string
  default     = "migration-target-1"
}

variable "description" {
  description = "Description of the migration target."
  type        = string
  default     = "Mapped GCP migration target"
}
