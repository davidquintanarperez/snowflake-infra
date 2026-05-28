# =============================================================================
# STAGES - Analytics project
# =============================================================================

module "stage_gcs_raw" {
  source = "../../modules/stage"

  name                = "GCS_RAW_STAGE"
  database            = module.database_analytics.name
  schema              = module.schema_raw.name
  url                 = "gcs://empresa-data-lake/raw/"
  storage_integration = "GCS_INTEGRATION"
  comment             = "External stage for raw data from GCS"
}

module "stage_internal" {
  source = "../../modules/stage"

  name     = "INTERNAL_STAGE"
  database = module.database_analytics.name
  schema   = module.schema_raw.name
  comment  = "Internal stage for ad-hoc data loading"
}
