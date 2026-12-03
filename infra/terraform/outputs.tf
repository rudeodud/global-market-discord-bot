# 배포 후 생성된 Lambda 함수 이름을 터미널에 표시합니다.
output "interactions_function_name" {
  description = "Name of the Discord interactions Lambda function"
  value       = aws_lambda_function.interactions.function_name
}

# 다른 Terraform 리소스나 배포 확인에 사용할 Lambda ARN을 표시합니다.
output "interactions_function_arn" {
  description = "ARN of the Discord interactions Lambda function"
  value       = aws_lambda_function.interactions.arn
}
