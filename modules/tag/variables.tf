variable "name" {
  description = "Tag name"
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

variable "allowed_values" {
  description = "List of allowed values for the tag"
  type        = list(string)
  default     = []
}
