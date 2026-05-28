variable "database" {
  description = "Database name"
  type        = string
}

variable "schema" {
  description = "Schema name"
  type        = string
}

variable "name" {
  description = "Table name"
  type        = string
}

variable "comment" {
  description = "Comment for the table"
  type        = string
  default     = ""
}

variable "cluster_by" {
  description = "Cluster by expressions"
  type        = list(string)
  default     = []
}

variable "change_tracking" {
  description = "Enable change tracking"
  type        = bool
  default     = false
}

variable "columns" {
  description = "List of column definitions"
  type = list(object({
    name     = string
    type     = string
    nullable = optional(bool, true)
    comment  = optional(string, "")
  }))
}
