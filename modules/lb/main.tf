resource "google_compute_address" "default" {
  name         = "${var.load_balancer_name}-address"
  address_type = "EXTERNAL"
  network_tier = "STANDARD"
  region       = var.region
}

resource "google_compute_region_backend_service" "default" {

  name                  = "${var.load_balancer_name}-backend-service"
  region                = var.region
  load_balancing_scheme = "EXTERNAL_MANAGED"

  health_checks = var.health_checks
  protocol      = "HTTP"

  backend {
    group           = var.backend_mig
    balancing_mode  = "UTILIZATION"
    capacity_scaler = 1.0
  }
}

resource "google_compute_region_url_map" "default" {
  name            = "${var.load_balancer_name}-url-map"
  region          = var.region
  default_service = google_compute_region_backend_service.default.id
}

resource "google_compute_region_target_http_proxy" "default" {
  name    = "${var.load_balancer_name}-http-proxy"
  region  = var.region
  url_map = google_compute_region_url_map.default.id
}

resource "google_compute_forwarding_rule" "default" {
  name                  = "${var.load_balancer_name}-forwarding-rule"
  region                = var.region
  ip_protocol           = "TCP"
  load_balancing_scheme = "EXTERNAL_MANAGED"
  port_range            = "80"
  target                = google_compute_region_target_http_proxy.default.id
  subnetwork            = var.subnetwork
  ip_address            = google_compute_address.default.id
  network_tier          = "STANDARD"
}