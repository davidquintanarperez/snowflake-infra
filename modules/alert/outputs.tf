output "name" {
  description = "The name of the alert"
  value       = snowflake_alert.this.name
}

output "id" {
  description = "The ID of the alert"
  value       = snowflake_alert.this.id
}
