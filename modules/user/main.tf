terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.96"
    }
  }
}

resource "snowflake_user" "this" {
  name                 = upper(var.name)
  login_name           = var.login_name != "" ? var.login_name : var.email
  email                = var.email
  display_name         = var.display_name != "" ? var.display_name : var.name
  first_name           = var.first_name
  last_name            = var.last_name
  comment              = var.comment
  password             = var.initial_password
  must_change_password = true
  default_role         = var.default_role
  default_warehouse    = var.default_warehouse
  default_namespace    = var.default_namespace
  disabled             = var.disabled
}

# Grant default role to user
resource "snowflake_grant_account_role" "default_role" {
  count     = var.default_role != "" ? 1 : 0
  role_name = upper(var.default_role)
  user_name = snowflake_user.this.name
}

# Grant additional roles to user
resource "snowflake_grant_account_role" "additional_roles" {
  for_each  = toset(var.additional_roles)
  role_name = upper(each.value)
  user_name = snowflake_user.this.name
}
