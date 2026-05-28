variable "name" {
  description = "Function name"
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

variable "language" {
  description = "Language (SQL, JAVASCRIPT, PYTHON, JAVA, SCALA)"
  type        = string
  default     = "SQL"
}

variable "return_type" {
  description = "Return type"
  type        = string
}

variable "null_input_behavior" {
  description = "Behavior on null input"
  type        = string
  default     = "CALLED ON NULL INPUT"
}

variable "return_behavior" {
  description = "Return behavior (VOLATILE or IMMUTABLE)"
  type        = string
  default     = "VOLATILE"
}

variable "is_secure" {
  description = "Whether the function is secure"
  type        = bool
  default     = false
}

variable "arguments" {
  description = "List of arguments"
  type = list(object({
    name = string
    type = string
  }))
  default = []
}

variable "statement" {
  description = "Function body/statement"
  type        = string
}
