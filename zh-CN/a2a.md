# A2A 协议

CIsave 支持 [Agent2Agent（A2A）协议](https://a2a-protocol.org) **v0.3**，AI 智能体无需编写任何定制集成代码，就能测算 CI 成本、查询 Runner 规格，并管理你的任务与账单。

## 接入地址

| 用途 | URL |
|---|---|
| Agent Card（公开） | `GET https://cisave.com/.well-known/agent-card.json`（别名：`/.well-known/agent.json`） |
| JSON-RPC 2.0 接口 | `POST https://cisave.com/a2a` |

支持的方法：`message/send`、`message/stream`（Server-Sent Events）、`tasks/get`、`tasks/cancel`。

## 身份认证

请求时携带 `Authorization: Bearer <CIsave API token>`。Token 可在 **控制台 → 设置 → API Tokens** 中创建（参见 [REST API](api.md)）。**公开技能无需 Token 即可调用。**

## 技能列表

| 技能 | 参数 | Token |
|---|---|---|
| `estimate_cost` | `monthly_minutes`、`vcpu`、`arch`（`amd64` \| `arm64`）、`storage_gb` | 公开 |
| `list_runner_profiles` | `arch?` | 公开 |
| `generate_runner_yaml` | `label` | 公开 |
| `list_jobs` | `status?`、`limit?` | 必需 |
| `get_job` | `job_id` | 必需 |
| `trigger_job` | `repo_full_name`、`runner_label`、`branch?`、`workflow?` | 必需 |
| `cancel_job` | `job_id` | 必需 |
| `get_billing_summary` | — | 必需 |

## 调用技能

在 `params.message.parts` 中放入一个 **DataPart**，写明技能名称及其参数。消息需包含 `role: "user"`、唯一的 `messageId` 以及 `kind: "message"`。

```json
{"kind": "data", "data": {"skill": "estimate_cost", "args": {"monthly_minutes": 20000, "vcpu": 4, "arch": "arm64", "storage_gb": 150}}}
```

也可以直接发送纯文本——CIsave 会根据关键词自动路由到对应技能（例如 "estimate cost for 20000 minutes on 4 vCPU ARM"）。

返回结果是一个 A2A **Task**，其 `artifacts` 中包含一个承载结构化结果的 DataPart，以及一个便于阅读的文字摘要 TextPart。

### curl：获取 Agent Card

```bash
curl -s https://cisave.com/.well-known/agent-card.json
```

### curl：测算成本（公开）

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

### curl：列出运行中的任务（需 Token）

```bash
curl -s https://cisave.com/a2a \
  -H "Authorization: Bearer $CISAVE_TOKEN" \
  -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":2,"method":"message/send","params":{"message":{"role":"user","kind":"message","messageId":"msg-002","parts":[{"kind":"data","data":{"skill":"list_jobs","args":{"status":"running","limit":10}}}]}}}'
```

### curl：流式响应

```bash
curl -N https://cisave.com/a2a \
  -H 'Content-Type: application/json' -H 'Accept: text/event-stream' \
  -d '{"jsonrpc":"2.0","id":3,"method":"message/stream","params":{"message":{"role":"user","kind":"message","messageId":"msg-003","parts":[{"kind":"text","text":"list ARM64 runner profiles"}]}}}'
```

### curl：查询或取消 Task

```bash
curl -s https://cisave.com/a2a -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":4,"method":"tasks/get","params":{"id":"<task-id>"}}'

curl -s https://cisave.com/a2a -H "Authorization: Bearer $CISAVE_TOKEN" -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":5,"method":"tasks/cancel","params":{"id":"<task-id>"}}'
```

### Python（`requests`）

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

### 官方 SDK

也可以使用官方 [`a2a-sdk`](https://pypi.org/project/a2a-sdk/) 客户端：将其指向 `https://cisave.com/.well-known/agent-card.json`，即可自动发现接口地址和技能。

## 使用建议

- 先用公开技能上手体验——无需注册账号。
- 为每个智能体单独创建 API Token，便于随时独立吊销。
- `trigger_job` 和 `cancel_job` 会操作真实任务，可能产生费用。
