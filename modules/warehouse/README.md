# Module: Warehouse

Creates a Snowflake warehouse with full configuration options.

## Usage

```hcl
module "analytics_wh" {
  source = "../../modules/warehouse"

  name                = "ANALYTICS_WH"
  comment             = "Warehouse for analytics workloads"
  warehouse_size      = "SMALL"
  auto_suspend        = 300
  auto_resume         = true
  initially_suspended = true
  environment_suffix  = "_DEV"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Warehouse name | string | - | yes |
| comment | Comment | string | "" | no |
| warehouse_size | Size | string | "XSMALL" | no |
| auto_suspend | Auto-suspend seconds | number | 300 | no |
| auto_resume | Auto-resume | bool | true | no |
| initially_suspended | Start suspended | bool | true | no |
| min_cluster_count | Min clusters | number | 1 | no |
| max_cluster_count | Max clusters | number | 1 | no |
| scaling_policy | Scaling policy | string | "STANDARD" | no |
| warehouse_type | Warehouse type | string | "STANDARD" | no |
| environment_suffix | Suffix | string | "" | no |

## Outputs

| Name | Description |
|------|-------------|
| name | The name of the warehouse |
| id | The ID of the warehouse |
