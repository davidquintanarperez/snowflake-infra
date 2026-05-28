variable "name" {
  description = "Warehouse name"
  type        = string
}

variable "comment" {
  description = "Comment for the warehouse"
  type        = string
  default     = ""
}

variable "warehouse_size" {
  description = "Size of the warehouse (XSMALL, SMALL, MEDIUM, LARGE, XLARGE, XXLARGE, XXXLARGE, X4LARGE)"
  type        = string
  default     = "XSMALL"
}

variable "auto_suspend" {
  description = "Seconds of inactivity before auto-suspend"
  type        = number
  default     = 300
}

variable "auto_resume" {
  description = "Whether to auto-resume"
  type        = bool
  default     = true
}

variable "initially_suspended" {
  description = "Whether initially suspended"
  type        = bool
  default     = true
}

variable "min_cluster_count" {
  description = "Minimum cluster count (multi-cluster)"
  type        = number
  default     = 1
}

variable "max_cluster_count" {
  description = "Maximum cluster count (multi-cluster)"
  type        = number
  default     = 1
}

variable "scaling_policy" {
  description = "Scaling policy (STANDARD or ECONOMY)"
  type        = string
  default     = "STANDARD"
}

variable "warehouse_type" {
  description = "Warehouse type (STANDARD or SNOWPARK-OPTIMIZED)"
  type        = string
  default     = "STANDARD"
}

variable "max_concurrency_level" {
  description = "Max concurrency level"
  type        = number
  default     = 8
}

variable "statement_queued_timeout_in_seconds" {
  description = "Timeout for queued statements"
  type        = number
  default     = 0
}

variable "statement_timeout_in_seconds" {
  description = "Timeout for running statements"
  type        = number
  default     = 172800
}

variable "environment_suffix" {
  description = "Environment suffix (e.g., _DEV, _PROD)"
  type        = string
  default     = ""
}
