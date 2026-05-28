terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.96"
    }
  }
}

resource "snowflake_warehouse" "this" {
  name                                = upper("${var.name}${var.environment_suffix}")
  comment                             = var.comment
  warehouse_size                      = var.warehouse_size
  auto_suspend                        = var.auto_suspend
  auto_resume                         = var.auto_resume
  initially_suspended                 = var.initially_suspended
  min_cluster_count                   = var.min_cluster_count
  max_cluster_count                   = var.max_cluster_count
  scaling_policy                      = var.scaling_policy
  warehouse_type                      = var.warehouse_type
  max_concurrency_level               = var.max_concurrency_level
  statement_queued_timeout_in_seconds = var.statement_queued_timeout_in_seconds
  statement_timeout_in_seconds        = var.statement_timeout_in_seconds
}
