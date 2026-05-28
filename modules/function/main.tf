terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.96"
    }
  }
}

resource "snowflake_function" "this" {
  name     = upper(var.name)
  database = var.database
  schema   = var.schema
  comment  = var.comment
  language = var.language

  return_type         = var.return_type
  null_input_behavior = var.null_input_behavior
  return_behavior     = var.return_behavior
  is_secure           = var.is_secure

  dynamic "arguments" {
    for_each = var.arguments
    content {
      name = arguments.value.name
      type = arguments.value.type
    }
  }

  statement = var.statement
}
