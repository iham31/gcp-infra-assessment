resource "google_bigquery_dataset" "events_raw" {
  dataset_id = "events_raw_${var.env}"
  location   = var.region
}

resource "google_bigquery_table" "user_events" {
  dataset_id = google_bigquery_dataset.events_raw.dataset_id
  table_id   = "user_events"
  schema = jsonencode([
    {name: "user_id",     type: "STRING",    mode: "REQUIRED"},
    {name: "event_type",  type: "STRING",    mode: "REQUIRED"},
    {name: "event_ts",    type: "TIMESTAMP", mode: "REQUIRED"},
    {name: "properties",  type: "JSON",      mode: "NULLABLE"},
    {name: "ingested_at", type: "TIMESTAMP", mode: "REQUIRED"}
  ])
}
output "dataset_id" { value = google_bigquery_dataset.events_raw.dataset_id }
output "table_id"   { value = google_bigquery_table.user_events.table_id }
