variable "name" {
  description = "Task name"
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

variable "warehouse" {
  description = "Warehouse to use for the task"
  type        = string
}

variable "schedule" {
  description = "Schedule (e.g., 'USING CRON 0 * * * * America/New_York' or '5 MINUTE')"
  type        = string
  default     = ""
}

variable "sql_statement" {
  description = "SQL statement to execute"
  type        = string
}

variable "enabled" {
  description = "Whether the task is enabled"
  type        = bool
  default     = false
}

variable "after" {
  description = "List of predecessor tasks"
  type        = list(string)
  default     = []
}

variable "when_condition" {
  description = "WHEN condition for the task"
  type        = string
  default     = ""
}
