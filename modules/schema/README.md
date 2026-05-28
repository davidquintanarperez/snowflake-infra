# Module: Schema

Creates a Snowflake schema within a database.

## Usage

```hcl
module "my_schema" {
  source = "../../modules/schema"

  database            = "ANALYTICS_DEV"
  name                = "RAW"
  comment             = "Raw data schema"
  is_managed          = true
  data_retention_days = 7
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| database | Database name | string | - | yes |
| name | Schema name | string | - | yes |
| comment | Comment | string | "" | no |
| is_transient | Whether transient | bool | false | no |
| is_managed | Whether managed access | bool | false | no |
| data_retention_days | Days for retention | number | 1 | no |

## Outputs

| Name | Description |
|------|-------------|
| name | The name of the schema |
| id | The ID of the schema |
| database | The database of the schema |
