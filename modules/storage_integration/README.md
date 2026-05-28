# Module: Storage Integration

Creates a Snowflake storage integration for external stages (GCS, S3, Azure).

## Usage

```hcl
module "gcs_integration" {
  source = "../../modules/storage_integration"

  name                      = "GCS_INTEGRATION"
  storage_provider          = "GCS"
  storage_allowed_locations = ["gcs://my-bucket/raw/", "gcs://my-bucket/processed/"]
  comment                   = "Integration for GCS data lake"
}
```

## Post-Creation Steps (GCS)

After creating the integration, you need to:
1. Run `DESC INTEGRATION <name>` to get the `STORAGE_GCP_SERVICE_ACCOUNT`
2. Grant that service account access to your GCS bucket

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Integration name | string | - | yes |
| enabled | Whether enabled | bool | true | no |
| storage_provider | Provider (GCS, S3, AZURE) | string | "GCS" | no |
| storage_allowed_locations | Allowed locations | list(string) | - | yes |
| storage_blocked_locations | Blocked locations | list(string) | [] | no |

## Outputs

| Name | Description |
|------|-------------|
| name | The name of the integration |
| id | The ID of the integration |
| storage_gcp_service_account | GCP SA for bucket access |
