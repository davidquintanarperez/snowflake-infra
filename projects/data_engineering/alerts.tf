# =============================================================================
# ALERTS - Data Engineering project (monitoring)
# =============================================================================

module "alert_failed_tasks" {
  source = "../../modules/alert"

  name              = "FAILED_TASKS_ALERT"
  database          = module.database_data_eng.name
  schema            = module.schema_monitoring.name
  warehouse         = "ADMIN_WH${local.env_suffix}"
  schedule_interval = 30
  enabled           = false # Enable after initial deployment
  comment           = "Alert when tasks fail in the last hour"

  condition = "SELECT COUNT(*) AS failed_count FROM TABLE(INFORMATION_SCHEMA.TASK_HISTORY(SCHEDULED_TIME_RANGE_START => DATEADD('HOUR', -1, CURRENT_TIMESTAMP()))) WHERE STATE = 'FAILED'"
  action    = "CALL ${module.database_data_eng.name}.${module.schema_procedures.name}.SP_REFRESH_METRICS(CURRENT_DATE())"
}

module "alert_high_credit_usage" {
  source = "../../modules/alert"

  name              = "HIGH_CREDIT_USAGE_ALERT"
  database          = module.database_data_eng.name
  schema            = module.schema_monitoring.name
  warehouse         = "ADMIN_WH${local.env_suffix}"
  schedule_interval = 60
  enabled           = false
  comment           = "Alert when credit usage exceeds threshold"

  condition = "SELECT SUM(CREDITS_USED) AS total_credits FROM SNOWFLAKE.ACCOUNT_USAGE.WAREHOUSE_METERING_HISTORY WHERE START_TIME > DATEADD('HOUR', -1, CURRENT_TIMESTAMP()) HAVING total_credits > 10"
  action    = "INSERT INTO ${module.database_data_eng.name}.${module.schema_monitoring.name}.ALERT_LOG VALUES (CURRENT_TIMESTAMP(), 'HIGH_CREDIT_USAGE', 'Credits exceeded threshold in last hour')"
}
