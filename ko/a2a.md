# A2A 프로토콜

CIsave는 [Agent2Agent (A2A) 프로토콜](https://a2a-protocol.org) **v0.3**을 지원합니다. 별도의 연동 코드 없이도 AI 에이전트가 CI 비용을 추정하고, 러너를 조회하고, 작업과 결제를 관리할 수 있습니다.

## 엔드포인트

| 항목 | URL |
|---|---|
| Agent Card (공개) | `GET https://cisave.com/.well-known/agent-card.json` (별칭: `/.well-known/agent.json`) |
| JSON-RPC 2.0 엔드포인트 | `POST https://cisave.com/a2a` |

지원 메서드: `message/send`, `message/stream`(Server-Sent Events), `tasks/get`, `tasks/cancel`.

## 인증

`Authorization: Bearer <CIsave API token>` 헤더를 보내세요. 토큰은 **콘솔 → 설정 → API 토큰**에서 만들 수 있습니다([REST API](api.md) 참고). **공개 스킬은 토큰 없이도 사용할 수 있습니다.**

## 스킬

| 스킬 | 인자 | 토큰 |
|---|---|---|
| `estimate_cost` | `monthly_minutes`, `vcpu`, `arch` (`amd64` \| `arm64`), `storage_gb` | 공개 |
| `list_runner_profiles` | `arch?` | 공개 |
| `generate_runner_yaml` | `label` | 공개 |
| `list_jobs` | `status?`, `limit?` | 필요 |
| `get_job` | `job_id` | 필요 |
| `trigger_job` | `repo_full_name`, `runner_label`, `branch?`, `workflow?` | 필요 |
| `cancel_job` | `job_id` | 필요 |
| `get_billing_summary` | — | 필요 |

## 스킬 호출하기

스킬 이름과 인자를 담은 **DataPart**를 `params.message.parts`에 넣으세요. 메시지에는 `role: "user"`, 고유한 `messageId`, `kind: "message"`가 있어야 합니다.

```json
{"kind": "data", "data": {"skill": "estimate_cost", "args": {"monthly_minutes": 20000, "vcpu": 4, "arch": "arm64", "storage_gb": 150}}}
```

일반 텍스트도 사용할 수 있습니다. CIsave가 키워드를 보고 알맞은 스킬로 연결합니다(예: "estimate cost for 20000 minutes on 4 vCPU ARM").

응답은 A2A **Task**이며, `artifacts`에 구조화된 결과를 담은 DataPart와 사람이 읽기 쉬운 요약을 담은 TextPart가 들어 있습니다.

### curl: Agent Card 가져오기

```bash
curl -s https://cisave.com/.well-known/agent-card.json
```

### curl: 비용 추정 (공개)

```bash
curl -s https://cisave.com/a2a \
  -H 'Content-Type: application/json' \
  -d '{
    "jsonrpc": "2.0",
    "id": 1,
    "method": "message/send",
    "params": {
      "message": {
        "role": "user",
        "kind": "message",
        "messageId": "msg-001",
        "parts": [
          {"kind": "data", "data": {"skill": "estimate_cost",
            "args": {"monthly_minutes": 20000, "vcpu": 4, "arch": "arm64", "storage_gb": 150}}}
        ]
      }
    }
  }'
```

### curl: 실행 중인 작업 조회 (토큰 필요)

```bash
curl -s https://cisave.com/a2a \
  -H "Authorization: Bearer $CISAVE_TOKEN" \
  -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":2,"method":"message/send","params":{"message":{"role":"user","kind":"message","messageId":"msg-002","parts":[{"kind":"data","data":{"skill":"list_jobs","args":{"status":"running","limit":10}}}]}}}'
```

### curl: 스트리밍

```bash
curl -N https://cisave.com/a2a \
  -H 'Content-Type: application/json' -H 'Accept: text/event-stream' \
  -d '{"jsonrpc":"2.0","id":3,"method":"message/stream","params":{"message":{"role":"user","kind":"message","messageId":"msg-003","parts":[{"kind":"text","text":"list ARM64 runner profiles"}]}}}'
```

### curl: Task 조회 또는 취소

```bash
curl -s https://cisave.com/a2a -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":4,"method":"tasks/get","params":{"id":"<task-id>"}}'

curl -s https://cisave.com/a2a -H "Authorization: Bearer $CISAVE_TOKEN" -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":5,"method":"tasks/cancel","params":{"id":"<task-id>"}}'
```

### Python (`requests`)

```python
import os, uuid, requests

A2A_URL = "https://cisave.com/a2a"
TOKEN = os.environ.get("CISAVE_TOKEN")  # optional for public skills

def call_skill(skill, args=None):
    headers = {"Content-Type": "application/json"}
    if TOKEN:
        headers["Authorization"] = f"Bearer {TOKEN}"
    body = {
        "jsonrpc": "2.0",
        "id": str(uuid.uuid4()),
        "method": "message/send",
        "params": {
            "message": {
                "role": "user",
                "kind": "message",
                "messageId": str(uuid.uuid4()),
                "parts": [{"kind": "data", "data": {"skill": skill, "args": args or {}}}],
            }
        },
    }
    resp = requests.post(A2A_URL, json=body, headers=headers, timeout=30)
    resp.raise_for_status()
    payload = resp.json()
    if "error" in payload:
        raise RuntimeError(payload["error"])
    return payload["result"]  # an A2A Task

task = call_skill("estimate_cost", {"monthly_minutes": 20000, "vcpu": 4, "arch": "arm64", "storage_gb": 150})
for artifact in task.get("artifacts", []):
    for part in artifact["parts"]:
        print(part.get("text") or part.get("data"))
```

### 공식 SDK

공식 [`a2a-sdk`](https://pypi.org/project/a2a-sdk/) 클라이언트도 사용할 수 있습니다. `https://cisave.com/.well-known/agent-card.json`을 지정하면 엔드포인트와 스킬을 자동으로 찾아냅니다.

## 팁

- 먼저 공개 스킬로 가볍게 체험해 보세요. 계정이 없어도 됩니다.
- 에이전트마다 전용 API 토큰을 쓰면 개별적으로 폐기할 수 있습니다.
- `trigger_job`과 `cancel_job`은 실제 작업에 적용되며 요금이 발생할 수 있습니다.
