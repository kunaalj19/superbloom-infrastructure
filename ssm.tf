resource "aws_ssm_parameter" "api_key" {
  name  = "/${var.app_name}/api-key"
  type  = "SecureString"
  value = var.api_key
}

resource "aws_ssm_parameter" "smtp_username" {
  name  = "/${var.app_name}/smtp-username"
  type  = "SecureString"
  value = var.smtp_username
}

resource "aws_ssm_parameter" "smtp_password" {
  name  = "/${var.app_name}/smtp-password"
  type  = "SecureString"
  value = var.smtp_password
}
