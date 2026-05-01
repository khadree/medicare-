resource "aws_kms_key" "medicare_key" {
  description             = "KMS key for MediCare+ patient data encryption"
  deletion_window_in_days = 30
  enable_key_rotation     = true # Critical for healthcare compliance
}

resource "aws_kms_alias" "medicare_key_alias" {
  name          = "alias/medicare-app-key"
  target_key_id = aws_kms_key.medicare_key.key_id
}