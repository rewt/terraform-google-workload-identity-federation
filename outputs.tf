output "service_account_id" {
  description = "The ID of the created Google Service Account."
  value       = google_service_account.wif.id
}

output "workload_identity_pool_id" {
  value = google_iam_workload_identity_pool.module.id
  description = "The Workload Identity Pool Provider ID"
}

output "workload_identity_pool_provider_id" {
  description = "The ID of the created Workload Identity Pool Provider."
  value       = google_iam_workload_identity_pool_provider.module.workload_identity_pool_provider_id
}

output "workload_identity_pool_provider_name" {
  value = google_iam_workload_identity_pool_provider.module.name
  description = "The Workload Identity Pool Provider ID"
}

output "workload_identity_pool_sa" {
  value = google_service_account.wif.email
  description = "The GCP project SA email address"
}

output "service_account_iam_member" {
  description = "The member attribute of the service account IAM member resource."
  value       = google_service_account_iam_member.module.member
}

output "project_number" {
  value = data.google_project.project.number
}