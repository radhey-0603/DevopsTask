variable "project_id" {
  description = "The GCP project ID to deploy resources into."
  type        = string
  default     = null
}

variable "region" {
  description = "The GCP region for the Cloud SQL instance."
  type        = string
  default     = "us-central1"
}

variable "instance_name" {
  description = "The name of the Cloud SQL instance."
  type        = string
  default     = "my-cloudsql-instance"
}

variable "database_version" {
  description = "The database version to use."
  type        = string
  default     = "POSTGRES_15"
}

variable "tier" {
  description = "The machine type / tier for the Cloud SQL instance."
  type        = string
  default     = "db-custom-2-7680"
}

variable "storage_size_gb" {
  description = "Size of the database disk in GB."
  type        = number
  default     = 20
}

variable "database_name" {
  description = "The name of the default database to create."
  type        = string
  default     = "db1"
}

variable "high_availability" {
  description = "Enable High Availability (regional instance)."
  type        = bool
  default     = false
}

variable "backups_enabled" {
  description = "Enable automated backups."
  type        = bool
  default     = true
}

variable "deletion_protection" {
  description = "Whether deletion protection is enabled for the Cloud SQL instance."
  type        = bool
  default     = true
}
