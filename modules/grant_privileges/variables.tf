variable "role_name" {
  description = "Role to grant privileges to"
  type        = string
}

variable "privileges" {
  description = "List of privileges to grant"
  type        = list(string)
}

variable "on_type" {
  description = "Type of object to grant on (DATABASE, SCHEMA, ALL_SCHEMAS_IN_DATABASE, ALL_TABLES_IN_SCHEMA, ALL_VIEWS_IN_SCHEMA, FUTURE_TABLES_IN_SCHEMA, FUTURE_VIEWS_IN_SCHEMA, WAREHOUSE)"
  type        = string

  validation {
    condition = contains([
      "DATABASE",
      "SCHEMA",
      "ALL_SCHEMAS_IN_DATABASE",
      "ALL_TABLES_IN_SCHEMA",
      "ALL_VIEWS_IN_SCHEMA",
      "FUTURE_TABLES_IN_SCHEMA",
      "FUTURE_VIEWS_IN_SCHEMA",
      "WAREHOUSE"
    ], var.on_type)
    error_message = "on_type must be one of: DATABASE, SCHEMA, ALL_SCHEMAS_IN_DATABASE, ALL_TABLES_IN_SCHEMA, ALL_VIEWS_IN_SCHEMA, FUTURE_TABLES_IN_SCHEMA, FUTURE_VIEWS_IN_SCHEMA, WAREHOUSE"
  }
}

variable "object_name" {
  description = "Name of the object (database, schema, or warehouse name)"
  type        = string
  default     = ""
}

variable "database" {
  description = "Database name (required for schema-level grants)"
  type        = string
  default     = ""
}

variable "schema" {
  description = "Schema name (required for table/view-level grants)"
  type        = string
  default     = ""
}
