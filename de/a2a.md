# A2A-Protokoll

CIsave spricht das [Agent2Agent-Protokoll (A2A)](https://a2a-protocol.org) **v0.3**. KI-Agenten können damit CI-Kosten schätzen, Runner nachschlagen und deine Jobs sowie die Abrechnung verwalten – ganz ohne eigenen Integrationscode.

## Endpunkte

| Was | URL |
|---|---|
| Agent Card (öffentlich) | `GET https://cisave.com/.well-known/agent-card.json` (alias: `/.well-known/agent.json`) |
| JSON-RPC-2.0-Endpunkt | `POST https://cisave.com/a2a` |

Unterstützte Methoden: `message/send`, `message/stream` (Server-Sent Events), `tasks/get`, `tasks/cancel`.

## Authentifizierung

Sende `Authorization: Bearer <CIsave API token>`. Tokens erstellst du unter **Konsole → Einstellungen → API-Tokens** (siehe [REST-API](api.md)). **Öffentliche Skills funktionieren ohne Token.**

## Skills

| Skill | Argumente | Token |
|---|---|---|
| `estimate_cost` | `monthly_minutes`, `vcpu`, `arch` (`amd64` \| `arm64`), `storage_gb` | Öffentlich |
| `list_runner_profiles` | `arch?` | Öffentlich |
| `generate_runner_yaml` | `label` | Öffentlich |
| `list_jobs` | `status?`, `limit?` | Erforderlich |
| `get_job` | `job_id` | Erforderlich |
| `trigger_job` | `repo_full_name`, `runner_label`, `branch?`, `workflow?` | Erforderlich |
| `cancel_job` | `job_id` | Erforderlich |
| `get_billing_summary` | — | Erforderlich |

## Einen Skill aufrufen

Lege einen **DataPart** mit dem Namen des Skills und seinen Argumenten in `params.message.parts` ab. Die Nachricht hat `role: "user"`, eine eindeutige `messageId` und `kind: "message"`.

```json
{"kind": "data", "data": {"skill": "estimate_cost", "args": {"monthly_minutes": 20000, "vcpu": 4, "arch": "arm64", "storage_gb": 150}}}
```

Einfacher Text funktioniert ebenfalls – CIsave ordnet ihn anhand von Schlüsselwörtern einem Skill zu (z. B. „estimate cost for 20000 minutes on 4 vCPU ARM“).

Die Antwort ist ein A2A-**Task**, dessen `artifacts` einen DataPart mit dem strukturierten Ergebnis und einen TextPart mit einer gut lesbaren Zusammenfassung enthalten.

### curl: Agent Card abrufen

```bash
curl -s https://cisave.com/.well-known/agent-card.json
```

### curl: Kosten schätzen (öffentlich)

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

### curl: laufende Jobs auflisten (Token)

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

### curl: Task abrufen oder abbrechen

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

### Offizielles SDK

Auch der offizielle [`a2a-sdk`](https://pypi.org/project/a2a-sdk/)-Client funktioniert: Richte ihn auf `https://cisave.com/.well-known/agent-card.json` aus, und er erkennt Endpunkt und Skills automatisch.

## Tipps

- Probier es zuerst mit den öffentlichen Skills aus – dafür brauchst du kein Konto.
- Verwende pro Agent ein eigenes API-Token, damit du es unabhängig widerrufen kannst.
- `trigger_job` und `cancel_job` wirken auf echte Jobs und können Kosten verursachen.
