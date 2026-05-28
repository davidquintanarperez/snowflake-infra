# Module: File Format

Creates a Snowflake file format for data loading.

## Usage

```hcl
module "csv_format" {
  source = "../../modules/file_format"

  name            = "CSV_STANDARD"
  database        = "ANALYTICS_DEV"
  schema          = "RAW"
  format_type     = "CSV"
  field_delimiter = ","
  skip_header     = 1
  comment         = "Standard CSV format"
}

module "json_format" {
  source = "../../modules/file_format"

  name              = "JSON_STANDARD"
  database          = "ANALYTICS_DEV"
  schema            = "RAW"
  format_type       = "JSON"
  strip_outer_array = true
  strip_null_values = true
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Format name | string | - | yes |
| database | Database | string | - | yes |
| schema | Schema | string | - | yes |
| format_type | Type (CSV, JSON, etc.) | string | "CSV" | no |
| compression | Compression | string | "AUTO" | no |
| field_delimiter | Field delimiter | string | "," | no |
| skip_header | Header lines to skip | number | 0 | no |
| strip_outer_array | Strip outer array | bool | false | no |

## Outputs

| Name | Description |
|------|-------------|
| name | The name of the file format |
| id | The ID of the file format |
