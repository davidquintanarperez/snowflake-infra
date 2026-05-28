variable "name" {
  description = "Stage name"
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

variable "url" {
  description = "URL for external stage (e.g., gcs://bucket/path)"
  type        = string
  default     = ""
}

variable "storage_integration" {
  description = "Storage integration name for external stage"
  type        = string
  default     = ""
}

variable "credentials" {
  description = "Credentials for the stage"
  type        = string
  default     = ""
}

variable "encryption" {
  description = "Encryption settings"
  type        = string
  default     = ""
}

variable "file_format" {
  description = "File format for the stage"
  type        = string
  default     = ""
}
