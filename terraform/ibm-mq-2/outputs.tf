output "pubsub_topic_id" {
  description = "The ID of the created Pub/Sub topic."
  value       = google_pubsub_topic.main.id
}

output "pubsub_topic_name" {
  description = "The name of the created Pub/Sub topic."
  value       = google_pubsub_topic.main.name
}