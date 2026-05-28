# Module: Stream

Creates a Snowflake stream for CDC (Change Data Capture).

## Usage

```hcl
module "events_stream" {
  source = "../../modules/stream"

  name        = "EVENTS_STREAM"
  database    = "ANALYTICS_DEV"
  schema      = "RAW"
  on_table    = "ANALYTICS_DEV.RAW.EVENTS"
  append_only = true
  comment     = "CDC stream on events table"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Stream name | string | - | yes |
| database | Database | string | - | yes |
| schema | Schema | string | - | yes |
| on_table | Table to stream | string | "" | conditional |
| on_view | View to stream | string | "" | conditional |
| append_only | Append-only mode | bool | false | no |
| show_initial_rows | Show initial rows | bool | false | no |

## Outputs

| Name | Description |
|------|-------------|
| name | The name of the stream |
| id | The ID of the stream |
