output "name" {
  description = "The name of the storage integration"
  value       = snowflake_storage_integration.this.name
}

output "id" {
  description = "The ID of the storage integration"
  value       = snowflake_storage_integration.this.id
}

output "storage_gcp_service_account" {
  description = "GCP service account created by Snowflake (use to grant bucket access)"
  value       = snowflake_storage_integration.this.storage_gcp_service_account
}
