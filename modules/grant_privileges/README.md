# Module: Grant Privileges

Grants privileges to Snowflake roles on various object types.

## Usage

```hcl
# Grant USAGE on database
module "grant_db_usage" {
  source = "../../modules/grant_privileges"

  role_name   = "ANALYST_DEV"
  privileges  = ["USAGE"]
  on_type     = "DATABASE"
  object_name = "ANALYTICS_DEV"
}

# Grant SELECT on all tables in schema
module "grant_select_tables" {
  source = "../../modules/grant_privileges"

  role_name  = "ANALYST_DEV"
  privileges = ["SELECT"]
  on_type    = "ALL_TABLES_IN_SCHEMA"
  database   = "ANALYTICS_DEV"
  schema     = "PRESENTATION"
}

# Grant on future tables
module "grant_future_tables" {
  source = "../../modules/grant_privileges"

  role_name  = "ANALYST_DEV"
  privileges = ["SELECT"]
  on_type    = "FUTURE_TABLES_IN_SCHEMA"
  database   = "ANALYTICS_DEV"
  schema     = "PRESENTATION"
}
```

## Supported Grant Types

| on_type | Description |
|---------|-------------|
| DATABASE | Grant on a database |
| SCHEMA | Grant on a specific schema |
| ALL_SCHEMAS_IN_DATABASE | Grant on all schemas in a database |
| ALL_TABLES_IN_SCHEMA | Grant on all existing tables |
| ALL_VIEWS_IN_SCHEMA | Grant on all existing views |
| FUTURE_TABLES_IN_SCHEMA | Grant on future tables |
| FUTURE_VIEWS_IN_SCHEMA | Grant on future views |
| WAREHOUSE | Grant on a warehouse |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| role_name | Role to grant to | string | - | yes |
| privileges | Privileges list | list(string) | - | yes |
| on_type | Object type | string | - | yes |
| object_name | Object name | string | "" | conditional |
| database | Database name | string | "" | conditional |
| schema | Schema name | string | "" | conditional |
