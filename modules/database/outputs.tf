output "name" {
  description = "The name of the database"
  value       = snowflake_database.this.name
}

output "id" {
  description = "The ID of the database"
  value       = snowflake_database.this.id
}
