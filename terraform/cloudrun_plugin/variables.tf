variable "region" {
  description = "The GCP region where the Cloud Run service will be deployed."
  type        = string
  default     = "us-central1"
}

variable "service_name" {
  description = "The name of the Cloud Run service."
  type        = string
  default     = "my-cloud-run-service"
}

variable "container_image" {
  description = "The container image to deploy to Cloud Run."
  type        = string
  default     = "gcr.io/my-project/my-image:latest"
}

variable "cpu" {
  description = "CPU limits for the Cloud Run container instance."
  type        = string
  default     = "1"
}

variable "memory" {
  description = "Memory limits for the Cloud Run container instance."
  type        = string
  default     = "512Mi"
}

variable "min_instances" {
  description = "Minimum number of instances to keep running."
  type        = number
  default     = 0
}

variable "max_instances" {
  description = "Maximum number of instances for auto-scaling."
  type        = number
  default     = 10
}

variable "ingress" {
  description = "Ingress settings for the service. Allowed values: INGRESS_TRAFFIC_ALL, INGRESS_TRAFFIC_INTERNAL_ONLY, INGRESS_TRAFFIC_INTERNAL_LOAD_BALANCER."
  type        = string
  default     = "INGRESS_TRAFFIC_ALL"
}

variable "allow_unauthenticated" {
  description = "Whether to allow unauthenticated invocations of the service."
  type        = bool
  default     = true
}

variable "env_vars" {
  description = "Environment variables to set in the container."
  type        = map(string)
  default = {
    ENV  = "production"
    PORT = "8080"
  }
}
