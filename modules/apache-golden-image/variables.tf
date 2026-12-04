variable "subnet" {
  description = "Subnet"
  type        = string
}

variable "zone" {
  description = "Zone"
  type        = string
}

variable "tags" {
  description = "Tags"
  type        = list(string)
}

variable "base_name" {
  description = "Base name to use as a prefix for resource names"
  type        = string
}