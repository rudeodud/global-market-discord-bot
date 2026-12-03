terraform {
  # 이 프로젝트에서 사용할 수 있는 Terraform CLI 버전 범위입니다.
  required_version = ">= 1.10, < 2.0"

  required_providers {
    # AWS 리소스를 생성하고 관리하는 공식 Provider입니다.
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }

    # Lambda에 올릴 JavaScript 파일을 ZIP으로 묶는 Provider입니다.
    archive = {
      source  = "hashicorp/archive"
      version = "~> 2.8"
    }
  }
}

provider "aws" {
  # 기본값은 서울 리전이며 variables.tf에서 변경할 수 있습니다.
  region = var.aws_region

  # Terraform이 생성하는 모든 AWS 리소스에 공통 태그를 붙입니다.
  default_tags {
    tags = {
      Project   = var.project_name
      ManagedBy = "Terraform"
    }
  }
}
