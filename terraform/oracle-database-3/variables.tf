variable "project_id" {
  description = "The GCP project ID"
  type        = string
  default     = null
}

variable "region" {
  description = "The GCP region for the Cloud SQL instance"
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
  description = "The machine type / tier for the database instance"
  type        = string
  default     = "db-custom-2-7680"
}

variable "storage_size_gb" {
  description = "The size of data disk, in GB"
  type        = number
  default     = 20
}

variable "database_name" {
  description = "The name of the database to be created"
  type        = string
  default     = "db1"
}

variable "high_availability" {
  description = "Whether the instance is high availability (REGIONAL) or not (ZONAL)"
  type        = bool
  default     = false
}

variable "backups_enabled" {
  description = "Whether automated backups are enabled"
  type        = bool
  default     = true
}

variable "deletion_protection" {
  description = "Whether deletion protection is enabled"
  type        = bool
  default     = true
}
