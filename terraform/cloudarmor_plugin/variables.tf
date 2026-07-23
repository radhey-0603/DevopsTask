variable "project_id" {
  description = "The GCP project ID to deploy the Cloud Armor policy into."
  type        = string
  default     = null
}

variable "region" {
  description = "The GCP region for regional resources."
  type        = string
  default     = "us-central1"
}

variable "policy_name" {
  description = "The name of the Cloud Armor security policy."
  type        = string
  default     = "custom-resource-1"
}

variable "description" {
  description = "The description of the Cloud Armor security policy."
  type        = string
  default     = "Custom GCP cloud resource"
}
