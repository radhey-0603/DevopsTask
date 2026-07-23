variable "project_id" {
  description = "The GCP project ID where the monitoring service will be created."
  type        = string
  default     = null
}

variable "region" {
  description = "GCP region for resource reference."
  type        = string
  default     = "us-central1"
}

variable "resource_name" {
  description = "The name/identifier of the custom monitoring resource."
  type        = string
  default     = "custom-resource-1"
}

variable "description" {
  description = "Description of the custom monitoring resource."
  type        = string
  default     = "Custom GCP cloud resource"
}
