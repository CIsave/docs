# REST-API

Automatisiere CIsave mit der REST-API aus Skripten und CI-Pipelines heraus.

- Base URL: `https://cisave.com/api/v1`
- Format: JSON
- Authentifizierung: `Authorization: Bearer <API token>`

## API-Tokens

Erstelle ein Token unter **Konsole → Einstellungen → API-Tokens**. Das Token wird nur einmal angezeigt – speichere es in einem Secret-Manager. Tokens lassen sich jederzeit widerrufen.

```bash
export CISAVE_TOKEN=...   # your token
export ORG=...            # organization ID, shown in Settings
```

## Wichtige Endpunkte

### Konto

| Methode | Pfad | Beschreibung |
|---|---|---|
| GET | `/auth/me` | Aktueller Benutzer und Organisationen |

### Runner (öffentlich)

| Methode | Pfad | Beschreibung |
|---|---|---|
| GET | `/runners/profiles` | Runner-Katalog mit Preisen |
| POST | `/runners/yaml` | `runs-on:`-Snippet für ein Label erzeugen |

### Jobs

| Methode | Pfad | Beschreibung |
|---|---|---|
| GET | `/orgs/{orgID}/jobs` | Jobs auflisten |
| POST | `/orgs/{orgID}/jobs` | Job starten |
| GET | `/orgs/{orgID}/jobs/{jobID}` | Job-Details |
| POST | `/orgs/{orgID}/jobs/{jobID}/cancel` | Job abbrechen |
| POST | `/orgs/{orgID}/jobs/{jobID}/rerun` | Job erneut ausführen |
| GET | `/orgs/{orgID}/jobs/{jobID}/logs/stream` | Live-Logs (Server-Sent Events) |

### Übersicht, Speicher und Abrechnung

| Methode | Pfad | Beschreibung |
|---|---|---|
| GET | `/orgs/{orgID}/overview` | Dashboard-Zusammenfassung |
| GET | `/orgs/{orgID}/storage` | Belegung des Cache-Speichers |
| PUT | `/orgs/{orgID}/storage/policy` | Aufbewahrungsrichtlinie für den Cache ändern |
| GET | `/orgs/{orgID}/billing` | Nutzung, verbleibende Freiminuten, Kosten |
| PUT | `/orgs/{orgID}/billing/limits` | Ausgabenlimits und Benachrichtigungen festlegen |
| POST | `/orgs/{orgID}/billing/share-links` | Schreibgeschützten Freigabelink erstellen |
| GET | `/orgs/{orgID}/billing/export.csv` | Nutzungsexport |

### GitHub und Migration

| Methode | Pfad | Beschreibung |
|---|---|---|
| GET | `/orgs/{orgID}/github` | Status der GitHub-Verbindung |
| POST | `/orgs/{orgID}/github/migration-preview` | Vorschau der Workflow-Migration |
| POST | `/orgs/{orgID}/github/migration-pr` | Migrations-Pull-Request öffnen |

### Tokens und Audit

| Methode | Pfad | Beschreibung |
|---|---|---|
| GET | `/orgs/{orgID}/tokens` | API-Tokens auflisten |
| POST | `/orgs/{orgID}/tokens` | Token erstellen |
| DELETE | `/orgs/{orgID}/tokens/{tokenID}` | Token widerrufen |
| GET | `/orgs/{orgID}/audit-logs` | Audit-Log |

## Beispiele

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

## Fehler

Fehler liefern einen Status außerhalb von 2xx und einen JSON-Body mit einer `error`-Meldung. `401` bedeutet: Token fehlt oder ist ungültig. `403` bedeutet: Das Token hat keinen Zugriff auf diese Organisation. `429` bedeutet: Anfragen drosseln und später erneut versuchen.

Du baust mit KI-Agenten? Sieh dir das [A2A-Protokoll](a2a.md) an.
