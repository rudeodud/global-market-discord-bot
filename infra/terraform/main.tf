# Lambda 배포를 위해 현재 핸들러 파일을 interactions.zip으로 압축합니다.
data "archive_file" "interactions" {
  type             = "zip"
  source_file      = "${path.module}/../../src/interactions/handler.mjs"
  output_path      = "${path.module}/interactions.zip"
  output_file_mode = "0666"
}

# Lambda 서비스가 아래 IAM 역할을 사용할 수 있도록 신뢰 정책을 만듭니다.
data "aws_iam_policy_document" "lambda_assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

# Discord 명령 처리 Lambda가 사용할 IAM 실행 역할입니다.
resource "aws_iam_role" "interactions" {
  name               = "${var.project_name}-interactions-role"
  assume_role_policy = data.aws_iam_policy_document.lambda_assume_role.json
}

# Lambda가 실행 로그를 CloudWatch Logs에 기록할 수 있도록 권한을 연결합니다.
resource "aws_iam_role_policy_attachment" "interactions_logs" {
  role       = aws_iam_role.interactions.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# Discord 슬래시 명령을 처리할 기본 Lambda 함수입니다.
resource "aws_lambda_function" "interactions" {
  function_name = "${var.project_name}-interactions"
  description   = "Discord interactions entry point"

  # ZIP 파일 내용이 바뀌면 Terraform이 Lambda 코드를 자동으로 갱신합니다.
  filename         = data.archive_file.interactions.output_path
  source_code_hash = data.archive_file.interactions.output_base64sha256
  role             = aws_iam_role.interactions.arn
  handler          = "handler.handler"
  runtime          = "nodejs24.x"
  # ARM64는 이 프로젝트의 가벼운 작업에 적합하고 Lambda 실행 비용도 낮습니다.
  architectures = ["arm64"]
  memory_size   = 128
  timeout       = 10

  # 로그 권한이 연결된 후 Lambda를 생성하도록 순서를 보장합니다.
  depends_on = [aws_iam_role_policy_attachment.interactions_logs]
}
