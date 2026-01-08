variable "name" {
  type = string
}

variable "path" {
  type    = string
  default = "/"
}

variable "description" {
  type    = string
  default = "Managed by terraform"
}

variable "policy_json" {
  description = "IAM POLICY JSON doc."
  type        = string
}

variable "tags" {
  type    = map(string)
  default = []
}

