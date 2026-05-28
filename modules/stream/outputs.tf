output "name" {
  description = "The name of the stream"
  value       = snowflake_stream.this.name
}

output "id" {
  description = "The ID of the stream"
  value       = snowflake_stream.this.id
}
