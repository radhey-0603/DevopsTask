variable "project_id" {
  description = "The GCP project ID where the resources will be created."
  type        = string
  default     = null
}

variable "region" {
  description = "The GCP region for Pub/Sub message storage policy."
  type        = string
  default     = "us-central1"
}

variable "topic_name" {
  description = "The name of the Pub/Sub topic."
  type        = string
  default     = "migration-target-1"
}