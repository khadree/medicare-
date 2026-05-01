variable "user_pool_id" {
  type        = string
  description = "Cognito User Pool ID for authentication"
}

variable "logs_role_arn" {
  type        = string
  description = "CloudWatch logs IAM role ARN"
}
