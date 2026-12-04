resource "google_compute_region_instance_template" "default" {

  name_prefix = "${var.mig_name}-instance-template-"
  region      = var.mig_region
  network_interface {
    subnetwork = var.mig_subnetwork
  }

  machine_type = var.mig_machine_type

  disk {
    source_image = var.mig_source_image
  }

  lifecycle {
    create_before_destroy = true
  }

  tags = var.mig_instance_tags

}

// Health Checks
resource "google_compute_http_health_check" "default" {
  name                = "${var.mig_name}-health-check"
  timeout_sec         = 10
  check_interval_sec  = 30
  healthy_threshold   = 1
  unhealthy_threshold = 3
  port                = 80
}

// Instance Group Manager
resource "google_compute_region_instance_group_manager" "default" {

  name                      = var.mig_name
  region                    = var.mig_region
  distribution_policy_zones = var.mig_zones

  target_size        = var.mig_size
  base_instance_name = "${var.mig_name}-instance-"

  version {
    instance_template = google_compute_region_instance_template.default.id
  }

  auto_healing_policies {
    health_check      = google_compute_http_health_check.default.id
    initial_delay_sec = 30
  }

}