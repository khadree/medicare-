
resource "aws_appsync_graphql_api" "medicare_api" {
  name                = "medicare-realtime-api"
  authentication_type = "AMAZON_COGNITO_USER_POOLS" # Secure for HIPAA-aligned apps
  
  user_pool_config {
    default_action = "ALLOW"
    user_pool_id   = var.user_pool_id
  }

  log_config {
    cloudwatch_logs_role_arn = var.logs_role_arn
    field_log_level          = "ERROR"
  }
}
