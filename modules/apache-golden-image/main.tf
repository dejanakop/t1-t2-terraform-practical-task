resource "terraform_data" "startup_script_hash" {
  input = filesha256("${path.module}/install_apache.sh")
}

locals {
  suffix = substr(terraform_data.startup_script_hash.input, 0, 6)
}

resource "google_compute_disk" "temp_disk" {
  name  = "${var.base_name}-temp-disk-${local.suffix}"
  zone  = var.zone
  image = "debian-cloud/debian-11"
  type  = "pd-balanced"
  size  = 10
}

resource "google_compute_instance" "temp_instance" {

  name         = "temp-instance-${local.suffix}"
  machine_type = "e2.small"
  zone         = var.zone

  tags = var.tags

  network_interface {
    subnetwork = var.subnet
  }

  boot_disk {
    source      = google_compute_disk.temp_disk.id
    auto_delete = false
  }

  metadata_startup_script = file("${path.module}/install_apache.sh")

  lifecycle {
    replace_triggered_by = [
      terraform_data.startup_script_hash
    ]
  }

}

resource "google_compute_image" "default" {
  name        = "${var.base_name}-apache-image-${local.suffix}"
  family      = "${var.base_name}-apache-image-family"
  source_disk = google_compute_disk.temp_disk.id

  lifecycle {
    create_before_destroy = true
  }
}