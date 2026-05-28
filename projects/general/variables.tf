variable "snowflake_account" {
  description = "Snowflake account identifier (org-account)"
  type        = string
}

variable "snowflake_user" {
  description = "Snowflake user for Terraform"
  type        = string
}

variable "snowflake_private_key_path" {
  description = "Path to Snowflake RSA private key"
  type        = string
  default     = ""
}

variable "snowflake_private_key" {
  description = "Snowflake RSA private key content (for CI/CD)"
  type        = string
  sensitive   = true
  default     = ""
}

variable "environment" {
  description = "Environment (dev or prod)"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "Environment must be 'dev' or 'prod'."
  }
}

variable "password_salt" {
  description = "Salt for generating initial user passwords"
  type        = string
  sensitive   = true
}

locals {
  env_suffix = upper("_${var.environment}")
}
