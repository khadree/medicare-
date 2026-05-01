output "key_arn" {
  value       = aws_kms_key.medicare_key.arn
  description = "The ARN of the KMS key for encryption"
}
