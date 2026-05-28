variable "name" {
  description = "Sequence name"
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

variable "increment" {
  description = "Increment value"
  type        = number
  default     = 1
}

variable "ordering" {
  description = "Ordering (ORDER or NOORDER)"
  type        = string
  default     = "ORDER"
}
