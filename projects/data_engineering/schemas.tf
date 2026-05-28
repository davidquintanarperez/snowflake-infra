# =============================================================================
# SCHEMAS - Data Engineering project
# =============================================================================

module "schema_ingestion" {
  source = "../../modules/schema"

  database = module.database_data_eng.name
  name     = "INGESTION"
  comment  = "Schema for data ingestion pipelines"
}

module "schema_procedures" {
  source = "../../modules/schema"

  database = module.database_data_eng.name
  name     = "PROCEDURES"
  comment  = "Schema for stored procedures"
}

module "schema_functions" {
  source = "../../modules/schema"

  database = module.database_data_eng.name
  name     = "FUNCTIONS"
  comment  = "Schema for UDFs"
}

module "schema_governance" {
  source = "../../modules/schema"

  database   = module.database_data_eng.name
  name       = "GOVERNANCE"
  comment    = "Schema for tags, masking policies, and access policies"
  is_managed = true
}

module "schema_monitoring" {
  source = "../../modules/schema"

  database = module.database_data_eng.name
  name     = "MONITORING"
  comment  = "Schema for alerts and monitoring"
}
