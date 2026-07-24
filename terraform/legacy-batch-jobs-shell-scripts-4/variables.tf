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
  description = "The resource name prefix for deployed components."
  type        = string
  default     = "migration-target-1"
}

variable "schedule" {
  description = "The cron schedule for executing the Cloud Run job."
  type        = string
  default     = "0 0 * * *"
}

variable "container_image" {
  description = "The container image to run in the Cloud Run job."
  type        = string
  default     = "us-docker.pkg.dev/cloudrun/container/hello:latest"
}