# =============================================================================
# FUNCTIONS - Data Engineering project (UDFs)
# =============================================================================

module "func_mask_email" {
  source = "../../modules/function"

  name        = "MASK_EMAIL"
  database    = module.database_data_eng.name
  schema      = module.schema_functions.name
  language    = "SQL"
  return_type = "VARCHAR"
  is_secure   = true
  comment     = "Masks email addresses showing only first 2 chars and domain"

  arguments = [
    { name = "EMAIL_INPUT", type = "VARCHAR" }
  ]

  statement = "CONCAT(LEFT(EMAIL_INPUT, 2), '***@', SPLIT_PART(EMAIL_INPUT, '@', 2))"
}

module "func_parse_json_field" {
  source = "../../modules/function"

  name        = "PARSE_JSON_FIELD"
  database    = module.database_data_eng.name
  schema      = module.schema_functions.name
  language    = "SQL"
  return_type = "VARCHAR"
  comment     = "Extracts a field from a JSON variant safely"

  arguments = [
    { name = "JSON_DATA", type = "VARIANT" },
    { name = "FIELD_PATH", type = "VARCHAR" }
  ]

  statement = "COALESCE(JSON_DATA[FIELD_PATH]::VARCHAR, 'N/A')"
}

module "func_generate_surrogate_key" {
  source = "../../modules/function"

  name            = "GENERATE_SURROGATE_KEY"
  database        = module.database_data_eng.name
  schema          = module.schema_functions.name
  language        = "SQL"
  return_type     = "VARCHAR"
  return_behavior = "IMMUTABLE"
  comment         = "Generates a deterministic surrogate key from input values"

  arguments = [
    { name = "INPUT_VALUES", type = "VARCHAR" }
  ]

  statement = "MD5(LOWER(TRIM(INPUT_VALUES)))"
}
