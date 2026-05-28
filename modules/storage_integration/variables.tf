variable "name" {
  description = "Storage integration name"
  type        = string
}

variable "enabled" {
  description = "Whether the integration is enabled"
  type        = bool
  default     = true
}

variable "comment" {
  description = "Comment"
  type        = string
  default     = ""
}

variable "storage_provider" {
  description = "Storage provider (GCS, S3, AZURE)"
  type        = string
  default     = "GCS"
}

variable "storage_allowed_locations" {
  description = "List of allowed storage locations"
  type        = list(string)
}

variable "storage_blocked_locations" {
  description = "List of blocked storage locations"
  type        = list(string)
  default     = []
}
