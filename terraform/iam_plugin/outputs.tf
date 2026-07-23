output "iam_member_id" {
  description = "The ID of the created GCP project IAM member resource."
  value       = google_project_iam_member.main.id
}

output "role" {
  description = "The assigned IAM role."
  value       = google_project_iam_member.main.role
}

output "principal" {
  description = "The principal assigned to the IAM role."
  value       = google_project_iam_member.main.member
}
