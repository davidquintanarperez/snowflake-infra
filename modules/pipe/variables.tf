variable "name" {
  description = "Pipe name"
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

variable "copy_statement" {
  description = "COPY INTO statement for the pipe"
  type        = string
}

variable "auto_ingest" {
  description = "Whether to enable auto-ingest"
  type        = bool
  default     = false
}

variable "integration" {
  description = "Notification integration name (required for auto_ingest with GCS)"
  type        = string
  default     = ""
}
