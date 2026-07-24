variable "resource_name" {
  type        = string
  description = "The identifier for the migration target connection profile."
  default     = "migration-target-1"
}

variable "region" {
  type        = string
  description = "The GCP region where the migration target will be deployed."
  default     = "us-central1"
}

variable "description" {
  type        = string
  description = "Description of the GCP migration target resource."
  default     = "Mapped GCP migration target"
}
