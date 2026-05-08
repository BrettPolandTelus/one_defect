variable "name" {
  type        = string
  description = "Globally unique bucket name."
}

variable "project_id" {
  type        = string
  description = "GCP project ID."
}

variable "location" {
  type        = string
  description = "Bucket location (e.g. US, NORTHAMERICA-NORTHEAST1)."
  default     = "NORTHAMERICA-NORTHEAST1"
}

variable "storage_class" {
  type        = string
  description = "Storage class: STANDARD, NEARLINE, COLDLINE, ARCHIVE."
  default     = "STANDARD"
}

variable "versioning_enabled" {
  type        = bool
  description = "Enable object versioning."
  default     = true
}

variable "force_destroy" {
  type        = bool
  description = "Allow bucket deletion even when non-empty."
  default     = false
}

variable "lifecycle_age_days" {
  type        = number
  description = "Days after which objects are deleted."
  default     = 365
}

variable "labels" {
  type        = map(string)
  description = "Labels to apply to the bucket."
  default     = {}
}
