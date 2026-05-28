# =============================================================================
# ROW ACCESS POLICIES - Data Engineering project
# =============================================================================

module "rap_department" {
  source = "../../modules/row_access_policy"

  name     = "DEPARTMENT_ACCESS_POLICY"
  database = module.database_data_eng.name
  schema   = module.schema_governance.name
  comment  = "Restricts row access based on department ownership"

  signature = {
    department_col = "VARCHAR"
  }

  row_access_expression = <<-EOT
    CASE
      WHEN CURRENT_ROLE() IN ('ADMIN${local.env_suffix}', 'SYSADMIN', 'ACCOUNTADMIN') THEN TRUE
      WHEN CURRENT_ROLE() = UPPER(department_col) || '${local.env_suffix}' THEN TRUE
      ELSE FALSE
    END
  EOT
}
