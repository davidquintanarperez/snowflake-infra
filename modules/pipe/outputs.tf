output "name" {
  description = "The name of the pipe"
  value       = snowflake_pipe.this.name
}

output "id" {
  description = "The ID of the pipe"
  value       = snowflake_pipe.this.id
}

output "notification_channel" {
  description = "The notification channel for the pipe"
  value       = snowflake_pipe.this.notification_channel
}
