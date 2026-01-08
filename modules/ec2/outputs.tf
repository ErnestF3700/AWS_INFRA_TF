output "instance_ids" {
  value       = { for k, i in aws_instance.this : k => i.id }
  description = "Map of isntance IDs keyed by logical nmae."
}

output "public_ips" {
  value       = { for k, i in aws_instance.this : k => i.public_ip }
  description = "Map of public IPs keyed by logical name (may be null)"
}

output "private_ips" {
  value       = { for k, i in aws_instance.this : k => i.private_ip }
  description = "Map of private IPs keyed by logical name."
}