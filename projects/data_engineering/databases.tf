# =============================================================================
# DATABASES - Data Engineering project
# =============================================================================

module "database_data_eng" {
  source = "../../modules/database"

  name                        = "DATA_ENG"
  comment                     = "Data Engineering database - pipelines, procedures, governance"
  data_retention_time_in_days = 14
  environment_suffix          = local.env_suffix
}
