variable "name" {
  description = "Network policy name"
  type        = string
}

variable "comment" {
  description = "Comment"
  type        = string
  default     = ""
}

variable "allowed_ip_list" {
  description = "List of allowed IP addresses/ranges"
  type        = list(string)
}

variable "blocked_ip_list" {
  description = "List of blocked IP addresses/ranges"
  type        = list(string)
  default     = []
}

variable "set_for_account" {
  description = "Whether to set this policy for the entire account"
  type        = bool
  default     = false
}
