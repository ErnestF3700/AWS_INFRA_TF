variable "name" {
    type = string
    description = "Nameof the Canary"
}

variable "artifact_s3_location" {
    type = string
    description = "s3 bucket location for canary artifacts, e.g. s3://bucket-name/canaries"
}


variable "execution_role_arn" {
    type = string 
    description = "IAM role ARN used by the canary"
}


variable "runtime_version" {
    type = string
    default = "syn-nodejs-puppeteer-6.2"
}


variable "schedule_expression" {
    type = string
    default = "rate(5 minutes)"
}

variable "start_canary" {
    type = bool
    default = true 
}

variable "vpc_config" {
    type = object{[
        subnet_ids  = list(string)
        security_group_ids = list(string)
    ]}
    default = null 
}

variable "script_handler"{
    type = string
    default = "pageLoadBlueprint.handler"
}

variable "script_code" {
    type = string 
    description = "Inline Canary source code (string)."
}

variable "tags" {
  type    = map(string)
  default = {}
}