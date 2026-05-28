# Module: Procedure

Creates a Snowflake stored procedure.

## Usage

```hcl
module "refresh_proc" {
  source = "../../modules/procedure"

  name        = "SP_REFRESH_METRICS"
  database    = "DATA_ENG_DEV"
  schema      = "PROCEDURES"
  language    = "SQL"
  return_type = "VARCHAR"
  execute_as  = "OWNER"
  arguments   = [
    { name = "TARGET_DATE", type = "DATE" }
  ]
  statement = <<-EOT
    BEGIN
      INSERT INTO DATA_ENG_DEV.ANALYTICS.METRICS
      SELECT * FROM DATA_ENG_DEV.RAW.EVENTS WHERE event_date = TARGET_DATE;
      RETURN 'SUCCESS';
    END;
  EOT
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Procedure name | string | - | yes |
| database | Database | string | - | yes |
| schema | Schema | string | - | yes |
| language | Language | string | "SQL" | no |
| return_type | Return type | string | "VARCHAR" | no |
| execute_as | Execution context | string | "OWNER" | no |
| arguments | Arguments list | list(object) | [] | no |
| statement | Procedure body | string | - | yes |

## Outputs

| Name | Description |
|------|-------------|
| name | The name of the procedure |
| id | The ID of the procedure |
