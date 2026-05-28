# Module: Row Access Policy

Creates a Snowflake row access policy for row-level security.

## Usage

```hcl
module "department_rap" {
  source = "../../modules/row_access_policy"

  name     = "DEPARTMENT_ACCESS"
  database = "DATA_ENG_DEV"
  schema   = "GOVERNANCE"
  signature = {
    department = "VARCHAR"
  }
  row_access_expression = <<-EOT
    CASE
      WHEN CURRENT_ROLE() IN ('ADMIN_DEV', 'SYSADMIN') THEN TRUE
      WHEN department = CURRENT_ROLE() THEN TRUE
      ELSE FALSE
    END
  EOT
  comment = "Restrict rows by department"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Policy name | string | - | yes |
| database | Database | string | - | yes |
| schema | Schema | string | - | yes |
| signature | Column signature | map(string) | - | yes |
| row_access_expression | SQL expression | string | - | yes |

## Outputs

| Name | Description |
|------|-------------|
| name | The name of the policy |
| id | The ID of the policy |
