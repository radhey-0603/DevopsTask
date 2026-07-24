variable "project_id" {
  description = "The GCP project ID where the migration target resource will be deployed."
  type        = string
  default     = null
}

variable "region" {
  description = "The GCP region for the migration target resource."
  type        = string
  default     = "us-central1"
}

variable "resource_name" {
  description = "The resource name identifier for the migration target."
  type        = string
  default     = "migration-target-1"
}

variable "description" {
  description = "Description of the migration target resource."
  type        = string
  default     = "Mapped GCP migration target"
}

variable "notes" {
  description = "Review and deployment notes."
  type        = string
  default     = "Requires human review before deployment."
}
