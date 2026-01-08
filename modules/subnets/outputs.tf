output "subnet_ids" {
    description = "Map of subnet IDs keyed by logical name"
    value   = {for k, s in aws_subnet.this : k => s.id}
}

output  "public_subnet_ids"{
    description = "List of IDs of public subnets"
    value = [
        for k, s in aws_subnet.this : s.id
        if var.subnets[k].public
    ]
}

output "private_subnet_ids"{
    description = "List of IDs of public subnets"
    value = [
        for k, s in aws_subnet.this: s.id
        if !var.subnets[k].public
    ]
}