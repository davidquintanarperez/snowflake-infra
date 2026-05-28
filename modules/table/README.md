# Module: Table

Creates a Snowflake table with dynamic column definitions.

## Usage

```hcl
module "my_table" {
  source = "../../modules/table"

  database   = "ANALYTICS_DEV"
  schema     = "RAW"
  name       = "EVENTS"
  comment    = "Raw events table"
  cluster_by = ["EVENT_DATE"]
  change_tracking = true

  columns = [
    { name = "ID", type = "NUMBER(38,0)", nullable = false },
    { name = "EVENT_DATE", type = "TIMESTAMP_NTZ" },
    { name = "PAYLOAD", type = "VARIANT" }
  ]
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| database | Database name | string | - | yes |
| schema | Schema name | string | - | yes |
| name | Table name | string | - | yes |
| comment | Comment | string | "" | no |
| cluster_by | Cluster expressions | list(string) | [] | no |
| change_tracking | Enable change tracking | bool | false | no |
| columns | Column definitions | list(object) | - | yes |

## Outputs

| Name | Description |
|------|-------------|
| name | The name of the table |
| id | The ID of the table |
| qualified_name | Fully qualified name |
