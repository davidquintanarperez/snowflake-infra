# Module: Task

Creates a Snowflake task for scheduled SQL execution.

## Usage

```hcl
module "refresh_task" {
  source = "../../modules/task"

  name          = "REFRESH_METRICS"
  database      = "ANALYTICS_DEV"
  schema        = "ORCHESTRATION"
  warehouse     = "ANALYTICS_WH_DEV"
  schedule      = "USING CRON 0 */6 * * * America/New_York"
  sql_statement = "CALL ANALYTICS_DEV.ORCHESTRATION.SP_REFRESH_METRICS()"
  enabled       = true
  comment       = "Refresh metrics every 6 hours"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Task name | string | - | yes |
| database | Database | string | - | yes |
| schema | Schema | string | - | yes |
| warehouse | Warehouse | string | - | yes |
| schedule | Cron or interval | string | "" | no |
| sql_statement | SQL to execute | string | - | yes |
| enabled | Whether enabled | bool | false | no |
| after | Predecessor tasks | list(string) | [] | no |
| when_condition | WHEN condition | string | "" | no |

## Outputs

| Name | Description |
|------|-------------|
| name | The name of the task |
| id | The ID of the task |
