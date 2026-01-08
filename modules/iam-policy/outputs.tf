output "arn" {
  value       = aws_aim_policy.this.arn
  description = "ARN of the IAM policy"
}

output "id" {
  value       = aws_aim_policy.this.id
  description = "ID of the IAM policy"
}