output "id" {
  description = "ID of VPC"
  value       = aws_vpc.this.id
}

output "cidr_block" {
  description = "CIDR block of VPC"
  value       = aws_vpc.this.cidr_block
}
