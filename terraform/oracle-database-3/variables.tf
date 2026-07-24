variable "project_id" {
  description = "The GCP project ID"
  type        = string
  default     = null
}

variable "region" {
  description = "The GCP region to deploy resources into"
  type        = string
  default     = "us-central1"
}

variable "instance_name" {
  description = "The name of the Cloud SQL instance"
  type        = string
  default     = "my-cloudsql-instance"
}

variable "database_version" {
  description = "The database engine version"
  type        = string
  default     = "POSTGRES_15"
}

variable "tier" {
  description = "The machine type for the Cloud SQL instance"
  type        = string
  default     = "db-custom-2-7680"
}

variable "storage_size_gb" {
  description = "The size of data disk in GB"
  type        = number
  default     = 20
}

variable "database_name" {
  description = "The name of the default database"
  type        = string
  default     = "db1"
}

variable "high_availability" {
  description = "Enable High Availability (REGIONAL)"
  type        = bool
  default     = false
}

variable "backups_enabled" {
  description = "Enable automated backups"
  type        = bool
  default     = true
}

variable "deletion_protection" {
  description = "Whether to enable deletion protection on the instance"
  type        = bool
  default     = true
}
