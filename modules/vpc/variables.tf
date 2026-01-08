variable "name" {
  type        = string
  default     = ""
  description = "logical name of the VPC"
}

variable "cidr_block" {
  type        = string
  description = "CIDR block for the VPC"
}

variable "enable_dns_support" {
  type    = bool
  default = true
}

variable "enable_dns_hostnames" {
  type    = bool
  default = true
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "tags for VPC"
}
