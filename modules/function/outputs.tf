output "name" {
  description = "The name of the function"
  value       = snowflake_function.this.name
}

output "id" {
  description = "The ID of the function"
  value       = snowflake_function.this.id
}
