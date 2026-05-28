# =============================================================================
# SCHEMAS - Analytics project
# =============================================================================

module "schema_raw" {
  source = "../../modules/schema"

  database            = module.database_analytics.name
  name                = "RAW"
  comment             = "Raw data layer - unprocessed source data"
  data_retention_days = 7
}

module "schema_staging" {
  source = "../../modules/schema"

  database            = module.database_analytics.name
  name                = "STAGING"
  comment             = "Staging layer - cleaned and transformed data"
  data_retention_days = 3
}

module "schema_presentation" {
  source = "../../modules/schema"

  database            = module.database_analytics.name
  name                = "PRESENTATION"
  comment             = "Presentation layer - business-ready data for BI"
  is_managed          = true
  data_retention_days = 7
}

module "schema_orchestration" {
  source = "../../modules/schema"

  database = module.database_analytics.name
  name     = "ORCHESTRATION"
  comment  = "Schema for tasks and scheduling"
}
