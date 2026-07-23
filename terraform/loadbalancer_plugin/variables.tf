variable "project_id" {
  description = "The GCP project ID"
  type        = string
  default     = null
}

variable "load_balancer_name" {
  description = "Name of the Load Balancer forwarding rule"
  type        = string
  default     = "my-cloud-load-balancer"
}

variable "scheme" {
  description = "Load balancing scheme"
  type        = string
  default     = "EXTERNAL"
}

variable "protocol" {
  description = "Load balancer protocol"
  type        = string
  default     = "HTTPS"
}

variable "backend_service_name" {
  description = "Name of the backend service"
  type        = string
  default     = "my-backend-service"
}

variable "health_check_name" {
  description = "Name of the health check"
  type        = string
  default     = "my-http-health-check"
}

variable "domain_name" {
  description = "Domain name for the managed SSL certificate"
  type        = string
  default     = "example.com"
}
