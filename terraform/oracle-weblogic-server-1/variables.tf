variable "service_name" {
  description = "The name of the Cloud Run service"
  type        = string
  default     = "my-cloud-run-service"
}

variable "region" {
  description = "The GCP region to deploy resources in"
  type        = string
  default     = "us-central1"
}

variable "container_image" {
  description = "The container image to deploy"
  type        = string
  default     = "gcr.io/my-project/my-image:latest"
}

variable "cpu" {
  description = "CPU limit for the container"
  type        = string
  default     = "1"
}

variable "memory" {
  description = "Memory limit for the container"
  type        = string
  default     = "512Mi"
}

variable "min_instances" {
  description = "Minimum number of serving instances"
  type        = number
  default     = 0
}

variable "max_instances" {
  description = "Maximum number of serving instances"
  type        = number
  default     = 10
}

variable "ingress" {
  description = "Ingress settings for the service (e.g. all, internal-only)"
  type        = string
  default     = "all"
}

variable "allow_unauthenticated" {
  description = "Whether to allow unauthenticated invocation"
  type        = bool
  default     = true
}

variable "env_vars" {
  description = "Environment variables for the container"
  type        = map(string)
  default = {
    ENV  = "production"
    PORT = "8080"
  }
}
