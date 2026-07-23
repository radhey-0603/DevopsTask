output "secret_id" {
  description = "The fully qualified ID of the created secret."
  value       = google_secret_manager_secret.secret.id
}

output "secret_name" {
  description = "The resource name of the secret in the format projects/*/secrets/*."
  value       = google_secret_manager_secret.secret.name
}
