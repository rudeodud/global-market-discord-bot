# Global Market Discord Bot

AWS Lambda와 Node.js로 개발하는 Discord 글로벌 마켓 알림 봇입니다.
AWS 리소스는 Terraform으로 관리합니다.

## 현재 단계

- Node.js 24 프로젝트 설정
- Terraform 기본 구성
- Interactions Lambda 기본 핸들러
- 최소 로컬 테스트

Discord 연결, 공개 Function URL, DynamoDB 및 스케줄러는 이후 단계에서 추가합니다.

## 로컬 확인

```powershell
npm test
npm run check
```

## Terraform 확인

```powershell
cd infra/terraform
terraform init
terraform fmt -check
terraform validate
terraform plan
```

현재 Terraform 상태는 로컬에 저장됩니다. 원격 상태 저장소는 배포 단계에서 추가합니다.
