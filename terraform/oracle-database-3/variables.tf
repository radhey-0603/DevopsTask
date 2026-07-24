variable "instance_name" {
  type        = string
  description = "The name of the Cloud SQL instance"
  default     = "my-cloudsql-instance"
}

variable "database_version" {
  type        = string
  description = "The database engine version"
  default     = "POSTGRES_15"
}

variable "region" {
  type        = string
  description = "The region where the instance will be hosted"
  default     = "us-central1"
}

variable "tier" {
  type        = string
  description = "The machine type to use for the Cloud SQL instance"
  default     = "db-custom-2-7680"
}

variable "storage_size_gb" {
  type        = number
  description = "The size of data disk, in GB"
  default     = 20
}

variable "database_name" {
  type        = string
  description = "The name of the default database to create"
  default     = "db1"
}

variable "high_availability" {
  type        = bool
  description = "Whether to enable high availability (REGIONAL vs ZONAL)"
  default     = false
}

variable "backups_enabled" {
  type        = bool
  description = "Whether automated backups are enabled"
  default     = true
}

variable "deletion_protection" {
  type        = bool
  description = "Whether to enable deletion protection on the instance"
  default     = true
}
