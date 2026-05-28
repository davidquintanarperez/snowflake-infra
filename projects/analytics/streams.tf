# =============================================================================
# STREAMS - Analytics project (CDC)
# =============================================================================

module "stream_events" {
  source = "../../modules/stream"

  name        = "EVENTS_CDC_STREAM"
  database    = module.database_analytics.name
  schema      = module.schema_raw.name
  on_table    = "${module.database_analytics.name}.${module.schema_raw.name}.EVENTS"
  append_only = true
  comment     = "CDC stream on raw events for incremental processing"

  depends_on = [module.table_raw_events]
}

module "stream_customers" {
  source = "../../modules/stream"

  name        = "CUSTOMERS_CDC_STREAM"
  database    = module.database_analytics.name
  schema      = module.schema_raw.name
  on_table    = "${module.database_analytics.name}.${module.schema_raw.name}.CUSTOMERS"
  append_only = false
  comment     = "CDC stream on customers for change detection"

  depends_on = [module.table_raw_customers]
}
