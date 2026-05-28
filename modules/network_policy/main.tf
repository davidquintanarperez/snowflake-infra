terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.96"
    }
  }
}

resource "snowflake_network_policy" "this" {
  name            = upper(var.name)
  comment         = var.comment
  allowed_ip_list = var.allowed_ip_list
  blocked_ip_list = var.blocked_ip_list
}

# Optionally attach to account
resource "snowflake_network_policy_attachment" "this" {
  count              = var.set_for_account ? 1 : 0
  network_policy_name = snowflake_network_policy.this.name
  set_for_account     = true
}
