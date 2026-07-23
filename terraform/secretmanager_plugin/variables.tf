variable "project_id" {
  description = "The GCP project ID to deploy the secret in."
  type        = string
  default     = null
}

variable "secret_id" {
  description = "The ID of the secret to create."
  type        = string
  default     = "my-api-secret-key"
}

variable "labels" {
  description = "A map of labels to apply to the secret."
  type        = map(string)
  default     = {
    env  = "production"
    team = "backend"
  }
}
