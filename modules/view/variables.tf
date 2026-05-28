variable "database" {
  description = "Database name"
  type        = string
}

variable "schema" {
  description = "Schema name"
  type        = string
}

variable "name" {
  description = "View name"
  type        = string
}

variable "comment" {
  description = "Comment for the view"
  type        = string
  default     = ""
}

variable "is_secure" {
  description = "Whether the view is secure"
  type        = bool
  default     = false
}

variable "statement" {
  description = "SQL statement for the view"
  type        = string
}
