output "cluster_id" {
  description = "The ID of the created AlloyDB cluster."
  value       = google_alloydb_cluster.default.cluster_id
}

output "cluster_name" {
  description = "The full resource name of the created AlloyDB cluster."
  value       = google_alloydb_cluster.default.name
}

output "instance_id" {
  description = "The ID of the primary AlloyDB instance."
  value       = google_alloydb_instance.primary.instance_id
}

output "instance_ip" {
  description = "The IP address of the primary AlloyDB instance."
  value       = google_alloydb_instance.primary.ip_address
}
