# =============================================================================
# VIEWS - Analytics project
# =============================================================================

module "view_daily_events" {
  source = "../../modules/view"

  database  = module.database_analytics.name
  schema    = module.schema_presentation.name
  name      = "V_DAILY_EVENT_SUMMARY"
  is_secure = false
  comment   = "Daily event summary for BI dashboards"

  statement = <<-EOT
    SELECT
      EVENT_DATE,
      EVENT_TYPE,
      COUNT(*) AS event_count,
      COUNT(DISTINCT USER_ID) AS unique_users,
      COUNT(DISTINCT SESSION_ID) AS unique_sessions
    FROM ${module.database_analytics.name}.${module.schema_staging.name}.EVENTS_CLEANED
    GROUP BY EVENT_DATE, EVENT_TYPE
  EOT

  depends_on = [module.table_staging_events]
}

module "view_customer_360" {
  source = "../../modules/view"

  database  = module.database_analytics.name
  schema    = module.schema_presentation.name
  name      = "V_CUSTOMER_360"
  is_secure = true
  comment   = "Secure customer 360 view"

  statement = <<-EOT
    SELECT
      c.CUSTOMER_ID,
      c.EMAIL,
      c.FIRST_NAME,
      c.LAST_NAME,
      c.CREATED_AT,
      COUNT(e.EVENT_ID) AS total_events,
      MAX(e.EVENT_TIMESTAMP) AS last_activity
    FROM ${module.database_analytics.name}.${module.schema_raw.name}.CUSTOMERS c
    LEFT JOIN ${module.database_analytics.name}.${module.schema_staging.name}.EVENTS_CLEANED e
      ON c.CUSTOMER_ID = e.USER_ID
    GROUP BY c.CUSTOMER_ID, c.EMAIL, c.FIRST_NAME, c.LAST_NAME, c.CREATED_AT
  EOT

  depends_on = [module.table_raw_customers, module.table_staging_events]
}
