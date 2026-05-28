# =============================================================================
# STORAGE INTEGRATIONS - Data Engineering project
# =============================================================================

module "gcs_integration" {
  source = "../../modules/storage_integration"

  name             = "GCS_INTEGRATION"
  storage_provider = "GCS"
  storage_allowed_locations = [
    "gcs://empresa-data-lake/",
    "gcs://empresa-raw-data/",
    "gcs://empresa-processed/"
  ]
  comment = "GCS integration for data lake access"
}
