variable "region" {
  type        = string
  description = "GCP region for Cloud Run deployment"
  default     = "us-central1"
}

variable "service_name" {
  type        = string
  description = "Name of the Cloud Run service"
  default     = "my-cloud-run-service"
}

variable "container_image" {
  type        = string
  description = "Docker container image URL"
  default     = "gcr.io/my-project/my-image:latest"
}

variable "cpu" {
  type        = string
  description = "CPU limit for the container"
  default     = "1"
}

variable "memory" {
  type        = string
  description = "Memory limit for the container"
  default     = "512Mi"
}

variable "min_instances" {
  type        = number
  description = "Minimum number of instances to keep running"
  default     = 0
}

variable "max_instances" {
  type        = number
  description = "Maximum number of instances to scale up to"
  default     = 10
}

variable "ingress" {
  type        = string
  description = "Ingress traffic specification (INGRESS_TRAFFIC_ALL, INGRESS_TRAFFIC_INTERNAL_ONLY, INGRESS_TRAFFIC_INTERNAL_LOAD_BALANCER)"
  default     = "INGRESS_TRAFFIC_ALL"
}

variable "allow_unauthenticated" {
  type        = bool
  description = "Whether to allow unauthenticated invocations"
  default     = true
}

variable "env_vars" {
  type        = map(string)
  description = "Environment variables to pass to the container"
  default = {
    ENV  = "production"
    PORT = "8080"
  }
}
