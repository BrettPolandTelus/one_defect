variable "project_id" {
  type        = string
  description = "GCP project ID for the staging environment."
}

variable "region" {
  type        = string
  description = "Default GCP region."
  default     = "northamerica-northeast1"
}
