
resource "aws_backup_vault" "medicare_vault" {
  name        = "medicare-backup-vault"
  kms_key_arn = var.kms_key_arn
}

resource "aws_backup_plan" "medicare_plan" {
  name = "medicare-daily-backup"

  rule {
    rule_name         = "daily_retention_30_days"
    target_vault_name = aws_backup_vault.medicare_vault.name
    schedule          = "cron(0 12 * * ? *)" # Runs daily at noon

    lifecycle {
      delete_after = 30 # Retain records for 30 days
    }
  }
}
