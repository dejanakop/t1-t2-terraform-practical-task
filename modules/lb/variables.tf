variable "load_balancer_name" {
  description = "Load balancer name"
  type        = string
}

variable "region" {
  description = "Region"
  type        = string
}

variable "health_checks" {
  description = "Health checks"
  type        = list(string)
}

variable "backend_mig" {
  description = "Backend MIG"
  type        = string
}

variable "subnetwork" {
  description = "subnetwork"
  type        = string
}