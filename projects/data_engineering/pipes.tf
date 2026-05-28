# =============================================================================
# PIPES - Data Engineering project (continuous loading)
# =============================================================================

module "pipe_events" {
  source = "../../modules/pipe"

  name        = "EVENTS_INGEST_PIPE"
  database    = module.database_data_eng.name
  schema      = module.schema_ingestion.name
  auto_ingest = true
  integration = "GCS_NOTIFICATION"
  comment     = "Auto-ingest pipe for events from GCS"

  copy_statement = <<-EOT
    COPY INTO ${module.database_data_eng.name}.${module.schema_ingestion.name}.RAW_EVENTS
    FROM @${module.database_data_eng.name}.${module.schema_ingestion.name}.GCS_EVENTS_STAGE
    FILE_FORMAT = (TYPE = 'JSON')
    MATCH_BY_COLUMN_NAME = CASE_INSENSITIVE
  EOT
}
