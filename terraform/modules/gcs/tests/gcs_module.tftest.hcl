variables {
  name               = "test-bucket-baseline-01"
  project_id         = "telus-platform-dev"
  location           = "NORTHAMERICA-NORTHEAST1"
  versioning_enabled = true
  force_destroy      = true
  lifecycle_age_days = 90
  labels = {
    env     = "test"
    managed = "terraform"
  }
}

run "bucket_has_uniform_access" {
  command = plan

  assert {
    condition     = google_storage_bucket.this.uniform_bucket_level_access == true
    error_message = "Bucket must enable uniform bucket-level access."
  }
}

run "bucket_versioning_enabled" {
  command = plan

  assert {
    condition     = google_storage_bucket.this.versioning[0].enabled == true
    error_message = "Bucket versioning must be enabled when var.versioning_enabled is true."
  }
}

run "bucket_lifecycle_rule_set" {
  command = plan

  assert {
    condition     = google_storage_bucket.this.lifecycle_rule[0].condition[0].age == 90
    error_message = "Lifecycle delete rule must match var.lifecycle_age_days."
  }
}

run "bucket_labels_applied" {
  command = plan

  assert {
    condition     = google_storage_bucket.this.labels["env"] == "test"
    error_message = "Labels must be applied to the bucket."
  }
}
