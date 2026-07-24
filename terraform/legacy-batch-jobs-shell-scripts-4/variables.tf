variable "project_id" {
  description = "The GCP project ID to deploy resources into."
  type        = string
}

variable "region" {
  description = "The GCP region for resources."
  type        = string
  default     = "us-central1"
}

variable "resource_name" {
  description = "The name of the Cloud Run Job and base name for resources."
  type        = string
  default     = "migration-target-1"
}