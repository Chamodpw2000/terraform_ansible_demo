output "key_name" {
  description = "The name of the generated AWS key pair."
  value       = aws_key_pair.generated_key.key_name
}
