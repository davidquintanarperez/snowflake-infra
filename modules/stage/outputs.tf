output "name" {
  description = "The name of the stage"
  value       = snowflake_stage.this.name
}

output "id" {
  description = "The ID of the stage"
  value       = snowflake_stage.this.id
}
