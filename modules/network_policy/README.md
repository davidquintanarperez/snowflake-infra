# Module: Network Policy

Creates a Snowflake network policy for IP allowlisting/blocklisting.

## Usage

```hcl
module "office_policy" {
  source = "../../modules/network_policy"

  name            = "OFFICE_NETWORK_POLICY"
  allowed_ip_list = ["203.0.113.0/24", "198.51.100.0/24"]
  blocked_ip_list = []
  set_for_account = true
  comment         = "Allow only office IPs"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Policy name | string | - | yes |
| allowed_ip_list | Allowed IPs | list(string) | - | yes |
| blocked_ip_list | Blocked IPs | list(string) | [] | no |
| set_for_account | Apply to account | bool | false | no |

## Outputs

| Name | Description |
|------|-------------|
| name | The name of the policy |
| id | The ID of the policy |
