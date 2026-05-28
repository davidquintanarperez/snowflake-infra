terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.96"
    }
  }
}

resource "snowflake_row_access_policy" "this" {
  name     = upper(var.name)
  database = var.database
  schema   = var.schema
  comment  = var.comment

  signature = var.signature
  row_access_expression = var.row_access_expression
}
