# =============================================================================
# DATABASES - Analytics project
# =============================================================================

module "database_analytics" {
  source = "../../modules/database"

  name                        = "ANALYTICS"
  comment                     = "Analytics database - contains raw, staging, and presentation layers"
  data_retention_time_in_days = 7
  environment_suffix          = local.env_suffix
}
