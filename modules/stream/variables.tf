variable "name" {
  description = "Stream name"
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

variable "on_table" {
  description = "Fully qualified table name to stream (DATABASE.SCHEMA.TABLE)"
  type        = string
  default     = ""
}

variable "on_view" {
  description = "Fully qualified view name to stream"
  type        = string
  default     = ""
}

variable "append_only" {
  description = "Whether append-only mode"
  type        = bool
  default     = false
}

variable "show_initial_rows" {
  description = "Whether to show initial rows"
  type        = bool
  default     = false
}
