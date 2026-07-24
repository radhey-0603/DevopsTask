variable "project_id" {
  description = "The GCP Project ID where resources will be deployed."
  type        = string
}

variable "region" {
  description = "The GCP region for the Cloud Run job and Cloud Scheduler."
  type        = string
  default     = "us-central1"
}

variable "resource_name" {
  description = "Base resource name applied to deployed services."
  type        = string
  default     = "migration-target-1"
}

variable "container_image" {
  description = "Container image URI to execute in the Cloud Run job."
  type        = string
  default     = "us-docker.pkg.dev/cloudrun/container/hello"
}

variable "schedule_cron" {
  description = "Cron expression schedule for triggering the job."
  type        = string
  default     = "0 0 * * *"
}

variable "time_zone" {
  description = "Time zone used for evaluating the schedule."
  type        = string
  default     = "UTC"
}
