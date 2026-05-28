variable "name" {
  description = "Alert name"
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
  description = "Warehouse for alert execution"
  type        = string
}

variable "enabled" {
  description = "Whether the alert is enabled"
  type        = bool
  default     = false
}

variable "schedule_interval" {
  description = "Schedule interval in minutes"
  type        = number
  default     = 60
}

variable "condition" {
  description = "SQL condition that triggers the alert"
  type        = string
}

variable "action" {
  description = "SQL action to execute when alert triggers"
  type        = string
}
