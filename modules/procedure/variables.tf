variable "name" {
  description = "Procedure name"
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
  default     = "VARCHAR"
}

variable "execute_as" {
  description = "Execute as (CALLER or OWNER)"
  type        = string
  default     = "OWNER"
}

variable "null_input_behavior" {
  description = "Behavior on null input (CALLED ON NULL INPUT, RETURNS NULL ON NULL INPUT, STRICT)"
  type        = string
  default     = "CALLED ON NULL INPUT"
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
  description = "Procedure body/statement"
  type        = string
}
