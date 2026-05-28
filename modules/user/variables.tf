variable "name" {
  description = "Username in Snowflake"
  type        = string
}

variable "login_name" {
  description = "Login name (defaults to email)"
  type        = string
  default     = ""
}

variable "email" {
  description = "User email address"
  type        = string
}

variable "display_name" {
  description = "Display name"
  type        = string
  default     = ""
}

variable "first_name" {
  description = "First name"
  type        = string
  default     = ""
}

variable "last_name" {
  description = "Last name"
  type        = string
  default     = ""
}

variable "comment" {
  description = "Comment for the user"
  type        = string
  default     = ""
}

variable "initial_password" {
  description = "Initial password (user must change on first login)"
  type        = string
  sensitive   = true
}

variable "default_role" {
  description = "Default role for the user"
  type        = string
  default     = "PUBLIC"
}

variable "default_warehouse" {
  description = "Default warehouse for the user"
  type        = string
  default     = ""
}

variable "default_namespace" {
  description = "Default namespace (DATABASE.SCHEMA)"
  type        = string
  default     = ""
}

variable "disabled" {
  description = "Whether the user is disabled"
  type        = bool
  default     = false
}

variable "additional_roles" {
  description = "Additional roles to grant to the user"
  type        = list(string)
  default     = []
}
