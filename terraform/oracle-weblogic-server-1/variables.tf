variable "region" {
  type        = string
  description = "The GCP region to deploy the Cloud Run service in."
  default     = "us-central1"
}

variable "service_name" {
  type        = string
  description = "The name of the Cloud Run service."
  default     = "my-cloud-run-service"
}

variable "container_image" {
  type        = string
  description = "The container image to deploy."
  default     = "gcr.io/my-project/my-image:latest"
}

variable "cpu" {
  type        = string
  description = "CPU limit for the container."
  default     = "1"
}

variable "memory" {
  type        = string
  description = "Memory limit for the container."
  default     = "512Mi"
}

variable "min_instances" {
  type        = number
  description = "Minimum number of container instances."
  default     = 0
}

variable "max_instances" {
  type        = number
  description = "Maximum number of container instances."
  default     = 10
}

variable "allow_unauthenticated" {
  type        = bool
  description = "Whether to allow unauthenticated invocations."
  default     = true
}

variable "env_vars" {
  type        = map(string)
  description = "Environment variables for the container."
  default = {
    ENV  = "production"
    PORT = "8080"
  }
}
