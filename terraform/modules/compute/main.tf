resource "google_cloud_run_service" "hello" {
  name     = "hello-world-${var.env}"
  location = var.region
  template {
    spec {
      containers { image = "gcr.io/cloudrun/hello" }
    }
  }
}
