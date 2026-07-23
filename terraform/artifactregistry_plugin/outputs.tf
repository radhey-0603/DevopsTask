output "repository_id" {
  description = "An identifier for the resource with format projects/{{project}}/locations/{{location}}/repositories/{{repository_id}}"
  value       = google_artifact_registry_repository.repository.id
}

output "repository_name" {
  description = "The name of the repository."
  value       = google_artifact_registry_repository.repository.name
}
