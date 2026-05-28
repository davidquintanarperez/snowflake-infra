# Module: Pipe

Creates a Snowflake pipe for continuous data loading.

## Usage

```hcl
module "events_pipe" {
  source = "../../modules/pipe"

  name           = "EVENTS_PIPE"
  database       = "DATA_ENG_DEV"
  schema         = "INGESTION"
  auto_ingest    = true
  integration    = "GCS_NOTIFICATION"
  copy_statement = "COPY INTO DATA_ENG_DEV.INGESTION.RAW_EVENTS FROM @DATA_ENG_DEV.INGESTION.GCS_STAGE FILE_FORMAT = (TYPE = 'JSON')"
  comment        = "Auto-ingest pipe for events"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Pipe name | string | - | yes |
| database | Database | string | - | yes |
| schema | Schema | string | - | yes |
| comment | Comment | string | "" | no |
| copy_statement | COPY INTO statement | string | - | yes |
| auto_ingest | Enable auto-ingest | bool | false | no |
| integration | Notification integration | string | "" | no |

## Outputs

| Name | Description |
|------|-------------|
| name | The name of the pipe |
| id | The ID of the pipe |
| notification_channel | Notification channel |
