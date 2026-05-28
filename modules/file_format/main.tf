terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.96"
    }
  }
}

resource "snowflake_file_format" "this" {
  name     = upper(var.name)
  database = var.database
  schema   = var.schema
  comment  = var.comment

  format_type            = var.format_type
  compression            = var.compression
  record_delimiter       = var.record_delimiter
  field_delimiter        = var.field_delimiter
  skip_header            = var.skip_header
  null_if                = var.null_if
  empty_field_as_null    = var.empty_field_as_null
  strip_outer_array      = var.strip_outer_array
  strip_null_values      = var.strip_null_values
  ignore_utf8_errors     = var.ignore_utf8_errors
}
