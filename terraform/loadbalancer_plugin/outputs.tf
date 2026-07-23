output "external_ip_address" {
  description = "The external IPv4 address assigned to the load balancer"
  value       = google_compute_global_address.default.address
}

output "backend_service_id" {
  description = "The ID of the backend service"
  value       = google_compute_backend_service.default.id
}

output "url_map_id" {
  description = "The ID of the URL map"
  value       = google_compute_url_map.default.id
}

output "forwarding_rule_id" {
  description = "The ID of the global forwarding rule"
  value       = google_compute_global_forwarding_rule.default.id
}
