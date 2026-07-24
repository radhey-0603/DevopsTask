variable "project_id" {
  description = "The GCP project ID where resources will be managed."
  type        = string
}

variable "region" {
  description = "The default GCP region for message persistence."
  type        = string
  default     = "us-central1"
}

variable "topic_name" {
  description = "The name of the Pub/Sub topic."
  type        = string
  default     = "migration-target-1"
}
