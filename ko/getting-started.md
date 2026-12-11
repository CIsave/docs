# 시작하기

약 5분이면 첫 CIsave 작업을 실행할 수 있습니다. 신용카드는 필요 없습니다.

## 1. 계정 만들기

1. https://cisave.com 에 접속해 **무료 시작**을 클릭합니다.
2. **GitHub**(권장) 또는 이메일과 비밀번호로 가입합니다.
3. 이메일로 가입했다면 인증 메일에 있는 링크를 클릭합니다.

**월 1,500분 무료**를 이용하려면 **이메일 인증**과 **GitHub 계정 연결**이 모두 필요합니다. GitHub로 로그인하면 두 조건이 한 번에 충족됩니다.

## 2. CIsave GitHub App 설치하기

콘솔(https://cisave.com/ko/dashboard)에서 **GitHub**를 열고 **GitHub App 설치**를 클릭합니다. 개인 계정 또는 GitHub 조직을 고른 뒤, 모든 저장소를 선택하거나 빠르게 만들고 싶은 저장소만 골라 선택하세요.

## 3. 한 줄만 바꾸기

`.github/workflows/` 아래 워크플로 파일에서 러너를 바꿉니다.

```yaml
jobs:
  build:
-   runs-on: ubuntu-latest
+   runs-on: cisave-4vcpu-ubuntu-2404
    steps:
      - uses: actions/checkout@v4
      - run: make test
```

커밋하고 푸시하면 끝입니다. 기존 스텝, 액션, 시크릿은 그대로 동작합니다.

## 4. 실행 확인하기

콘솔에서 **작업**을 열면 작업 대기열, 실시간 로그, 실행 시간, 실행별 정확한 비용을 확인할 수 있습니다. 워크플로는 평소처럼 GitHub **Actions** 탭에도 표시됩니다.

## 다음 단계

- [러너](runners.md)에서 알맞은 사양을 고르세요.
- [마이그레이션 PR 마법사](migration.md)로 여러 저장소를 한 번에 전환하세요.
- 무료 할당량과 초과 사용 과금 방식은 [결제](billing.md)에서 확인하세요.
