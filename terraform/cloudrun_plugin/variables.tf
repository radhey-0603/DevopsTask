variable "region" {
  description = "The GCP region to deploy the Cloud Run service in."
  type        = string
  default     = "us-central1"
}

variable "service_name" {
  description = "Name of the Cloud Run service."
  type        = string
  default     = "my-cloud-run-service"
}

variable "container_image" {
  description = "Container image to deploy to Cloud Run."
  type        = string
  default     = "gcr.io/my-project/my-image:latest"
}

variable "cpu" {
  description = "CPU limit for the container."
  type        = string
  default     = "1"
}

variable "memory" {
  description = "Memory limit for the container."
  type        = string
  default     = "512Mi"
}

variable "min_instances" {
  description = "Minimum number of container instances."
  type        = number
  default     = 0
}

variable "max_instances" {
  description = "Maximum number of container instances."
  type        = number
  default     = 10
}

variable "allow_unauthenticated" {
  description = "Whether to allow unauthenticated invocations of the service."
  type        = bool
  default     = true
}

variable "env_vars" {
  description = "Map of environment variables to assign to the container."
  type        = map(string)
  default = {
    ENV  = "production"
    PORT = "8080"
  }
}
