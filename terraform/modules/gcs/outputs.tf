output "bucket_name" {
  value       = google_storage_bucket.this.name
  description = "Name of the created bucket."
}

output "bucket_url" {
  value       = google_storage_bucket.this.url
  description = "gs:// URL of the bucket."
}

output "self_link" {
  value       = google_storage_bucket.this.self_link
  description = "Self-link URI of the bucket resource."
}
