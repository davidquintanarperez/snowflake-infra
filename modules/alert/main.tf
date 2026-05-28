terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.96"
    }
  }
}

resource "snowflake_alert" "this" {
  name      = upper(var.name)
  database  = var.database
  schema    = var.schema
  comment   = var.comment
  warehouse = var.warehouse
  enabled   = var.enabled

  alert_schedule {
    interval = var.schedule_interval
  }

  condition = var.condition
  action    = var.action
}
