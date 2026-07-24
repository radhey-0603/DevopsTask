output "topic_id" {
  description = "The fully qualified ID of the created Pub/Sub topic."
  value       = google_pubsub_topic.main.id
}

output "topic_name" {
  description = "The name of the created Pub/Sub topic."
  value       = google_pubsub_topic.main.name
}
