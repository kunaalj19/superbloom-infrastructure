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
