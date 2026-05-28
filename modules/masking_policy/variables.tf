variable "name" {
  description = "Masking policy name"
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

variable "value_column_name" {
  description = "Name of the value column in signature"
  type        = string
  default     = "val"
}

variable "value_column_type" {
  description = "Type of the value column in signature"
  type        = string
  default     = "VARCHAR"
}

variable "masking_expression" {
  description = "SQL expression for masking"
  type        = string
}

variable "return_data_type" {
  description = "Return data type"
  type        = string
  default     = "VARCHAR"
}
