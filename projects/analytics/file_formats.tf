# =============================================================================
# FILE FORMATS - Analytics project
# =============================================================================

module "format_csv" {
  source = "../../modules/file_format"

  name            = "CSV_STANDARD"
  database        = module.database_analytics.name
  schema          = module.schema_raw.name
  format_type     = "CSV"
  field_delimiter = ","
  skip_header     = 1
  null_if         = ["\\\\N", "NULL", ""]
  comment         = "Standard CSV format with header"
}

module "format_json" {
  source = "../../modules/file_format"

  name              = "JSON_STANDARD"
  database          = module.database_analytics.name
  schema            = module.schema_raw.name
  format_type       = "JSON"
  strip_outer_array = true
  strip_null_values = true
  comment           = "Standard JSON format"
}

module "format_parquet" {
  source = "../../modules/file_format"

  name        = "PARQUET_STANDARD"
  database    = module.database_analytics.name
  schema      = module.schema_raw.name
  format_type = "PARQUET"
  compression = "SNAPPY"
  comment     = "Standard Parquet format"
}
