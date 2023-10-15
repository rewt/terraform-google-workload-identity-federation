# tag workload id resoruces with random suffix since google caches names for 30 days
resource "random_integer" "pool-suffix" {
  min = 1000
  max = 9999
}

# project number is required for properly refernecing the workload identity pool provider name
data "google_project" "project" {
  project_id = var.project_id
}

# create a Service Account
resource "google_service_account" "wif" {
  account_id   = "${var.prefix}-wif-${random_integer.pool-suffix.result}"
  display_name = "wif sa managed by terraform"
  project      = var.project_id
}

# grant specified access to gcp project
resource "google_project_iam_member" "project" {
  for_each = toset(var.wif_sa_roles)
  project  = var.project_id
  role     = each.value
  member   = "serviceAccount:${google_service_account.wif.email}"
}

# create a Workload Identity Pool
resource "google_iam_workload_identity_pool" "module" {
  workload_identity_pool_id  = "${var.prefix}-${var.workload_identity_pool_name}-${random_integer.pool-suffix.result}"
  display_name               = var.workload_identity_pool_name
  description                = "Managed by Terraform"
}

# allow the workload identity pool subject to impersonate the service account
resource "google_service_account_iam_member" "module" {
  service_account_id = google_service_account.wif.id
  role               = "roles/iam.workloadIdentityUser"

  member = "principal://iam.googleapis.com/projects/${data.google_project.project.number}/locations/global/workloadIdentityPools/${google_iam_workload_identity_pool.module.workload_identity_pool_id}/subject/${var.subject_id}"
}

resource "google_iam_workload_identity_pool_provider" "module" {
  workload_identity_pool_id          = google_iam_workload_identity_pool.module.workload_identity_pool_id
  workload_identity_pool_provider_id = "${var.prefix}-${google_iam_workload_identity_pool.module.display_name}-provider-${random_integer.pool-suffix.result}"
  attribute_mapping                  = var.attribute_mapping
  
  oidc {
    issuer_uri        = "${var.oidc_config.issuer_uri}"
    allowed_audiences = var.oidc_config.allowed_audiences
  }
}

