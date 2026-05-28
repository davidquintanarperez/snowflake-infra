# =============================================================================
# NETWORK POLICIES - IP restrictions
# =============================================================================

module "network_policy_office" {
  source = "../../modules/network_policy"

  name = "OFFICE_POLICY"
  allowed_ip_list = [
    "0.0.0.0/0" # TODO: Replace with actual office IPs
  ]
  set_for_account = false
  comment         = "Network policy for office access - update with real IPs"
}
