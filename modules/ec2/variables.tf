variable "instances" {
    type = map(object({
        ami = string
        instances_type = string
        subnet_id = string 
        security_group_ids = list(string)
        associate_public_ip = bool
        iam_instance_profile = optional(string)
        user_data = optional(string)
        root_block_device = optional(object({
            volume_size = number
            volume_type = string 
        }))
        tags = optional(map(string), {})
    }))
}

#32113
variable "base_tags" {
  type    = map(string)
  default = {}
}