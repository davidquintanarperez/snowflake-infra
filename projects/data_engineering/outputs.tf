output "database" {
  description = "Data Engineering database name"
  value       = module.database_data_eng.name
}

output "schemas" {
  description = "Created schemas"
  value = {
    ingestion  = module.schema_ingestion.name
    procedures = module.schema_procedures.name
    functions  = module.schema_functions.name
    governance = module.schema_governance.name
    monitoring = module.schema_monitoring.name
  }
}

output "gcs_integration" {
  description = "GCS storage integration name"
  value       = module.gcs_integration.name
}

output "gcs_service_account" {
  description = "GCP service account for GCS bucket access"
  value       = module.gcs_integration.storage_gcp_service_account
}
