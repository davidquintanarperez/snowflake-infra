variable "name" {
  description = "Name of the role"
  type        = string
}

variable "comment" {
  description = "Comment for the role"
  type        = string
  default     = ""
}

variable "environment_suffix" {
  description = "Environment suffix (e.g., _DEV, _PROD)"
  type        = string
  default     = ""
}

variable "parent_roles" {
  description = "List of parent roles to grant this role to (role hierarchy)"
  type        = list(string)
  default     = []
}
