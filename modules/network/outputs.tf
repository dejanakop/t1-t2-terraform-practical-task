output "vpc_id" {
  value = google_compute_network.vpc.id
}

output "subnet" {
  value = { for k, s in googoogle_compute_subnetwork.subnet : k => s.id }
}

output "http_tags" {
  value = google_compute_firewall.allow_http.target_tags
}