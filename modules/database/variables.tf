variable "name" {
  description = "Name of the database"
  type        = string
}

variable "comment" {
  description = "Comment for the database"
  type        = string
  default     = ""
}

variable "data_retention_time_in_days" {
  description = "Number of days for data retention (Time Travel)"
  type        = number
  default     = 1
}

variable "is_transient" {
  description = "Whether the database is transient"
  type        = bool
  default     = false
}

variable "environment_suffix" {
  description = "Environment suffix (e.g., _DEV, _PROD)"
  type        = string
  default     = ""
}
