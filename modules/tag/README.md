# Module: Tag

Creates a Snowflake tag for data governance and classification.

## Usage

```hcl
module "pii_tag" {
  source = "../../modules/tag"

  name           = "PII_CLASSIFICATION"
  database       = "DATA_ENG_DEV"
  schema         = "GOVERNANCE"
  allowed_values = ["EMAIL", "PHONE", "SSN", "ADDRESS", "NAME"]
  comment        = "PII classification tag"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Tag name | string | - | yes |
| database | Database | string | - | yes |
| schema | Schema | string | - | yes |
| allowed_values | Allowed values | list(string) | [] | no |
| comment | Comment | string | "" | no |

## Outputs

| Name | Description |
|------|-------------|
| name | The name of the tag |
| id | The ID of the tag |
