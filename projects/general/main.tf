terraform {
  required_version = ">= 1.5.0"

  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.96"
    }
  }

  backend "gcs" {
    bucket = "empresa-terraform"
    prefix = "snowflake-infra/general"
  }
}

provider "snowflake" {
  account                = var.snowflake_account
  user                   = var.snowflake_user
  private_key_path       = var.snowflake_private_key_path
  role                   = "ACCOUNTADMIN"
}
