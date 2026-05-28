terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.96"
    }
  }
}

resource "snowflake_storage_integration" "this" {
  name                      = upper(var.name)
  type                      = "EXTERNAL_STAGE"
  enabled                   = var.enabled
  comment                   = var.comment
  storage_provider          = var.storage_provider
  storage_allowed_locations = var.storage_allowed_locations
  storage_blocked_locations = var.storage_blocked_locations

  # GCS specific
  storage_gcp_service_account = var.storage_provider == "GCS" ? "" : null
}
