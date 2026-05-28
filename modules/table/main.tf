terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.96"
    }
  }
}

resource "snowflake_table" "this" {
  database        = var.database
  schema          = var.schema
  name            = upper(var.name)
  comment         = var.comment
  cluster_by      = var.cluster_by
  change_tracking = var.change_tracking

  dynamic "column" {
    for_each = var.columns
    content {
      name     = upper(column.value.name)
      type     = column.value.type
      nullable = lookup(column.value, "nullable", true)
      comment  = lookup(column.value, "comment", "")
    }
  }
}
