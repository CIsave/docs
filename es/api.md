# API REST

Automatiza CIsave desde tus scripts y tu CI con la API REST.

- URL base: `https://cisave.com/api/v1`
- Formato: JSON
- Autenticación: `Authorization: Bearer <API token>`

## Tokens de API

Crea un token en **Consola → Configuración → Tokens de API**. El token se muestra una sola vez: guárdalo en un gestor de secretos. Puedes revocarlo en cualquier momento.

```bash
export CISAVE_TOKEN=...   # your token
export ORG=...            # organization ID, shown in Settings
```

## Endpoints principales

### Cuenta

| Método | Ruta | Descripción |
|---|---|---|
| GET | `/auth/me` | Usuario actual y sus organizaciones |

### Runners (públicos)

| Método | Ruta | Descripción |
|---|---|---|
| GET | `/runners/profiles` | Catálogo de runners con precios |
| POST | `/runners/yaml` | Genera un fragmento `runs-on:` para una etiqueta |

### Jobs

| Método | Ruta | Descripción |
|---|---|---|
| GET | `/orgs/{orgID}/jobs` | Lista los jobs |
| POST | `/orgs/{orgID}/jobs` | Lanza un job |
| GET | `/orgs/{orgID}/jobs/{jobID}` | Detalles de un job |
| POST | `/orgs/{orgID}/jobs/{jobID}/cancel` | Cancela un job |
| POST | `/orgs/{orgID}/jobs/{jobID}/rerun` | Vuelve a ejecutar un job |
| GET | `/orgs/{orgID}/jobs/{jobID}/logs/stream` | Logs en vivo (Server-Sent Events) |

### Resumen, almacenamiento y facturación

| Método | Ruta | Descripción |
|---|---|---|
| GET | `/orgs/{orgID}/overview` | Resumen del panel |
| GET | `/orgs/{orgID}/storage` | Uso del almacenamiento de caché |
| PUT | `/orgs/{orgID}/storage/policy` | Actualiza la política de retención del caché |
| GET | `/orgs/{orgID}/billing` | Uso, minutos gratis restantes y cargos |
| PUT | `/orgs/{orgID}/billing/limits` | Define límites de gasto y alertas |
| POST | `/orgs/{orgID}/billing/share-links` | Crea un enlace de solo lectura para compartir |
| GET | `/orgs/{orgID}/billing/export.csv` | Exportación del uso |

### GitHub y migración

| Método | Ruta | Descripción |
|---|---|---|
| GET | `/orgs/{orgID}/github` | Estado de la conexión con GitHub |
| POST | `/orgs/{orgID}/github/migration-preview` | Vista previa de la migración de workflows |
| POST | `/orgs/{orgID}/github/migration-pr` | Abre un pull request de migración |

### Tokens y auditoría

| Método | Ruta | Descripción |
|---|---|---|
| GET | `/orgs/{orgID}/tokens` | Lista los tokens de API |
| POST | `/orgs/{orgID}/tokens` | Crea un token |
| DELETE | `/orgs/{orgID}/tokens/{tokenID}` | Revoca un token |
| GET | `/orgs/{orgID}/audit-logs` | Registro de auditoría |

## Ejemplos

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

## Errores

Los errores devuelven un estado distinto de 2xx y un cuerpo JSON con un mensaje en `error`. `401` significa que falta el token o no es válido; `403`, que el token no tiene acceso a esa organización; `429`, que debes bajar el ritmo y reintentar.

¿Trabajas con agentes de IA? Consulta el [protocolo A2A](a2a.md).
