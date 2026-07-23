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
  description = "The machine tier/type for the Cloud SQL instance"
  type        = string
  default     = "db-custom-2-7680"
}

variable "disk_size" {
  description = "The size of data disk, in GB"
  type        = number
  default     = 20
}

variable "database_name" {
  description = "The name of the database to create"
  type        = string
  default     = "db1"
}

variable "high_availability" {
  description = "Set to true to enable High Availability (REGIONAL), false for Single Zone (ZONAL)"
  type        = bool
  default     = false
}

variable "backups_enabled" {
  description = "Set to true to enable automated backups"
  type        = bool
  default     = true
}

variable "deletion_protection" {
  description = "Whether to enforce deletion protection on the instance"
  type        = bool
  default     = true
}
