# Module: Stage

Creates a Snowflake stage (internal or external).

## Usage

```hcl
module "gcs_stage" {
  source = "../../modules/stage"

  name                = "GCS_RAW_STAGE"
  database            = "ANALYTICS_DEV"
  schema              = "RAW"
  url                 = "gcs://my-bucket/raw/"
  storage_integration = "GCS_INTEGRATION"
  comment             = "External stage for raw data from GCS"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Stage name | string | - | yes |
| database | Database | string | - | yes |
| schema | Schema | string | - | yes |
| comment | Comment | string | "" | no |
| url | External URL | string | "" | no |
| storage_integration | Integration name | string | "" | no |
| credentials | Credentials | string | "" | no |
| encryption | Encryption | string | "" | no |
| file_format | File format | string | "" | no |

## Outputs

| Name | Description |
|------|-------------|
| name | The name of the stage |
| id | The ID of the stage |
