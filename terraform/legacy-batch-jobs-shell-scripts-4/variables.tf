variable "project_id" {
  description = "The GCP project ID where resources will be deployed."
  type        = string
}

variable "region" {
  description = "The GCP region for deployment."
  type        = string
  default     = "us-central1"
}

variable "resource_name" {
  description = "Base name for resources."
  type        = string
  default     = "migration-target-1"
}

variable "description" {
  description = "Description of the Cloud Scheduler job."
  type        = string
  default     = "Mapped GCP migration target"
}
