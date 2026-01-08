variable "provider_url" {
  type        = string
  default     = "https://token.actions.githubusercontent.com"
  description = "OIDC provider URL for GitHub Actions"
}

variable "client_id_list" {
  type    = list(string)
  default = ["sts.amazonaws.com"]
}

variable "thumbprint_list" {
  type        = list(string)
  description = "thumbprintnlist for OIDC provider. Check AWS docs for current value"
}

variable "role_name" {
  type = string
}

variable "repositories" {
  description = <<EOT
    List of allowed repositories in format "owner/repo".
    Example: [myorg/myrepo""]\
    EOT
  type        = string
}

variable "audience" {
  description = "OIDC audience allowed in condition (usually sts.amazon.com)"
  type        = list(string)
  default     = ["sts.amazon.com"]
}

variable "managed_policy_arns" {
  description = "Policies to attach to the role."
  type        = list(string)
  default     = []
}

variable "tags" {
  type    = map(string)
  default = []
}