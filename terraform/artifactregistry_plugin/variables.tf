variable "project_id" {
  description = "The GCP project ID to deploy the Artifact Registry in."
  type        = string
  default     = null
}

variable "region" {
  description = "The GCP region for the repository."
  type        = string
  default     = "us-central1"
}

variable "repository_id" {
  description = "The name/ID of the Artifact Registry repository."
  type        = string
  default     = "my-docker-repo"
}

variable "format" {
  description = "The format of packages that are stored in the repository."
  type        = string
  default     = "DOCKER"
}

variable "immutable_tags" {
  description = "Configures the repository to allow or disallow tag overwrites."
  type        = bool
  default     = true
}
