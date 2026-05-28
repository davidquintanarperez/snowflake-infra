# =============================================================================
# MASKING POLICIES - Data Engineering project
# =============================================================================

module "mask_email_policy" {
  source = "../../modules/masking_policy"

  name              = "MASK_EMAIL_POLICY"
  database          = module.database_data_eng.name
  schema            = module.schema_governance.name
  value_column_name = "val"
  value_column_type = "VARCHAR"
  return_data_type  = "VARCHAR"
  comment           = "Masks email addresses for non-privileged roles"

  masking_expression = <<-EOT
    CASE
      WHEN CURRENT_ROLE() IN ('ADMIN${local.env_suffix}', 'ENGINEER${local.env_suffix}', 'SYSADMIN', 'ACCOUNTADMIN') THEN val
      ELSE CONCAT(LEFT(val, 2), '***@', SPLIT_PART(val, '@', 2))
    END
  EOT
}

module "mask_phone_policy" {
  source = "../../modules/masking_policy"

  name              = "MASK_PHONE_POLICY"
  database          = module.database_data_eng.name
  schema            = module.schema_governance.name
  value_column_name = "val"
  value_column_type = "VARCHAR"
  return_data_type  = "VARCHAR"
  comment           = "Masks phone numbers for non-privileged roles"

  masking_expression = <<-EOT
    CASE
      WHEN CURRENT_ROLE() IN ('ADMIN${local.env_suffix}', 'SYSADMIN', 'ACCOUNTADMIN') THEN val
      ELSE CONCAT('***-***-', RIGHT(val, 4))
    END
  EOT
}
