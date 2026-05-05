provider "google" {
  project = var.project_id
  region  = var.region
}

module "storage" {
  source     = "../../modules/storage"
  project_id = var.project_id
  region     = var.region
  env        = "dev"
}

module "analytics" {
  source = "../../modules/analytics"
  region = var.region
  env    = "dev"
}

module "iam" {
  source      = "../../modules/iam"
  project_id  = var.project_id
  env         = "dev"
  bucket_name = module.storage.bucket_name
  dataset_id  = module.analytics.dataset_id
  table_id    = module.analytics.table_id
}

module "compute" {
  source = "../../modules/compute"
  region = var.region
  env    = "dev"
}
