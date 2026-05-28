output "name" {
  description = "The name of the task"
  value       = snowflake_task.this.name
}

output "id" {
  description = "The ID of the task"
  value       = snowflake_task.this.id
}
