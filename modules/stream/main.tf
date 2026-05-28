terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.96"
    }
  }
}

resource "snowflake_stream" "this" {
  name     = upper(var.name)
  database = var.database
  schema   = var.schema
  comment  = var.comment

  on_table    = var.on_table
  on_view     = var.on_view
  append_only = var.append_only

  show_initial_rows = var.show_initial_rows
}
