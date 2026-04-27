resource "aws_iam_role" "lambda_exec" {
  name = "${var.lambda_function_name}-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "lambda_basic" {
  role       = aws_iam_role.lambda_exec.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

data "aws_ssm_parameter" "api_key" {
  name            = aws_ssm_parameter.api_key.name
  with_decryption = true
}

data "aws_ssm_parameter" "smtp_username" {
  name            = aws_ssm_parameter.smtp_username.name
  with_decryption = true
}

data "aws_ssm_parameter" "smtp_password" {
  name            = aws_ssm_parameter.smtp_password.name
  with_decryption = true
}

resource "aws_lambda_function" "app" {
  function_name = var.lambda_function_name
  role          = aws_iam_role.lambda_exec.arn

  runtime = "java17"
  handler = "com.superbloom.superbloomltd.StreamLambdaHandler::handleRequest"

  filename         = "${path.module}/lambda/lambda.zip"
  source_code_hash = filebase64sha256("${path.module}/lambda/lambda.zip")

  memory_size = 1536
  timeout     = 30

  environment {
    variables = {
      # CORS
      CORS_ALLOWED_ORIGINS = var.cors_allowed_origins

      # Secrets (injected values)
      API_KEY       = data.aws_ssm_parameter.api_key.value
      SMTP_USERNAME = data.aws_ssm_parameter.smtp_username.value
      SMTP_PASSWORD = data.aws_ssm_parameter.smtp_password.value

      JAVA_TOOL_OPTIONS = "-XX:+TieredCompilation -XX:TieredStopAtLevel=1"
    }
  }
}

