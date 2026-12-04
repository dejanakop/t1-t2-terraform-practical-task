variable "base_name" {
  description = "Base name used as a prefix for resource names"
  type        = string
}

variable "region" {
  description = "Region"
  type        = string
}

variable "subnets" {
  description = "Subnets"
  type = map(object({
    cidr = string
  }))
}

variable "source_ranges" {
  description = "Allow ingress traffic from these IP ranges"
  type        = list(string)
}