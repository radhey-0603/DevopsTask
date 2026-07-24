variable "project_id" {
  description = "The GCP project ID"
  type        = string
}

variable "region" {
  description = "The GCP region for deployment"
  type        = string
  default     = "us-central1"
}

variable "resource_name" {
  description = "Base name for resources"
  type        = string
  default     = "migration-target-1"
}

variable "container_image" {
  description = "Container image for the Cloud Run Job"
  type        = string
  default     = "us-docker.pkg.dev/cloudrun/container/job:latest"
}

variable "schedule" {
  description = "Cron schedule for the Cloud Scheduler job"
  type        = string
  default     = "0 0 * * *"
}