terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.96"
    }
  }
}

resource "snowflake_sequence" "this" {
  name     = upper(var.name)
  database = var.database
  schema   = var.schema
  comment  = var.comment

  increment = var.increment
  ordering  = var.ordering
}
