# Module: Database

Creates a Snowflake database with configurable retention and transient options.

## Usage

```hcl
module "my_database" {
  source = "../../modules/database"

  name                        = "ANALYTICS"
  comment                     = "Analytics database"
  data_retention_time_in_days = 7
  is_transient                = false
  environment_suffix          = "_DEV"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Name of the database | string | - | yes |
| comment | Comment for the database | string | "" | no |
| data_retention_time_in_days | Days for Time Travel | number | 1 | no |
| is_transient | Whether transient | bool | false | no |
| environment_suffix | Suffix for environment | string | "" | no |

## Outputs

| Name | Description |
|------|-------------|
| name | The name of the database |
| id | The ID of the database |
