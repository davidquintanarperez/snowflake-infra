output "name" {
  description = "The name of the sequence"
  value       = snowflake_sequence.this.name
}

output "id" {
  description = "The ID of the sequence"
  value       = snowflake_sequence.this.id
}
