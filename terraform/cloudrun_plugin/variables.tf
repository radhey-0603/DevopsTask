variable "project_id" {
  description = "The GCP project ID to deploy resources into."
  type        = string
  default     = null
}

variable "region" {
  description = "The GCP region for the Cloud Run service."
  type        = string
  default     = "us-central1"
}

variable "service_name" {
  description = "The name of the Cloud Run service."
  type        = string
  default     = "my-cloud-run-service"
}

variable "container_image" {
  description = "The container image to deploy."
  type        = string
  default     = "gcr.io/my-project/my-image:latest"
}

variable "cpu" {
  description = "The CPU limit for the container."
  type        = string
  default     = "1"
}

variable "memory" {
  description = "The memory limit for the container."
  type        = string
  default     = "512Mi"
}

variable "min_instances" {
  description = "The minimum number of instances."
  type        = number
  default     = 0
}

variable "max_instances" {
  description = "The maximum number of instances."
  type        = number
  default     = 10
}

variable "allow_unauthenticated" {
  description = "Whether to allow unauthenticated invocations."
  type        = bool
  default     = true
}

variable "env_vars" {
  description = "Environment variables for the container."
  type        = map(string)
  default     = {
    ENV  = "production"
    PORT = "8080"
  }
}
