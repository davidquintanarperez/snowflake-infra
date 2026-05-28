output "name" {
  description = "The name of the warehouse"
  value       = snowflake_warehouse.this.name
}

output "id" {
  description = "The ID of the warehouse"
  value       = snowflake_warehouse.this.id
}
