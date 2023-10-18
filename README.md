# Terraform Google Workload Identity Federation

This Terraform module creates a Google Cloud Platform (GCP) Workload Identity Federation setup. It includes the creation of a Service Account, a Workload Identity Pool, a Workload Identity Pool Provider, and the assignment of specified IAM roles.

## Features

- Creates a Google Service Account with a configurable set of roles.
- Creates a Workload Identity Pool.
- Sets up a Workload Identity Pool Provider with OIDC configurations.
- Allows the Workload Identity Pool to impersonate the Service Account.
  
## Requirements

- Terraform `~> 1.2`
- Google Provider `~> 4.0`
- Google Beta Provider `~> 4.0`

## Usage

```hcl
module "azure_example" {
  source     = "./path/to/module"
  
  project_id                    = "your_project_id"
  prefix                        = "your_prefix"
  workload_identity_pool_name   = "your_wif_pool_name"
  # this is the application id of the service principal looking to authenticate to GCP
  subject_id                    = "your_subject_id"
  wif_sa_roles                  = ["roles/viewer", "roles/editor"]
  
  attribute_mapping = {
    "google.subject" = "assertion.appid"
  }

  oidc_config = {
    issuer_uri        = "https://sts.windows.net/your_tenant_id"
    allowed_audiences = ["https://management.core.windows.net/"]
  }
}
```
## To Do
- update to include dynamic assignment of pool provider details based on select providers
- create logic to determine when to use principal:// vs. principalSet://