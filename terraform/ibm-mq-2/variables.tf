variable "project_id" {
  description = "The GCP project ID where the Pub/Sub topic will be created."
  type        = string
}

variable "region" {
  description = "The region for the Pub/Sub topic message storage policy."
  type        = string
  default     = "us-central1"
}

variable "topic_name" {
  description = "The name of the Pub/Sub topic."
  type        = string
  default     = "migration-target-1"
}