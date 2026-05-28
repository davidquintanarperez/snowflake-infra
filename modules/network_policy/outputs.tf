output "name" {
  description = "The name of the network policy"
  value       = snowflake_network_policy.this.name
}

output "id" {
  description = "The ID of the network policy"
  value       = snowflake_network_policy.this.id
}
