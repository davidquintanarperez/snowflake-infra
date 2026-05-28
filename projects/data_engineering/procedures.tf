# =============================================================================
# PROCEDURES - Data Engineering project
# =============================================================================

module "proc_refresh_metrics" {
  source = "../../modules/procedure"

  name        = "SP_REFRESH_METRICS"
  database    = module.database_data_eng.name
  schema      = module.schema_procedures.name
  language    = "SQL"
  return_type = "VARCHAR"
  execute_as  = "OWNER"
  comment     = "Refreshes daily metrics aggregation"

  arguments = [
    { name = "TARGET_DATE", type = "DATE" }
  ]

  statement = <<-EOT
    BEGIN
      DELETE FROM ${module.database_data_eng.name}.MONITORING.DAILY_METRICS
      WHERE METRIC_DATE = TARGET_DATE;

      INSERT INTO ${module.database_data_eng.name}.MONITORING.DAILY_METRICS
      SELECT
        TARGET_DATE AS METRIC_DATE,
        'events_processed' AS METRIC_NAME,
        COUNT(*) AS METRIC_VALUE,
        CURRENT_TIMESTAMP() AS CALCULATED_AT
      FROM ${module.database_data_eng.name}.INGESTION.RAW_EVENTS
      WHERE DATE(EVENT_TIMESTAMP) = TARGET_DATE;

      RETURN 'SUCCESS: Metrics refreshed for ' || TARGET_DATE::VARCHAR;
    END;
  EOT
}

module "proc_cleanup_old_data" {
  source = "../../modules/procedure"

  name        = "SP_CLEANUP_OLD_DATA"
  database    = module.database_data_eng.name
  schema      = module.schema_procedures.name
  language    = "SQL"
  return_type = "VARCHAR"
  execute_as  = "OWNER"
  comment     = "Cleans up data older than retention period"

  arguments = [
    { name = "RETENTION_DAYS", type = "NUMBER" }
  ]

  statement = <<-EOT
    BEGIN
      DELETE FROM ${module.database_data_eng.name}.INGESTION.RAW_EVENTS
      WHERE LOADED_AT < DATEADD('DAY', -RETENTION_DAYS, CURRENT_TIMESTAMP());
      RETURN 'SUCCESS: Cleaned data older than ' || RETENTION_DAYS || ' days';
    END;
  EOT
}
