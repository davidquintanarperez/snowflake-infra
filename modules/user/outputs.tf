output "name" {
  description = "The username"
  value       = snowflake_user.this.name
}

output "id" {
  description = "The ID of the user"
  value       = snowflake_user.this.id
}

output "login_name" {
  description = "The login name"
  value       = snowflake_user.this.login_name
}
