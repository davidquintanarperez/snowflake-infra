terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.96"
    }
  }
}

resource "snowflake_database" "this" {
  name                        = upper("${var.name}${var.environment_suffix}")
  comment                     = var.comment
  data_retention_time_in_days = var.data_retention_time_in_days
  is_transient                = var.is_transient
}
