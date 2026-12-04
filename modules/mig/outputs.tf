output "health_check" {
  value = google_compute_http_health_check.default.id
}

output "mig" {
  value = google_compute_region_instance_group_manager.default.id
}