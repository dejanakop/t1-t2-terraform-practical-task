resource "terraform_data" "startup_script_hash" {
  input = filesha256("${path.module}/install_apache.sh")
}

resource "google_compute_instance" "temp_instance" {
  
  name         = "temp-instance"
  machine_type = "e2.small"
  zone         = var.zone

  tags = var.tags

  network_interface {
    subnetwork = var.subnet
  }

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  metadata_startup_script = file("${path.module}/install_apache.sh")

  lifecycle {
    replace_triggered_by = [
      terraform_data.startup_script_hash
    ]
  }

}

resource "google_compute_image" "default" {
  name        = "${var.base_name}-apache-image"
  family      = "${var.base_name}-apache-image-family"
  source_disk = google_compute_instance.temp_instance.source_disk[0].source_disk
}