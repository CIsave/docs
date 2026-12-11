# REST API

Automate CIsave from scripts and CI with the REST API.

- Base URL: `https://cisave.com/api/v1`
- Format: JSON
- Auth: `Authorization: Bearer <API token>`

## API tokens

Create a token in **Console → Settings → API Tokens**. The token is shown once — store it in a secret manager. Tokens can be revoked at any time.

```bash
export CISAVE_TOKEN=...   # your token
export ORG=...            # organization ID, shown in Settings
```

## Main endpoints

### Account

| Method | Path | Description |
|---|---|---|
| GET | `/auth/me` | Current user and organizations |

### Runners (public)

| Method | Path | Description |
|---|---|---|
| GET | `/runners/profiles` | Runner catalog with prices |
| POST | `/runners/yaml` | Generate a `runs-on:` snippet for a label |

### Jobs

| Method | Path | Description |
|---|---|---|
| GET | `/orgs/{orgID}/jobs` | List jobs |
| POST | `/orgs/{orgID}/jobs` | Trigger a job |
| GET | `/orgs/{orgID}/jobs/{jobID}` | Job details |
| POST | `/orgs/{orgID}/jobs/{jobID}/cancel` | Cancel a job |
| POST | `/orgs/{orgID}/jobs/{jobID}/rerun` | Re-run a job |
| GET | `/orgs/{orgID}/jobs/{jobID}/logs/stream` | Live logs (Server-Sent Events) |

### Overview, storage and billing

| Method | Path | Description |
|---|---|---|
| GET | `/orgs/{orgID}/overview` | Dashboard summary |
| GET | `/orgs/{orgID}/storage` | Cache storage usage |
| PUT | `/orgs/{orgID}/storage/policy` | Update cache retention policy |
| GET | `/orgs/{orgID}/billing` | Usage, free minutes left, charges |
| PUT | `/orgs/{orgID}/billing/limits` | Set spend limits and alerts |
| POST | `/orgs/{orgID}/billing/share-links` | Create a read-only share link |
| GET | `/orgs/{orgID}/billing/export.csv` | Usage export |

### GitHub and migration

| Method | Path | Description |
|---|---|---|
| GET | `/orgs/{orgID}/github` | GitHub connection status |
| POST | `/orgs/{orgID}/github/migration-preview` | Preview workflow migration |
| POST | `/orgs/{orgID}/github/migration-pr` | Open a migration pull request |

### Tokens and audit

| Method | Path | Description |
|---|---|---|
| GET | `/orgs/{orgID}/tokens` | List API tokens |
| POST | `/orgs/{orgID}/tokens` | Create a token |
| DELETE | `/orgs/{orgID}/tokens/{tokenID}` | Revoke a token |
| GET | `/orgs/{orgID}/audit-logs` | Audit log |

## Examples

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

## Errors

Errors return a non-2xx status and a JSON body with an `error` message. `401` means a missing or invalid token; `403` means the token can't access that organization; `429` means slow down and retry.

Building with AI agents? See the [A2A protocol](a2a.md).
