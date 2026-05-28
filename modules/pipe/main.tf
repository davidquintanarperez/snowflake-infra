terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.96"
    }
  }
}

resource "snowflake_pipe" "this" {
  name           = upper(var.name)
  database       = var.database
  schema         = var.schema
  comment        = var.comment
  copy_statement = var.copy_statement
  auto_ingest    = var.auto_ingest
  integration    = var.integration
}
