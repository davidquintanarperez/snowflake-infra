# =============================================================================
# TAGS - Data Engineering project (data governance)
# =============================================================================

module "tag_pii" {
  source = "../../modules/tag"

  name           = "PII_CLASSIFICATION"
  database       = module.database_data_eng.name
  schema         = module.schema_governance.name
  allowed_values = ["EMAIL", "PHONE", "SSN", "ADDRESS", "NAME", "DOB"]
  comment        = "PII classification tag for data governance"
}

module "tag_data_owner" {
  source = "../../modules/tag"

  name           = "DATA_OWNER"
  database       = module.database_data_eng.name
  schema         = module.schema_governance.name
  allowed_values = ["ENGINEERING", "ANALYTICS", "MARKETING", "FINANCE", "HR"]
  comment        = "Data ownership tag"
}

module "tag_sensitivity" {
  source = "../../modules/tag"

  name           = "SENSITIVITY_LEVEL"
  database       = module.database_data_eng.name
  schema         = module.schema_governance.name
  allowed_values = ["PUBLIC", "INTERNAL", "CONFIDENTIAL", "RESTRICTED"]
  comment        = "Data sensitivity classification"
}
