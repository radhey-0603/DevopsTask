terraform {
  required_version = ">= 1.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 5.0.0"
    }
  }
}

resource "google_compute_global_address" "default" {
  name = "${var.load_balancer_name}-ip"
}

resource "google_compute_health_check" "default" {
  name               = var.health_check_name
  check_interval_sec = 5
  timeout_sec        = 5

  http_health_check {
    port = 80
  }
}

resource "google_compute_backend_service" "default" {
  name                  = var.backend_service_name
  protocol              = "HTTP"
  port_name             = "http"
  load_balancing_scheme = var.scheme == "EXTERNAL" ? "EXTERNAL_MANAGED" : var.scheme
  timeout_sec           = 30
  health_checks         = [google_compute_health_check.default.id]
}

resource "google_compute_managed_ssl_certificate" "default" {
  name = "${var.load_balancer_name}-cert"

  managed {
    domains = [var.domain_name]
  }
}

resource "google_compute_url_map" "default" {
  name            = "${var.load_balancer_name}-url-map"
  default_service = google_compute_backend_service.default.id
}

resource "google_compute_target_https_proxy" "default" {
  name             = "${var.load_balancer_name}-target-proxy"
  url_map          = google_compute_url_map.default.id
  ssl_certificates = [google_compute_managed_ssl_certificate.default.id]
}

resource "google_compute_global_forwarding_rule" "default" {
  name                  = var.load_balancer_name
  target                = google_compute_target_https_proxy.default.id
  port_range            = "443"
  ip_protocol           = "TCP"
  load_balancing_scheme = var.scheme == "EXTERNAL" ? "EXTERNAL_MANAGED" : var.scheme
  ip_address            = google_compute_global_address.default.id
}
