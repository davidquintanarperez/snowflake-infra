output "name" {
  description = "The name of the procedure"
  value       = snowflake_procedure.this.name
}

output "id" {
  description = "The ID of the procedure"
  value       = snowflake_procedure.this.id
}
