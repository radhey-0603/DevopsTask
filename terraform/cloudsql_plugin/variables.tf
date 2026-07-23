variable "region" {
  description = "The GCP region to deploy the Cloud SQL instance in."
  type        = string
  default     = "us-central1"
}

variable "instance_name" {
  description = "The name of the Cloud SQL instance."
  type        = string
  default     = "my-cloudsql-instance"
}

variable "database_version" {
  description = "The database engine version."
  type        = string
  default     = "POSTGRES_15"
}

variable "tier" {
  description = "The machine type for the Cloud SQL instance."
  type        = string
  default     = "db-custom-2-7680"
}

variable "storage_size_gb" {
  description = "The size of data disk, in GB."
  type        = number
  default     = 20
}

variable "database_name" {
  description = "The name of the default database to create."
  type        = string
  default     = "db1"
}

variable "high_availability" {
  description = "Whether to enable High Availability (REGIONAL) or ZONAL deployment."
  type        = bool
  default     = false
}

variable "backups_enabled" {
  description = "Whether automated backups are enabled."
  type        = bool
  default     = true
}

variable "deletion_protection" {
  description = "Whether deletion protection is enabled for the instance."
  type        = bool
  default     = true
}
