# GCP Infrastructure Migration Assessment

## Design Decisions
- **Modular Architecture**: Used for reusability across environments[cite: 1, 4].
- **Least Privilege**: Service account access is restricted to resource-level only[cite: 1, 8].
- **Bonus**: Directory-based environment separation (Dev/Prod) included[cite: 1].

## Deployment
1. Update `terraform/environments/dev/terraform.tfvars` with your Project ID.
2. Run `terraform init` and `terraform apply` in the environment folder[cite: 1].
