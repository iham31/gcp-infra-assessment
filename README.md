# GCP Infrastructure Migration Assessment

## Design Decisions
- **Modular Architecture**: Used for reusability across environments
- **Least Privilege**: Service account access is restricted to resource-level only
- **Bonus**: Directory-based environment separation (Dev/Prod) included.

## Deployment
1. Update `terraform/environments/dev/terraform.tfvars` with your Project ID.
2. Run `terraform init` and `terraform apply` in the environment folder.
