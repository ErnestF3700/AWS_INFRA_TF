variable "name" {
  type = string
}

variable "assume_role_policy_json" {
  description = "Trust policy for the role(JSON string)"
  type        = string
}

variable "description" {
  type    = string
  default = "Managed by Terraform"
}

variable "max_session_duration" {
  type    = number
  default = 3600
}

variable "managed_policy_arns" {
  type        = list(string)
  default     = []
  description = "List of AWS managed or customer managed policy ARNs to attach"
}

variable "inline_policies" {
  description = <<EOT
    Map of inline policies: key = policy name, value = JSON policy document.
    EOT
  type        = map(string)
  default     = []
}

