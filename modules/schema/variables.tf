variable "database" {
  description = "Database where the schema will be created"
  type        = string
}

variable "name" {
  description = "Name of the schema"
  type        = string
}

variable "comment" {
  description = "Comment for the schema"
  type        = string
  default     = ""
}

variable "is_transient" {
  description = "Whether the schema is transient"
  type        = bool
  default     = false
}

variable "is_managed" {
  description = "Whether the schema is managed access"
  type        = bool
  default     = false
}

variable "data_retention_days" {
  description = "Number of days for data retention"
  type        = number
  default     = 1
}
