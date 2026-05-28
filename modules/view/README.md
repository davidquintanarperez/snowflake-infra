# Module: View

Creates a Snowflake view (standard or secure).

## Usage

```hcl
module "my_view" {
  source = "../../modules/view"

  database  = "ANALYTICS_DEV"
  schema    = "PRESENTATION"
  name      = "V_DAILY_METRICS"
  comment   = "Daily metrics aggregation"
  is_secure = true
  statement = "SELECT date, SUM(amount) as total FROM RAW.TRANSACTIONS GROUP BY date"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| database | Database name | string | - | yes |
| schema | Schema name | string | - | yes |
| name | View name | string | - | yes |
| comment | Comment | string | "" | no |
| is_secure | Whether secure | bool | false | no |
| statement | SQL statement | string | - | yes |

## Outputs

| Name | Description |
|------|-------------|
| name | The name of the view |
| id | The ID of the view |
