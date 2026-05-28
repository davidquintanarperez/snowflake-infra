# Module: Function

Creates a Snowflake UDF (User-Defined Function).

## Usage

```hcl
module "mask_email" {
  source = "../../modules/function"

  name        = "MASK_EMAIL"
  database    = "DATA_ENG_DEV"
  schema      = "UTILS"
  language    = "SQL"
  return_type = "VARCHAR"
  is_secure   = true
  arguments   = [
    { name = "EMAIL", type = "VARCHAR" }
  ]
  statement = "CONCAT(LEFT(EMAIL, 2), '***@', SPLIT_PART(EMAIL, '@', 2))"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Function name | string | - | yes |
| database | Database | string | - | yes |
| schema | Schema | string | - | yes |
| language | Language | string | "SQL" | no |
| return_type | Return type | string | - | yes |
| is_secure | Whether secure | bool | false | no |
| arguments | Arguments | list(object) | [] | no |
| statement | Function body | string | - | yes |

## Outputs

| Name | Description |
|------|-------------|
| name | The name of the function |
| id | The ID of the function |
