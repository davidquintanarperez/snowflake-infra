# Module: Masking Policy

Creates a Snowflake dynamic data masking policy.

## Usage

```hcl
module "email_mask" {
  source = "../../modules/masking_policy"

  name               = "MASK_EMAIL"
  database           = "DATA_ENG_DEV"
  schema             = "GOVERNANCE"
  value_column_name  = "val"
  value_column_type  = "VARCHAR"
  return_data_type   = "VARCHAR"
  masking_expression = <<-EOT
    CASE
      WHEN CURRENT_ROLE() IN ('ADMIN_DEV', 'SYSADMIN') THEN val
      ELSE CONCAT(LEFT(val, 2), '***@', SPLIT_PART(val, '@', 2))
    END
  EOT
  comment = "Masks email addresses for non-admin roles"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Policy name | string | - | yes |
| database | Database | string | - | yes |
| schema | Schema | string | - | yes |
| value_column_name | Column name in signature | string | "val" | no |
| value_column_type | Column type in signature | string | "VARCHAR" | no |
| masking_expression | SQL masking expression | string | - | yes |
| return_data_type | Return type | string | "VARCHAR" | no |

## Outputs

| Name | Description |
|------|-------------|
| name | The name of the policy |
| id | The ID of the policy |
| qualified_name | Fully qualified name |
