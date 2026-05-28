# =============================================================================
# ROLES - General project roles
# =============================================================================

module "role_admin" {
  source = "../../modules/role"

  name               = "ADMIN"
  comment            = "Administrative role for managing Snowflake resources"
  environment_suffix = local.env_suffix
  parent_roles       = ["SYSADMIN"]
}

module "role_analyst" {
  source = "../../modules/role"

  name               = "ANALYST"
  comment            = "Role for data analysts - read access to presentation layer"
  environment_suffix = local.env_suffix
  parent_roles       = ["SYSADMIN"]
}

module "role_engineer" {
  source = "../../modules/role"

  name               = "ENGINEER"
  comment            = "Role for data engineers - read/write access to all layers"
  environment_suffix = local.env_suffix
  parent_roles       = ["SYSADMIN"]
}

module "role_scientist" {
  source = "../../modules/role"

  name               = "SCIENTIST"
  comment            = "Role for data scientists - read access + ML capabilities"
  environment_suffix = local.env_suffix
  parent_roles       = ["SYSADMIN"]
}

module "role_reader" {
  source = "../../modules/role"

  name               = "READER"
  comment            = "Read-only role for external consumers"
  environment_suffix = local.env_suffix
  parent_roles       = ["SYSADMIN"]
}

module "role_loader" {
  source = "../../modules/role"

  name               = "LOADER"
  comment            = "Role for data loading services"
  environment_suffix = local.env_suffix
  parent_roles       = ["SYSADMIN"]
}
