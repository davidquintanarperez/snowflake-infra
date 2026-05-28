# Module: Alert

Creates a Snowflake alert for monitoring and notifications.

## Usage

```hcl
module "failed_tasks_alert" {
  source = "../../modules/alert"

  name              = "FAILED_TASKS_ALERT"
  database          = "DATA_ENG_DEV"
  schema            = "MONITORING"
  warehouse         = "ADMIN_WH_DEV"
  schedule_interval = 30
  enabled           = true
  condition         = "SELECT COUNT(*) FROM TABLE(INFORMATION_SCHEMA.TASK_HISTORY()) WHERE STATE = 'FAILED' AND SCHEDULED_TIME > DATEADD('HOUR', -1, CURRENT_TIMESTAMP())"
  action            = "CALL DATA_ENG_DEV.MONITORING.SP_NOTIFY_FAILURES()"
  comment           = "Alert on failed tasks in last hour"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Alert name | string | - | yes |
| database | Database | string | - | yes |
| schema | Schema | string | - | yes |
| warehouse | Warehouse | string | - | yes |
| schedule_interval | Interval (minutes) | number | 60 | no |
| enabled | Whether enabled | bool | false | no |
| condition | SQL condition | string | - | yes |
| action | SQL action | string | - | yes |

## Outputs

| Name | Description |
|------|-------------|
| name | The name of the alert |
| id | The ID of the alert |
