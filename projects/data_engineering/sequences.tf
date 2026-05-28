# =============================================================================
# SEQUENCES - Data Engineering project
# =============================================================================

module "seq_event_id" {
  source = "../../modules/sequence"

  name      = "EVENT_ID_SEQ"
  database  = module.database_data_eng.name
  schema    = module.schema_ingestion.name
  increment = 1
  ordering  = "ORDER"
  comment   = "Sequence for generating event IDs"
}

module "seq_batch_id" {
  source = "../../modules/sequence"

  name      = "BATCH_ID_SEQ"
  database  = module.database_data_eng.name
  schema    = module.schema_ingestion.name
  increment = 1
  ordering  = "ORDER"
  comment   = "Sequence for batch processing IDs"
}
