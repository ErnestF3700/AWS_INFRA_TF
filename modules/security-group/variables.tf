variable "name" {
  type = string
}

variable "description" {
  type    = string
  default = "Managed by terraform"
}

variable "vpc" {
  type = string
}

variable "ingress_rules" {
  description = <<EOT
List of ingress rules.

Example:
ingress_rules = [
{
form _port = 22
to_port = 22
protocol = "tcp"
cidr_blocks = ["0.0.0.0/0"]
description = "SSH"
 }
]
EOT

  type = list(object({
    from_port        = number
    to_port          = number
    protocol         = string
    cidr_blocks      = optional(list(string), [])
    ipv6_cidr_blocks = optional(list(string), [])
    security_groups  = optional(list(string), [])
    description      = optional(string, null)
  }))
  default = []
}

variable "egress_rules" {
  description = "List of egress rules (same as ingress)"
  type = list(object({
    from_port        = number
    to_port          = number
    protocol         = string
    cidr_blocks      = optional(list(string), [])
    ipv6_cidr_blocks = optional(list(string), [])
    security_groups  = optional(list(string), [])
    description      = optional(string, null)
  }))
  default = [
    {
      from_port        = 0
      to_port          = 0
      protocol         = "-1"
      cidr_blocks      = ["0.0.0.0/0"]
      ipv6_cidr_blocks = []
      security_groups  = []
      description      = "all outbound"
    }
  ]
}

variable "tags" {
  type    = map(string)
  default = []
}