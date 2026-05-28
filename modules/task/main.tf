terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.96"
    }
  }
}

resource "snowflake_task" "this" {
  name          = upper(var.name)
  database      = var.database
  schema        = var.schema
  comment       = var.comment
  warehouse     = var.warehouse
  schedule      = var.schedule
  sql_statement = var.sql_statement
  enabled       = var.enabled
  after         = var.after
  when          = var.when_condition
}
