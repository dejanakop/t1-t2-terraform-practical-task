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