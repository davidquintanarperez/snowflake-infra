terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.96"
    }
  }
}

# Grant privileges on database
resource "snowflake_grant_privileges_to_account_role" "database" {
  count             = var.on_type == "DATABASE" ? 1 : 0
  account_role_name = upper(var.role_name)
  privileges        = var.privileges

  on_account_object {
    object_type = "DATABASE"
    object_name = upper(var.object_name)
  }
}

# Grant privileges on schema
resource "snowflake_grant_privileges_to_account_role" "schema" {
  count             = var.on_type == "SCHEMA" ? 1 : 0
  account_role_name = upper(var.role_name)
  privileges        = var.privileges

  on_schema {
    schema_name = "\"${upper(var.database)}\".\"${upper(var.object_name)}\""
  }
}

# Grant privileges on all schemas in database
resource "snowflake_grant_privileges_to_account_role" "all_schemas" {
  count             = var.on_type == "ALL_SCHEMAS_IN_DATABASE" ? 1 : 0
  account_role_name = upper(var.role_name)
  privileges        = var.privileges

  on_schema {
    all_schemas_in_database = upper(var.database)
  }
}

# Grant privileges on all tables in schema
resource "snowflake_grant_privileges_to_account_role" "all_tables" {
  count             = var.on_type == "ALL_TABLES_IN_SCHEMA" ? 1 : 0
  account_role_name = upper(var.role_name)
  privileges        = var.privileges

  on_schema_object {
    all {
      object_type_plural = "TABLES"
      in_schema          = "\"${upper(var.database)}\".\"${upper(var.schema)}\""
    }
  }
}

# Grant privileges on all views in schema
resource "snowflake_grant_privileges_to_account_role" "all_views" {
  count             = var.on_type == "ALL_VIEWS_IN_SCHEMA" ? 1 : 0
  account_role_name = upper(var.role_name)
  privileges        = var.privileges

  on_schema_object {
    all {
      object_type_plural = "VIEWS"
      in_schema          = "\"${upper(var.database)}\".\"${upper(var.schema)}\""
    }
  }
}

# Grant privileges on future tables in schema
resource "snowflake_grant_privileges_to_account_role" "future_tables" {
  count             = var.on_type == "FUTURE_TABLES_IN_SCHEMA" ? 1 : 0
  account_role_name = upper(var.role_name)
  privileges        = var.privileges

  on_schema_object {
    future {
      object_type_plural = "TABLES"
      in_schema          = "\"${upper(var.database)}\".\"${upper(var.schema)}\""
    }
  }
}

# Grant privileges on future views in schema
resource "snowflake_grant_privileges_to_account_role" "future_views" {
  count             = var.on_type == "FUTURE_VIEWS_IN_SCHEMA" ? 1 : 0
  account_role_name = upper(var.role_name)
  privileges        = var.privileges

  on_schema_object {
    future {
      object_type_plural = "VIEWS"
      in_schema          = "\"${upper(var.database)}\".\"${upper(var.schema)}\""
    }
  }
}

# Grant privileges on warehouse
resource "snowflake_grant_privileges_to_account_role" "warehouse" {
  count             = var.on_type == "WAREHOUSE" ? 1 : 0
  account_role_name = upper(var.role_name)
  privileges        = var.privileges

  on_account_object {
    object_type = "WAREHOUSE"
    object_name = upper(var.object_name)
  }
}
