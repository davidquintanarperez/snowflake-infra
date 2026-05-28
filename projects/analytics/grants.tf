# =============================================================================
# GRANTS - Analytics project database grants
# =============================================================================

# Analyst gets USAGE on analytics database
module "grant_analyst_db" {
  source = "../../modules/grant_privileges"

  role_name   = "ANALYST${local.env_suffix}"
  privileges  = ["USAGE"]
  on_type     = "DATABASE"
  object_name = module.database_analytics.name
}

# Analyst gets USAGE on presentation schema
module "grant_analyst_presentation" {
  source = "../../modules/grant_privileges"

  role_name   = "ANALYST${local.env_suffix}"
  privileges  = ["USAGE"]
  on_type     = "SCHEMA"
  database    = module.database_analytics.name
  object_name = "PRESENTATION"

  depends_on = [module.schema_presentation]
}

# Analyst gets SELECT on all tables in presentation
module "grant_analyst_select_tables" {
  source = "../../modules/grant_privileges"

  role_name  = "ANALYST${local.env_suffix}"
  privileges = ["SELECT"]
  on_type    = "ALL_TABLES_IN_SCHEMA"
  database   = module.database_analytics.name
  schema     = "PRESENTATION"

  depends_on = [module.schema_presentation]
}

# Analyst gets SELECT on all views in presentation
module "grant_analyst_select_views" {
  source = "../../modules/grant_privileges"

  role_name  = "ANALYST${local.env_suffix}"
  privileges = ["SELECT"]
  on_type    = "ALL_VIEWS_IN_SCHEMA"
  database   = module.database_analytics.name
  schema     = "PRESENTATION"

  depends_on = [module.schema_presentation]
}

# Analyst gets SELECT on future tables in presentation
module "grant_analyst_future_tables" {
  source = "../../modules/grant_privileges"

  role_name  = "ANALYST${local.env_suffix}"
  privileges = ["SELECT"]
  on_type    = "FUTURE_TABLES_IN_SCHEMA"
  database   = module.database_analytics.name
  schema     = "PRESENTATION"

  depends_on = [module.schema_presentation]
}

# Engineer gets full access to analytics database
module "grant_engineer_db" {
  source = "../../modules/grant_privileges"

  role_name   = "ENGINEER${local.env_suffix}"
  privileges  = ["USAGE", "CREATE SCHEMA"]
  on_type     = "DATABASE"
  object_name = module.database_analytics.name
}

# Engineer gets all privileges on all schemas
module "grant_engineer_schemas" {
  source = "../../modules/grant_privileges"

  role_name  = "ENGINEER${local.env_suffix}"
  privileges = ["USAGE", "CREATE TABLE", "CREATE VIEW", "CREATE STAGE", "CREATE FILE FORMAT", "CREATE PIPE", "CREATE STREAM", "CREATE TASK", "CREATE SEQUENCE"]
  on_type    = "ALL_SCHEMAS_IN_DATABASE"
  database   = module.database_analytics.name

  depends_on = [module.schema_raw, module.schema_staging, module.schema_presentation, module.schema_orchestration]
}
