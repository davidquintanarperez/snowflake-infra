variable "name" {
  description = "Row access policy name"
  type        = string
}

variable "database" {
  description = "Database name"
  type        = string
}

variable "schema" {
  description = "Schema name"
  type        = string
}

variable "comment" {
  description = "Comment"
  type        = string
  default     = ""
}

variable "signature" {
  description = "Signature map (column_name = type)"
  type        = map(string)
}

variable "row_access_expression" {
  description = "SQL expression for row access"
  type        = string
}
