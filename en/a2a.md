# A2A protocol

CIsave speaks the [Agent2Agent (A2A) protocol](https://a2a-protocol.org) **v0.3**, so AI agents can estimate CI costs, look up runners, and manage your jobs and billing — without custom integration code.

## Endpoints

| What | URL |
|---|---|
| Agent Card (public) | `GET https://cisave.com/.well-known/agent-card.json` (alias: `/.well-known/agent.json`) |
| JSON-RPC 2.0 endpoint | `POST https://cisave.com/a2a` |

Supported methods: `message/send`, `message/stream` (Server-Sent Events), `tasks/get`, `tasks/cancel`.

## Authentication

Send `Authorization: Bearer <CIsave API token>`. Create tokens in **Console → Settings → API Tokens** (see [REST API](api.md)). **Public skills work without a token.**

## Skills

| Skill | Arguments | Token |
|---|---|---|
| `estimate_cost` | `monthly_minutes`, `vcpu`, `arch` (`amd64` \| `arm64`), `storage_gb` | Public |
| `list_runner_profiles` | `arch?` | Public |
| `generate_runner_yaml` | `label` | Public |
| `list_jobs` | `status?`, `limit?` | Required |
| `get_job` | `job_id` | Required |
| `trigger_job` | `repo_full_name`, `runner_label`, `branch?`, `workflow?` | Required |
| `cancel_job` | `job_id` | Required |
| `get_billing_summary` | — | Required |

## Calling a skill

Put a **DataPart** naming the skill and its arguments into `params.message.parts`. The message has `role: "user"`, a unique `messageId`, and `kind: "message"`.

```json
{"kind": "data", "data": {"skill": "estimate_cost", "args": {"monthly_minutes": 20000, "vcpu": 4, "arch": "arm64", "storage_gb": 150}}}
```

Plain text also works — CIsave routes it to a skill by keywords (e.g. "estimate cost for 20000 minutes on 4 vCPU ARM").

The response is an A2A **Task** whose `artifacts` contain a DataPart with the structured result and a TextPart with a human-readable summary.

### curl: fetch the Agent Card

```bash
curl -s https://cisave.com/.well-known/agent-card.json
```

### curl: estimate cost (public)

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

### curl: list running jobs (token)

```bash
curl -s https://cisave.com/a2a \
  -H "Authorization: Bearer $CISAVE_TOKEN" \
  -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":2,"method":"message/send","params":{"message":{"role":"user","kind":"message","messageId":"msg-002","parts":[{"kind":"data","data":{"skill":"list_jobs","args":{"status":"running","limit":10}}}]}}}'
```

### curl: streaming

```bash
curl -N https://cisave.com/a2a \
  -H 'Content-Type: application/json' -H 'Accept: text/event-stream' \
  -d '{"jsonrpc":"2.0","id":3,"method":"message/stream","params":{"message":{"role":"user","kind":"message","messageId":"msg-003","parts":[{"kind":"text","text":"list ARM64 runner profiles"}]}}}'
```

### curl: get or cancel a task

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

### Official SDK

The official [`a2a-sdk`](https://pypi.org/project/a2a-sdk/) client works too: point it at `https://cisave.com/.well-known/agent-card.json` and it discovers the endpoint and skills automatically.

## Tips

- Start with the public skills to try it out — no account needed.
- Use a dedicated API token per agent so you can revoke it independently.
- `trigger_job` and `cancel_job` act on real jobs and can incur charges.
