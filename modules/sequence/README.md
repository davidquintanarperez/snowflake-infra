# Module: Sequence

Creates a Snowflake sequence for generating unique IDs.

## Usage

```hcl
module "order_seq" {
  source = "../../modules/sequence"

  name      = "ORDER_ID_SEQ"
  database  = "DATA_ENG_DEV"
  schema    = "PUBLIC"
  increment = 1
  ordering  = "ORDER"
  comment   = "Sequence for order IDs"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Sequence name | string | - | yes |
| database | Database | string | - | yes |
| schema | Schema | string | - | yes |
| increment | Increment | number | 1 | no |
| ordering | ORDER or NOORDER | string | "ORDER" | no |

## Outputs

| Name | Description |
|------|-------------|
| name | The name of the sequence |
| id | The ID of the sequence |
