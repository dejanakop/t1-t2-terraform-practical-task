resource "google_compute_network" "vpc" {
  name                    = "${var.base_name}-vpc"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "subnet" {
  for_each                 = var.subnets
  name                     = "${var.base_name}-${each.key}"
  region                   = var.region
  network                  = google_compute_network.vpc.id
  ip_cidr_range            = each.value.cidr
  private_ip_google_access = true
}

resource "google_compute_firewall" "allow_http" {
  name          = "${var.base_name}-allow-http"
  network       = google_compute_network.vpc.id
  direction     = "INGRESS"
  priority      = 1000
  source_ranges = var.source_ranges
  target_tags   = ["allow-http"]

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }
}