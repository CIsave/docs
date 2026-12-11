# REST API

REST API로 스크립트와 CI에서 CIsave를 자동화하세요.

- Base URL: `https://cisave.com/api/v1`
- 형식: JSON
- 인증: `Authorization: Bearer <API token>`

## API 토큰

**콘솔 → 설정 → API 토큰**에서 토큰을 만드세요. 토큰은 한 번만 표시되므로 시크릿 관리 도구에 보관하세요. 토큰은 언제든 폐기할 수 있습니다.

```bash
export CISAVE_TOKEN=...   # your token
export ORG=...            # organization ID, shown in Settings
```

## 주요 엔드포인트

### 계정

| 메서드 | 경로 | 설명 |
|---|---|---|
| GET | `/auth/me` | 현재 사용자와 소속 조직 |

### 러너 (공개)

| 메서드 | 경로 | 설명 |
|---|---|---|
| GET | `/runners/profiles` | 요금이 포함된 러너 카탈로그 |
| POST | `/runners/yaml` | 라벨에 맞는 `runs-on:` 스니펫 생성 |

### 작업

| 메서드 | 경로 | 설명 |
|---|---|---|
| GET | `/orgs/{orgID}/jobs` | 작업 목록 |
| POST | `/orgs/{orgID}/jobs` | 작업 실행 |
| GET | `/orgs/{orgID}/jobs/{jobID}` | 작업 상세 |
| POST | `/orgs/{orgID}/jobs/{jobID}/cancel` | 작업 취소 |
| POST | `/orgs/{orgID}/jobs/{jobID}/rerun` | 작업 다시 실행 |
| GET | `/orgs/{orgID}/jobs/{jobID}/logs/stream` | 실시간 로그 (Server-Sent Events) |

### 개요, 스토리지, 결제

| 메서드 | 경로 | 설명 |
|---|---|---|
| GET | `/orgs/{orgID}/overview` | 대시보드 요약 |
| GET | `/orgs/{orgID}/storage` | 캐시 스토리지 사용량 |
| PUT | `/orgs/{orgID}/storage/policy` | 캐시 보관 정책 변경 |
| GET | `/orgs/{orgID}/billing` | 사용량, 남은 무료 시간, 청구 금액 |
| PUT | `/orgs/{orgID}/billing/limits` | 지출 한도 및 알림 설정 |
| POST | `/orgs/{orgID}/billing/share-links` | 읽기 전용 공유 링크 생성 |
| GET | `/orgs/{orgID}/billing/export.csv` | 사용량 내보내기 |

### GitHub와 마이그레이션

| 메서드 | 경로 | 설명 |
|---|---|---|
| GET | `/orgs/{orgID}/github` | GitHub 연결 상태 |
| POST | `/orgs/{orgID}/github/migration-preview` | 워크플로 전환 미리보기 |
| POST | `/orgs/{orgID}/github/migration-pr` | 마이그레이션 풀 리퀘스트 생성 |

### 토큰과 감사

| 메서드 | 경로 | 설명 |
|---|---|---|
| GET | `/orgs/{orgID}/tokens` | API 토큰 목록 |
| POST | `/orgs/{orgID}/tokens` | 토큰 생성 |
| DELETE | `/orgs/{orgID}/tokens/{tokenID}` | 토큰 폐기 |
| GET | `/orgs/{orgID}/audit-logs` | 감사 로그 |

## 예시

```bash
# Runner catalog (no token needed)
curl -s https://cisave.com/api/v1/runners/profiles

# Recent jobs
curl -s -H "Authorization: Bearer $CISAVE_TOKEN" \
  https://cisave.com/api/v1/orgs/$ORG/jobs

# Billing summary
curl -s -H "Authorization: Bearer $CISAVE_TOKEN" \
  https://cisave.com/api/v1/orgs/$ORG/billing

# Follow logs live
curl -N -H "Authorization: Bearer $CISAVE_TOKEN" \
  https://cisave.com/api/v1/orgs/$ORG/jobs/$JOB_ID/logs/stream
```

## 오류

오류가 발생하면 2xx가 아닌 상태 코드와 함께 `error` 메시지가 담긴 JSON 본문이 반환됩니다. `401`은 토큰이 없거나 유효하지 않다는 뜻이고, `403`은 해당 토큰으로 그 조직에 접근할 수 없다는 뜻이며, `429`는 요청 속도를 줄인 뒤 다시 시도하라는 뜻입니다.

AI 에이전트로 개발 중이신가요? [A2A 프로토콜](a2a.md)을 참고하세요.
