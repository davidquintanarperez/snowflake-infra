output "database" {
  description = "Analytics database name"
  value       = module.database_analytics.name
}

output "schemas" {
  description = "Created schemas"
  value = {
    raw           = module.schema_raw.name
    staging       = module.schema_staging.name
    presentation  = module.schema_presentation.name
    orchestration = module.schema_orchestration.name
  }
}

output "tables" {
  description = "Created tables"
  value = {
    raw_events       = module.table_raw_events.qualified_name
    raw_customers    = module.table_raw_customers.qualified_name
    staging_events   = module.table_staging_events.qualified_name
  }
}
