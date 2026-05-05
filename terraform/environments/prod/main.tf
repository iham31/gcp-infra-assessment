provider "google" {
  project = var.project_id
  region  = "us-east1" # Example: Production might be in a different region
}

module "storage" {
  source     = "../../modules/storage"
  project_id = var.project_id
  region     = "us-east1"
  env        = "prod"
}

module "analytics" {
  source = "../../modules/analytics"
  region = "us-east1"
  env    = "prod"
}

module "iam" {
  source      = "../../modules/iam"
  project_id  = var.project_id
  env         = "prod"
  bucket_name = module.storage.bucket_name
  dataset_id  = module.analytics.dataset_id
  table_id    = module.analytics.table_id
}

module "compute" {
  source = "../../modules/compute"
  region = "us-east1"
  env    = "prod"
}
