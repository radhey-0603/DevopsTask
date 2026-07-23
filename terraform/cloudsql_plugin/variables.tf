variable "project_id" {
  description = "The GCP project ID to deploy resources into."
  type        = string
}

variable "region" {
  description = "The GCP region for the AlloyDB cluster."
  type        = string
  default     = "us-central1"
}

variable "cluster_id" {
  description = "The ID of the AlloyDB cluster."
  type        = string
  default     = "alloydb-cluster"
}

variable "instance_id" {
  description = "The ID of the primary AlloyDB instance."
  type        = string
  default     = "my-cloudsql-instance"
}

variable "cpu_count" {
  description = "The number of vCPUs for the primary instance machine config."
  type        = number
  default     = 2
}

variable "deletion_protection" {
  description = "Whether deletion protection is enabled for the cluster."
  type        = bool
  default     = true
}
