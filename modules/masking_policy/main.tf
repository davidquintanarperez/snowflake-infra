terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.96"
    }
  }
}

resource "snowflake_masking_policy" "this" {
  name               = upper(var.name)
  database           = var.database
  schema             = var.schema
  comment            = var.comment
  signature {
    column {
      name = var.value_column_name
      type = var.value_column_type
    }
  }
  masking_expression = var.masking_expression
  return_data_type   = var.return_data_type
}
