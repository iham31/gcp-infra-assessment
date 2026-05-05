resource "google_service_account" "pipeline_sa" {
  account_id   = "data-pipeline-sa-${var.env}"
  display_name = "Data Pipeline SA"
}

resource "google_storage_bucket_iam_member" "bucket_access" {
  bucket = var.bucket_name
  role   = "roles/storage.objectAdmin"
  member = "serviceAccount:${google_service_account.pipeline_sa.email}"
}

resource "google_bigquery_table_iam_member" "table_access" {
  project    = var.project_id
  dataset_id = var.dataset_id
  table_id   = var.table_id
  role       = "roles/bigquery.dataEditor"
  member     = "serviceAccount:${google_service_account.pipeline_sa.email}"
}
