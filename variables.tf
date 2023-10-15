variable "project_id" {
  description = "The ID of the GCP project"
  type        = string
}

variable "wif_sa_roles" {
  description = "The roles to assign to the Service Account."
  type        = list(string)
  default     = ["roles/viewer"]
}

variable "prefix" {
  description = "Prefix to use for all resources"
  type        = string
}

variable "workload_identity_pool_name" {
  description = "Name of the WIF Pool"
  type        = string
}

variable "subject_id" {
  description = "The id of the subject looking to impersonate the gcp sa. In azure's case, this is the service principal application id"
  type        = string
}

variable "attribute_mapping" {
  description = "Maps attributes from authentication credentials."
  type        = map(string)
  default     = {
    "google.subject" = "assertion.appid"
  }
}

variable "oidc_config" {
  description = "OIDC Configuration"
  type = object({
    issuer_uri        = string
    allowed_audiences = list(string)
  })
  default = {
    issuer_uri        = "https://sts.windows.net/"
    allowed_audiences = ["https://management.core.windows.net/"]
  }
}
