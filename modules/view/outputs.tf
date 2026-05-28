output "name" {
  description = "The name of the view"
  value       = snowflake_view.this.name
}

output "id" {
  description = "The ID of the view"
  value       = snowflake_view.this.id
}
