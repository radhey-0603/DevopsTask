variable "project_id" {
  description = "The GCP project ID where the logging resource will be created."
  type        = string
}

variable "region" {
  description = "The GCP region/location for the Cloud Logging bucket."
  type        = string
  default     = "us-central1"
}

variable "resource_name" {
  description = "The name/ID of the Cloud Logging bucket resource."
  type        = string
  default     = "custom-resource-1"
}

variable "description" {
  description = "Description of the Cloud Logging resource."
  type        = string
  default     = "Custom GCP cloud resource"
}
