variable "project_id" {
  description = "The ID of the GCP project where the IAM binding will be applied."
  type        = string
  default     = "my-gcp-project-id"
}

variable "role" {
  description = "The IAM role to grant to the principal."
  type        = string
  default     = "roles/editor"
}

variable "principal" {
  description = "The principal to receive the IAM role assignment (e.g., serviceAccount:foo@bar.com)."
  type        = string
  default     = "serviceAccount:my-sa@my-project.iam.gserviceaccount.com"
}
