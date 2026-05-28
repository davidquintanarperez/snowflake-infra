# =============================================================================
# TASKS - Analytics project (scheduled processing)
# =============================================================================

module "task_process_events" {
  source = "../../modules/task"

  name          = "PROCESS_RAW_EVENTS"
  database      = module.database_analytics.name
  schema        = module.schema_orchestration.name
  warehouse     = "ETL_WH${local.env_suffix}"
  schedule      = "5 MINUTE"
  enabled       = false # Enable after initial deployment
  comment       = "Process raw events from CDC stream into staging"

  sql_statement = <<-EOT
    INSERT INTO ${module.database_analytics.name}.${module.schema_staging.name}.EVENTS_CLEANED
    SELECT
      EVENT_ID,
      EVENT_TYPE,
      DATE(EVENT_TIMESTAMP) AS EVENT_DATE,
      EVENT_TIMESTAMP,
      USER_ID,
      SESSION_ID,
      PAYLOAD AS PAYLOAD_PARSED,
      CURRENT_TIMESTAMP() AS PROCESSED_AT
    FROM ${module.database_analytics.name}.${module.schema_raw.name}.EVENTS_CDC_STREAM
    WHERE METADATA$ACTION = 'INSERT'
  EOT

  when_condition = "SYSTEM$STREAM_HAS_DATA('${module.database_analytics.name}.${module.schema_raw.name}.EVENTS_CDC_STREAM')"

  depends_on = [module.stream_events, module.table_staging_events]
}
