// Instance Template

variable "mig_subnetwork" {
  description = "Subnetwork in which MIG instances will be used"
  type        = string
}

variable "mig_machine_type" {
  description = "Machine type used for MIG instance template"
  type        = string
  default     = "e2-small"
}

variable "mig_source_image" {
  description = "Image used for MIG instance template"
  type        = string
}

variable "mig_instance_tags" {
  description = "Tags"
  type        = list(string)
}

// MIG

variable "mig_name" {
  description = "MIG name"
  type        = string
}

variable "mig_region" {
  description = "MIG region"
  type        = string
  default     = "europe-west1"
}

variable "mig_zones" {
  description = "List of zones across which MIG distributes VMs evenly"
  type        = list(string)
  default     = ["europe-west1-a", "europe-west1-b", "europe-west1-c"]
}

variable "mig_size" {
  description = "Number of instances in MIG"
  type        = number
  default     = 3
}