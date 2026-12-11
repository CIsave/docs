# Protocolo A2A

CIsave habla el [protocolo Agent2Agent (A2A)](https://a2a-protocol.org) **v0.3**, así que los agentes de IA pueden estimar costos de CI, consultar runners y gestionar tus jobs y tu facturación, sin escribir código de integración a medida.

## Endpoints

| Qué | URL |
|---|---|
| Agent Card (pública) | `GET https://cisave.com/.well-known/agent-card.json` (alias: `/.well-known/agent.json`) |
| Endpoint JSON-RPC 2.0 | `POST https://cisave.com/a2a` |

Métodos compatibles: `message/send`, `message/stream` (Server-Sent Events), `tasks/get`, `tasks/cancel`.

## Autenticación

Envía `Authorization: Bearer <CIsave API token>`. Crea tus tokens en **Consola → Configuración → Tokens de API** (consulta [API REST](api.md)). **Las skills públicas funcionan sin token.**

## Skills

| Skill | Argumentos | Token |
|---|---|---|
| `estimate_cost` | `monthly_minutes`, `vcpu`, `arch` (`amd64` \| `arm64`), `storage_gb` | Pública |
| `list_runner_profiles` | `arch?` | Pública |
| `generate_runner_yaml` | `label` | Pública |
| `list_jobs` | `status?`, `limit?` | Obligatorio |
| `get_job` | `job_id` | Obligatorio |
| `trigger_job` | `repo_full_name`, `runner_label`, `branch?`, `workflow?` | Obligatorio |
| `cancel_job` | `job_id` | Obligatorio |
| `get_billing_summary` | — | Obligatorio |

## Cómo invocar una skill

Incluye en `params.message.parts` un **DataPart** con el nombre de la skill y sus argumentos. El mensaje lleva `role: "user"`, un `messageId` único y `kind: "message"`.

```json
{"kind": "data", "data": {"skill": "estimate_cost", "args": {"monthly_minutes": 20000, "vcpu": 4, "arch": "arm64", "storage_gb": 150}}}
```

También puedes enviar texto plano: CIsave lo dirige a la skill adecuada según palabras clave (por ejemplo, "estimate cost for 20000 minutes on 4 vCPU ARM").

La respuesta es una **Task** de A2A cuyos `artifacts` contienen un DataPart con el resultado estructurado y un TextPart con un resumen legible.

### curl: obtener la Agent Card

```bash
curl -s https://cisave.com/.well-known/agent-card.json
```

### curl: estimar costos (pública)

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

### curl: listar jobs en ejecución (con token)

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

### curl: consultar o cancelar una task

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

### SDK oficial

El cliente oficial [`a2a-sdk`](https://pypi.org/project/a2a-sdk/) también funciona: apúntalo a `https://cisave.com/.well-known/agent-card.json` y descubrirá el endpoint y las skills automáticamente.

## Consejos

- Empieza con las skills públicas para probarlo; no necesitas cuenta.
- Usa un token de API dedicado para cada agente, así puedes revocarlos por separado.
- `trigger_job` y `cancel_job` actúan sobre jobs reales y pueden generar cargos.
