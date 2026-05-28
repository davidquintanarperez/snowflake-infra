output "name" {
  description = "The name of the schema"
  value       = snowflake_schema.this.name
}

output "id" {
  description = "The ID of the schema"
  value       = snowflake_schema.this.id
}

output "database" {
  description = "The database of the schema"
  value       = snowflake_schema.this.database
}
