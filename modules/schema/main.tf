terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.96"
    }
  }
}

resource "snowflake_schema" "this" {
  database            = var.database
  name                = upper(var.name)
  comment             = var.comment
  is_transient        = var.is_transient
  is_managed          = var.is_managed
  data_retention_days = var.data_retention_days
}
