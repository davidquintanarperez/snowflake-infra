output "name" {
  description = "The name of the role"
  value       = snowflake_role.this.name
}

output "id" {
  description = "The ID of the role"
  value       = snowflake_role.this.id
}
