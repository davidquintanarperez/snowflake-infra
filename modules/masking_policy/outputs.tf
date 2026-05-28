output "name" {
  description = "The name of the masking policy"
  value       = snowflake_masking_policy.this.name
}

output "id" {
  description = "The ID of the masking policy"
  value       = snowflake_masking_policy.this.id
}

output "qualified_name" {
  description = "Fully qualified name"
  value       = "${var.database}.${var.schema}.${snowflake_masking_policy.this.name}"
}
