variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-southeast-1"
}

variable "sender_email" {
  description = "Email address to verify in SES"
  type        = string
}

variable "recipient_email" {
  description = "Recipient email address to verify in SES"
  type        = string
}

variable "api_key" {
  description = "API key"
  sensitive   = true
}

variable "smtp_username" {
  description = "SES SMTP username"
  sensitive   = true
}

variable "smtp_password" {
  description = "SES SMTP password"
  sensitive   = true
}

variable "app_name" {
  description = "Application Name"
  type        = string
  default     = "superbloom-development"
}

variable "lambda_function_name" {
  default = "superbloom-backend"
}

variable "cors_allowed_origins" {
  description = "Comma-separated allowed origins"
  default     = "http://localhost:3000"
}
