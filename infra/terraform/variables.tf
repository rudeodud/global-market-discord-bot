# AWS 리소스를 배치할 리전입니다. ap-northeast-2는 서울 리전입니다.
variable "aws_region" {
  description = "AWS region used for the project"
  type        = string
  default     = "ap-northeast-2"
}

# Lambda와 IAM 역할 이름에 공통으로 사용할 프로젝트 이름입니다.
variable "project_name" {
  description = "Name used for AWS resources"
  type        = string
  default     = "global-market-discord-bot"
}
