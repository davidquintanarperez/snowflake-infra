output "name" {
  description = "The name of the table"
  value       = snowflake_table.this.name
}

output "id" {
  description = "The ID of the table"
  value       = snowflake_table.this.id
}

output "qualified_name" {
  description = "Fully qualified table name"
  value       = "${var.database}.${var.schema}.${snowflake_table.this.name}"
}
