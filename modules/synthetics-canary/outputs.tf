output "id" {
  value       = aws_synthetics_canary.this.id
  description = "Canary ID."
}

output "state" {
  value       = aws_synthetics_canary.this.status[0].state
  description = "Canary state"
}