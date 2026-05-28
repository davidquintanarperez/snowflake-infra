# =============================================================================
# GRANTS - Warehouse grants to roles
# =============================================================================

# Admin role gets USAGE on admin warehouse
module "grant_admin_wh" {
  source = "../../modules/grant_privileges"

  role_name   = "ADMIN${local.env_suffix}"
  privileges  = ["USAGE", "OPERATE", "MONITOR"]
  on_type     = "WAREHOUSE"
  object_name = "ADMIN_WH${local.env_suffix}"

  depends_on = [module.role_admin, module.warehouse_admin]
}

# Analyst role gets USAGE on analytics warehouse
module "grant_analyst_wh" {
  source = "../../modules/grant_privileges"

  role_name   = "ANALYST${local.env_suffix}"
  privileges  = ["USAGE"]
  on_type     = "WAREHOUSE"
  object_name = "ANALYTICS_WH${local.env_suffix}"

  depends_on = [module.role_analyst, module.warehouse_analytics]
}

# Engineer role gets USAGE on ETL warehouse
module "grant_engineer_wh" {
  source = "../../modules/grant_privileges"

  role_name   = "ENGINEER${local.env_suffix}"
  privileges  = ["USAGE", "OPERATE"]
  on_type     = "WAREHOUSE"
  object_name = "ETL_WH${local.env_suffix}"

  depends_on = [module.role_engineer, module.warehouse_etl]
}

# Scientist role gets USAGE on analytics warehouse
module "grant_scientist_wh" {
  source = "../../modules/grant_privileges"

  role_name   = "SCIENTIST${local.env_suffix}"
  privileges  = ["USAGE"]
  on_type     = "WAREHOUSE"
  object_name = "ANALYTICS_WH${local.env_suffix}"

  depends_on = [module.role_scientist, module.warehouse_analytics]
}

# Loader role gets USAGE on ETL warehouse
module "grant_loader_wh" {
  source = "../../modules/grant_privileges"

  role_name   = "LOADER${local.env_suffix}"
  privileges  = ["USAGE"]
  on_type     = "WAREHOUSE"
  object_name = "ETL_WH${local.env_suffix}"

  depends_on = [module.role_loader, module.warehouse_etl]
}
