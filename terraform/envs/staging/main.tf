terraform {
  required_version = ">= 1.6"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }

  backend "gcs" {
    bucket = "telus-tf-state-staging"
    prefix = "gcp-iac-baseline/staging"
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

module "assets_bucket" {
  source = "../../modules/gcs"

  name               = "${var.project_id}-assets-staging"
  project_id         = var.project_id
  location           = var.region
  versioning_enabled = true
  force_destroy      = false
  lifecycle_age_days = 180

  labels = {
    env     = "staging"
    managed = "terraform"
  }
}
