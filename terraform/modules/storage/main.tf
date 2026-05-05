resource "google_storage_bucket" "raw_landing" {
  name          = "${var.project_id}-raw-landing-${var.env}"
  location      = var.region
  force_destroy = true 

  versioning { enabled = true }

  lifecycle_rule {
    condition { age = 30 }
    action    { type = "Delete" }
  }
}
output "bucket_name" { value = google_storage_bucket.raw_landing.name }
