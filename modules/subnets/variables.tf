variable "vpc_id" {
    type = "string"
    description = " VPC ID where subnets will be created"
}

variable "subnets" {
    description = <<EOT
 MAP of subnets to create. Key = logical name

 Example:
 subnets = {
    public_a = {
        cidr_block  ="10.0.1.0/24"
        availability_zone = "eu-central-1a"
        public = true
        tags = { Tier = "public"}
    }
    private_a = {
        cidr_block  = "10.0.11.0/24"
        availability_zone = "eu-central-1a"
        public  =false
        tags = {Tier = "private"}
    }
 }
 EOT

 type = map(object({
    cidr_block = string
    availability_zone = string
    public = bool
    tags = 
 }))
}

variable "base_tags"{
    type    =map(string)
    default =    {}
    description = "base tags applied to all subnets"
}