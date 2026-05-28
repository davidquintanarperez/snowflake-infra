# =============================================================================
# TABLES - Analytics project
# =============================================================================

module "table_raw_events" {
  source = "../../modules/table"

  database        = module.database_analytics.name
  schema          = module.schema_raw.name
  name            = "EVENTS"
  comment         = "Raw events from application"
  change_tracking = true

  columns = [
    { name = "EVENT_ID", type = "VARCHAR(36)", nullable = false },
    { name = "EVENT_TYPE", type = "VARCHAR(100)", nullable = false },
    { name = "EVENT_TIMESTAMP", type = "TIMESTAMP_NTZ", nullable = false },
    { name = "USER_ID", type = "VARCHAR(36)" },
    { name = "SESSION_ID", type = "VARCHAR(36)" },
    { name = "PAYLOAD", type = "VARIANT" },
    { name = "SOURCE", type = "VARCHAR(50)" },
    { name = "LOADED_AT", type = "TIMESTAMP_NTZ", nullable = false }
  ]

  cluster_by = ["EVENT_TIMESTAMP"]
}

module "table_raw_customers" {
  source = "../../modules/table"

  database = module.database_analytics.name
  schema   = module.schema_raw.name
  name     = "CUSTOMERS"
  comment  = "Raw customer data"

  columns = [
    { name = "CUSTOMER_ID", type = "VARCHAR(36)", nullable = false },
    { name = "EMAIL", type = "VARCHAR(255)" },
    { name = "FIRST_NAME", type = "VARCHAR(100)" },
    { name = "LAST_NAME", type = "VARCHAR(100)" },
    { name = "CREATED_AT", type = "TIMESTAMP_NTZ" },
    { name = "UPDATED_AT", type = "TIMESTAMP_NTZ" },
    { name = "METADATA", type = "VARIANT" },
    { name = "LOADED_AT", type = "TIMESTAMP_NTZ", nullable = false }
  ]
}

module "table_staging_events" {
  source = "../../modules/table"

  database = module.database_analytics.name
  schema   = module.schema_staging.name
  name     = "EVENTS_CLEANED"
  comment  = "Cleaned and validated events"

  columns = [
    { name = "EVENT_ID", type = "VARCHAR(36)", nullable = false },
    { name = "EVENT_TYPE", type = "VARCHAR(100)", nullable = false },
    { name = "EVENT_DATE", type = "DATE", nullable = false },
    { name = "EVENT_TIMESTAMP", type = "TIMESTAMP_NTZ", nullable = false },
    { name = "USER_ID", type = "VARCHAR(36)" },
    { name = "SESSION_ID", type = "VARCHAR(36)" },
    { name = "PAYLOAD_PARSED", type = "VARIANT" },
    { name = "PROCESSED_AT", type = "TIMESTAMP_NTZ", nullable = false }
  ]

  cluster_by = ["EVENT_DATE"]
}
