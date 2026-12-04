variable "project_id" {
  description = "Default GCP Project ID"
  type        = string
  default     = "placeholder-name-until-I-create-a-project"
}

variable "region" {
  description = "Default Region"
  type        = string
  default     = "europe-central2"
}

variable "zones" {
  description = "Default Zones"
  type        = list(string)
  default     = ["europe-central2-a", "europe-central2-c", "europe-central2-c"]
}

variable "base_name" {
  description = "Base name that will be used as a prefix for resource names"
  type        = string
  default     = "dkop-terraform-practical-task"
}

variable "source_ranges" {
  description = "My source ranges"
  type        = list(string)
}

variable "health_check_ranges" {
  description = "GCP Health Check Ranges"
  type        = list(string)
  default     = ["130.211.0.0/22", "35.191.0.0/16"]
}