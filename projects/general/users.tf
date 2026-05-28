# =============================================================================
# USERS - General project users
# =============================================================================

# Password generation using salt + email hash
# Formula: SHA256(salt + email)[0:12] + "A1!"
# This ensures:
# - Deterministic (reproducible locally and in CI/CD)
# - Unique per user (uses email)
# - Meets complexity requirements (uppercase, number, special char)
# - Not stored anywhere in plain text
# - User must change on first login

locals {
  users = {
    "DAVID_GARCIA" = {
      email             = "david.garcia@empresa.com"
      first_name        = "David"
      last_name         = "Garcia"
      default_role      = "ADMIN${local.env_suffix}"
      default_warehouse = "ADMIN_WH${local.env_suffix}"
      additional_roles  = ["ENGINEER${local.env_suffix}"]
    }
    "ANA_MARTINEZ" = {
      email             = "ana.martinez@empresa.com"
      first_name        = "Ana"
      last_name         = "Martinez"
      default_role      = "ANALYST${local.env_suffix}"
      default_warehouse = "ANALYTICS_WH${local.env_suffix}"
      additional_roles  = []
    }
    "CARLOS_LOPEZ" = {
      email             = "carlos.lopez@empresa.com"
      first_name        = "Carlos"
      last_name         = "Lopez"
      default_role      = "ENGINEER${local.env_suffix}"
      default_warehouse = "ETL_WH${local.env_suffix}"
      additional_roles  = ["LOADER${local.env_suffix}"]
    }
    "MARIA_RODRIGUEZ" = {
      email             = "maria.rodriguez@empresa.com"
      first_name        = "Maria"
      last_name         = "Rodriguez"
      default_role      = "SCIENTIST${local.env_suffix}"
      default_warehouse = "ANALYTICS_WH${local.env_suffix}"
      additional_roles  = ["ANALYST${local.env_suffix}"]
    }
  }

  # Generate passwords: SHA256(salt + email) truncated + complexity suffix
  user_passwords = {
    for username, user in local.users :
    username => "${substr(sha256("${var.password_salt}${user.email}"), 0, 12)}A1!"
  }
}

module "users" {
  source   = "../../modules/user"
  for_each = local.users

  name              = each.key
  email             = each.value.email
  first_name        = each.value.first_name
  last_name         = each.value.last_name
  initial_password  = local.user_passwords[each.key]
  default_role      = each.value.default_role
  default_warehouse = each.value.default_warehouse
  additional_roles  = each.value.additional_roles

  depends_on = [
    module.role_admin,
    module.role_analyst,
    module.role_engineer,
    module.role_scientist,
    module.role_reader,
    module.role_loader,
    module.warehouse_admin,
    module.warehouse_analytics,
    module.warehouse_etl,
  ]
}
