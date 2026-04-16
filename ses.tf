resource "aws_ses_email_identity" "email_identity" {
  email = var.sender_email
}

resource "aws_ses_email_identity" "recipient_identity" {
  email = var.recipient_email
}