# A2A プロトコル

CIsave は [Agent2Agent（A2A）プロトコル](https://a2a-protocol.org) **v0.3** に対応しています。独自の連携コードを書かなくても、AI エージェントが CI コストの試算、ランナーの検索、ジョブや請求の管理を行えます。

## エンドポイント

| 種類 | URL |
|---|---|
| Agent Card（公開） | `GET https://cisave.com/.well-known/agent-card.json`（エイリアス: `/.well-known/agent.json`） |
| JSON-RPC 2.0 エンドポイント | `POST https://cisave.com/a2a` |

対応メソッド: `message/send`、`message/stream`（Server-Sent Events）、`tasks/get`、`tasks/cancel`。

## 認証

`Authorization: Bearer <CIsave API token>` ヘッダーを付けて送信します。トークンは **コンソール → 設定 → API トークン** で作成できます（[REST API](api.md) を参照）。**公開スキルはトークンなしで利用できます。**

## スキル

| スキル | 引数 | トークン |
|---|---|---|
| `estimate_cost` | `monthly_minutes`, `vcpu`, `arch` (`amd64` \| `arm64`), `storage_gb` | 不要（公開） |
| `list_runner_profiles` | `arch?` | 不要（公開） |
| `generate_runner_yaml` | `label` | 不要（公開） |
| `list_jobs` | `status?`, `limit?` | 必要 |
| `get_job` | `job_id` | 必要 |
| `trigger_job` | `repo_full_name`, `runner_label`, `branch?`, `workflow?` | 必要 |
| `cancel_job` | `job_id` | 必要 |
| `get_billing_summary` | — | 必要 |

## スキルの呼び出し方

スキル名と引数を指定した **DataPart** を `params.message.parts` に入れます。メッセージには `role: "user"`、一意の `messageId`、`kind: "message"` を指定します。

```json
{"kind": "data", "data": {"skill": "estimate_cost", "args": {"monthly_minutes": 20000, "vcpu": 4, "arch": "arm64", "storage_gb": 150}}}
```

プレーンテキストでも呼び出せます。CIsave がキーワードから適切なスキルに振り分けます（例: 「estimate cost for 20000 minutes on 4 vCPU ARM」）。

レスポンスは A2A の **Task** で、その `artifacts` には構造化された結果を含む DataPart と、人が読みやすい要約を含む TextPart が入っています。

### curl: Agent Card を取得する

```bash
curl -s https://cisave.com/.well-known/agent-card.json
```

### curl: コストを試算する（公開）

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

### curl: 実行中のジョブを一覧表示する（トークン必要）

```bash
curl -s https://cisave.com/a2a \
  -H "Authorization: Bearer $CISAVE_TOKEN" \
  -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":2,"method":"message/send","params":{"message":{"role":"user","kind":"message","messageId":"msg-002","parts":[{"kind":"data","data":{"skill":"list_jobs","args":{"status":"running","limit":10}}}]}}}'
```

### curl: ストリーミング

```bash
curl -N https://cisave.com/a2a \
  -H 'Content-Type: application/json' -H 'Accept: text/event-stream' \
  -d '{"jsonrpc":"2.0","id":3,"method":"message/stream","params":{"message":{"role":"user","kind":"message","messageId":"msg-003","parts":[{"kind":"text","text":"list ARM64 runner profiles"}]}}}'
```

### curl: タスクを取得・キャンセルする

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

### 公式 SDK

公式の [`a2a-sdk`](https://pypi.org/project/a2a-sdk/) クライアントも利用できます。`https://cisave.com/.well-known/agent-card.json` を指定するだけで、エンドポイントとスキルを自動で検出します。

## ヒント

- まずは公開スキルで試してみてください。アカウントは不要です。
- エージェントごとに専用の API トークンを発行しておくと、個別に失効させられます。
- `trigger_job` と `cancel_job` は実際のジョブを操作するため、料金が発生する場合があります。
