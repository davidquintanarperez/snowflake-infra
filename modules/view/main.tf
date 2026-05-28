terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.96"
    }
  }
}

resource "snowflake_view" "this" {
  database  = var.database
  schema    = var.schema
  name      = upper(var.name)
  comment   = var.comment
  is_secure = var.is_secure
  statement = var.statement
}
