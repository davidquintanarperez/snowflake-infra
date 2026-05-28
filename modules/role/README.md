# Module: Role

Creates a Snowflake role with optional role hierarchy.

## Usage

```hcl
module "analyst_role" {
  source = "../../modules/role"

  name               = "ANALYST"
  comment            = "Role for data analysts"
  environment_suffix = "_DEV"
  parent_roles       = ["SYSADMIN"]
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Role name | string | - | yes |
| comment | Comment | string | "" | no |
| environment_suffix | Suffix for environment | string | "" | no |
| parent_roles | Parent roles for hierarchy | list(string) | [] | no |

## Outputs

| Name | Description |
|------|-------------|
| name | The name of the role |
| id | The ID of the role |
