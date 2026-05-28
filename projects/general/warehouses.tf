# =============================================================================
# WAREHOUSES - General purpose warehouses
# =============================================================================

module "warehouse_admin" {
  source = "../../modules/warehouse"

  name                = "ADMIN_WH"
  comment             = "Warehouse for administrative tasks"
  warehouse_size      = "XSMALL"
  auto_suspend        = 60
  auto_resume         = true
  initially_suspended = true
  environment_suffix  = local.env_suffix
}

module "warehouse_analytics" {
  source = "../../modules/warehouse"

  name                = "ANALYTICS_WH"
  comment             = "Warehouse for analytics and BI queries"
  warehouse_size      = "SMALL"
  auto_suspend        = 300
  auto_resume         = true
  initially_suspended = true
  environment_suffix  = local.env_suffix
}

module "warehouse_etl" {
  source = "../../modules/warehouse"

  name                = "ETL_WH"
  comment             = "Warehouse for ETL/ELT workloads"
  warehouse_size      = "MEDIUM"
  auto_suspend        = 120
  auto_resume         = true
  initially_suspended = true
  environment_suffix  = local.env_suffix
}
