module "network" {
  source    = "./modules/network"
  base_name = var.base_name
  region    = var.region
  subnets = {
    europe-central2-subnet = {
      cidr = "10.0.0.0/24"
    }
  }
  source_ranges = concat(var.source_ranges, var.health_check_ranges)
}

module "apache_golden_image" {
  source    = "./modules/apache-golden-image"
  base_name = var.base_name
  subnet    = module.network.subnet["europe-central2-subnet"].id
  zone      = "europe-central2-a"
  tags      = module.network.http_tags
}

module "mig" {
  source            = "./modules/mig"
  mig_name          = "${var.base_name}-web-mig"
  mig_subnetwork    = module.network.subnet["europe-central2-subnet"].id
  mig_instance_tags = module.network.http_tags
  mig_source_image  = module.apache_golden_image.apache_golden_image_id
  mig_region        = var.region
  mig_zones         = var.zones
}

module "lb" {
  source             = "./modules/lb"
  load_balancer_name = "${var.base_name}-web-lb"
  subnetwork         = module.network.subnet["europe-central2-subnet"].id
  health_checks      = [ module.mig.health_check ]
  backend_mig        = module.mig.mig
  region             = var.region
}