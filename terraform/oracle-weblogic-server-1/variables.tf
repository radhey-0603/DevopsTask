variable "region" {
  description = "The GCP region to deploy resources into."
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
  description = "CPU limit for the container (e.g., '1', '2')."
  type        = string
  default     = "1"
}

variable "memory" {
  description = "Memory limit for the container (e.g., '512Mi', '2Gi')."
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
  description = "Environment variables to inject into the container."
  type        = map(string)
  default     = {
    ENV  = "production"
    PORT = "8080"
  }
}
