terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.96"
    }
  }
}

resource "snowflake_role" "this" {
  name    = upper("${var.name}${var.environment_suffix}")
  comment = var.comment
}

# Role hierarchy - grant this role to parent roles
resource "snowflake_grant_account_role" "parent" {
  for_each  = toset(var.parent_roles)
  role_name = snowflake_role.this.name
  parent_role_name = upper(each.value)
}
