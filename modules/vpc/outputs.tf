output "id" {
  value       = aws_vpc.this.id
  description = "ID of VPC"
}


output "cidr_block" {
    value = aws_vpc.this.cidr_block
    description = "CIDR block of VPC"
}