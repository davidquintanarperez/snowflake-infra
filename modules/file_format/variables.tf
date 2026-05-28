variable "name" {
  description = "File format name"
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

variable "format_type" {
  description = "Format type (CSV, JSON, AVRO, ORC, PARQUET, XML)"
  type        = string
  default     = "CSV"
}

variable "compression" {
  description = "Compression type"
  type        = string
  default     = "AUTO"
}

variable "record_delimiter" {
  description = "Record delimiter"
  type        = string
  default     = "\\n"
}

variable "field_delimiter" {
  description = "Field delimiter"
  type        = string
  default     = ","
}

variable "skip_header" {
  description = "Number of header lines to skip"
  type        = number
  default     = 0
}

variable "null_if" {
  description = "Strings to interpret as NULL"
  type        = list(string)
  default     = ["\\\\N", "NULL", ""]
}

variable "empty_field_as_null" {
  description = "Whether empty fields are NULL"
  type        = bool
  default     = true
}

variable "strip_outer_array" {
  description = "Strip outer array (JSON)"
  type        = bool
  default     = false
}

variable "strip_null_values" {
  description = "Strip null values (JSON)"
  type        = bool
  default     = false
}

variable "ignore_utf8_errors" {
  description = "Ignore UTF-8 errors"
  type        = bool
  default     = false
}
