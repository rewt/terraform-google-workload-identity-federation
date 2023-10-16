terraform {    
  required_version = "~> 1.2"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 4.0"
    }
    google-beta = {
      source  = "hashicorp/google-beta"
      version = "~> 4.0"
    }
  }
}

variable "project_id" {
  description = "The ID of the GCP project"
  type        = string
  default     = "kgibson-sandbox"
}


provider "google" {
  project = var.project_id
}

provider "google-beta" {
  project = var.project_id
}

module "azure-wif-test" {
  source = "../.."

  project_id                   = "kgibson-sandbox"
  prefix                       = "test"
  workload_identity_pool_name  = "azure"
  # this is the application id of the service principal looking to authenticate to GCP
  subject_id                   = "659ec85c-4412-4915-aa1c-57183eabd942"

  attribute_mapping = {
    "google.subject" = "assertion.appid"
  }

  oidc_config = {
    # the azure tenant id is used here
    issuer_uri        = "https://sts.windows.net/2f70ee91-3fde-43d4-aad6-b4513a1034f3"
    allowed_audiences = ["https://management.core.windows.net/"]
  }
}

output "test_service_account_id" {
  description = "The ID of the created Google Service Account from the test module."
  value       = module.azure-wif-test.service_account_id
}

output "test_workload_identity_pool_id" {
  description = "The ID of the created Workload Identity Pool from the test module."
  value       = module.azure-wif-test.workload_identity_pool_id
}

output "test_workload_identity_pool_provider_id" {
  description = "The ID of the created Workload Identity Pool Provider from the test module."
  value       = module.azure-wif-test.workload_identity_pool_provider_id
}

output "test_workload_identity_pool_provider_name" {
  description = "The name of the created Workload Identity Pool Provider from the test module."
  value       = module.azure-wif-test.workload_identity_pool_provider_name
}

output "test_workload_identity_pool_sa" {
  description = "The GCP project Service Account email address from the test module."
  value       = module.azure-wif-test.workload_identity_pool_sa
}

output "test_service_account_iam_member" {
  description = "The member attribute of the service account IAM member resource from the test module."
  value       = module.azure-wif-test.service_account_iam_member
}

output "test_project_number" {
  description = "The project number from the test module."
  value       = module.azure-wif-test.project_number
}
