output "name" {
  description = "The name of the tag"
  value       = snowflake_tag.this.name
}

output "id" {
  description = "The ID of the tag"
  value       = snowflake_tag.this.id
}
