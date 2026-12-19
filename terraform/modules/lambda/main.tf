variable "name"        { type = string }
variable "image_uri"   { type = string }
variable "role_arn"    { type = string }
variable "memory_size" { type = number }
variable "timeout"     { type = number }

resource "aws_cloudwatch_log_group" "this" {
  name              = "/aws/lambda/${var.name}"
  retention_in_days = 14
}

resource "aws_lambda_function" "this" {
  function_name = var.name
  package_type  = "Image"
  image_uri     = var.image_uri
  role          = var.role_arn
  memory_size   = var.memory_size
  timeout       = var.timeout

  tracing_config {
    mode = "Active" # X-Ray on
  }

  depends_on = [aws_cloudwatch_log_group.this]
}

output "function_name" { value = aws_lambda_function.this.function_name }
output "invoke_arn"    { value = aws_lambda_function.this.invoke_arn }