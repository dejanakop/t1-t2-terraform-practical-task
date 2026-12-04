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
  subnet    = module.network.subnet
  zone      = "europe-central2-a"
  tags      = module.network.http_tags
}