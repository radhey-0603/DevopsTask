variable "project_id" {
  description = "The GCP project ID in which to deploy resources."
  type        = string
}

variable "region" {
  description = "The GCP region for message storage persistence policy."
  type        = string
  default     = "us-central1"
}

variable "topic_name" {
  description = "The name of the Pub/Sub topic."
  type        = string
  default     = "migration-target-1"
}
