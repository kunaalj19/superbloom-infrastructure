output "ses_email_identity" {
  value = aws_ses_email_identity.email_identity.email
}

output "api_url" {
  value = aws_apigatewayv2_api.http_api.api_endpoint
}