# Module: User

Creates a Snowflake user with initial password (must change on first login) and role assignments.

## Usage

```hcl
module "analyst_user" {
  source = "../../modules/user"

  name              = "JOHN_DOE"
  email             = "john.doe@company.com"
  first_name        = "John"
  last_name         = "Doe"
  initial_password  = var.generated_password  # Generated from salt + email
  default_role      = "ANALYST_DEV"
  default_warehouse = "ANALYTICS_WH_DEV"
  additional_roles  = ["READER_DEV"]
}
```

## Password Strategy

The initial password is generated using a deterministic formula:
- `SHA256(PASSWORD_SALT + email)[0:12] + "A1!"`
- User MUST change password on first login
- See docs/CONTEXT.md for full details

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Username | string | - | yes |
| email | Email address | string | - | yes |
| login_name | Login name | string | email | no |
| display_name | Display name | string | name | no |
| first_name | First name | string | "" | no |
| last_name | Last name | string | "" | no |
| comment | Comment | string | "" | no |
| initial_password | Initial password | string | - | yes |
| default_role | Default role | string | "PUBLIC" | no |
| default_warehouse | Default warehouse | string | "" | no |
| default_namespace | Default namespace | string | "" | no |
| disabled | Whether disabled | bool | false | no |
| additional_roles | Extra roles | list(string) | [] | no |

## Outputs

| Name | Description |
|------|-------------|
| name | The username |
| id | The ID of the user |
| login_name | The login name |
