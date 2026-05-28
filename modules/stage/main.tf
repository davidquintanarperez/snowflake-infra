terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.96"
    }
  }
}

resource "snowflake_stage" "this" {
  name                = upper(var.name)
  database            = var.database
  schema              = var.schema
  comment             = var.comment
  url                 = var.url
  storage_integration = var.storage_integration
  credentials         = var.credentials
  encryption          = var.encryption
  file_format         = var.file_format
}
