output "name" {
  description = "The name of the row access policy"
  value       = snowflake_row_access_policy.this.name
}

output "id" {
  description = "The ID of the row access policy"
  value       = snowflake_row_access_policy.this.id
}
