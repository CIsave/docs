# Sicherheit

Dein Code und deine Secrets verdienen jedes Mal eine saubere Maschine.

## Kurzlebige Einweg-Runner

- Jeder Job bekommt eine **brandneue Maschine**, gestartet aus einem sauberen Image.
- Nach Abschluss des Jobs wird die Maschine **gelöscht**. Nichts – weder Dateien noch Zugangsdaten, Docker-Layer oder Prozesse – wird in den nächsten Job übernommen.
- Keine Maschine wird jemals zwischen Jobs, Repositories oder Kunden geteilt.

## Isolation

- Jeder Runner ist eine isolierte virtuelle Maschine mit eigenem Kernel, eigener Festplatte und eigenem Netzwerk-Stack – kein geteilter Container.
- Für deine Organisation registrierte Runner übernehmen ausschließlich Jobs deiner Organisation.

## Secrets

- GitHub-Actions-Secrets werden zur Laufzeit von GitHub an den Runner übergeben – genau wie bei GitHub-gehosteten Runnern. CIsave speichert deine Repository-Secrets nicht.
- Secrets werden vom Actions-Runner wie gewohnt in den Logs maskiert.
- Nutze für Cloud-Deployments GitHubs OIDC (`id-token: write`) statt langlebiger Schlüssel – das funktioniert auch auf CIsave-Runnern.

## Cache-Daten

Caches sind auf deine Organisation beschränkt und nur für deine Jobs lesbar. Siehe [Caching](caching.md).

## Konten und API-Zugriff

- Anmeldung über GitHub OAuth; CIsave fordert nur die Berechtigungen an, die es wirklich braucht.
- API-Tokens lassen sich unter **Einstellungen → API-Tokens** sofort widerrufen.
- Kartendaten verarbeitet Stripe – sie berühren niemals die Server von CIsave.
- Wichtige Kontoaktionen werden im **Audit-Log** festgehalten.

## Missbrauchsschutz

Eine automatische Erkennung stoppt Kryptomining und anderen Missbrauch – so bleibt die Plattform für alle schnell und zuverlässig. Siehe [Abrechnung → Voraussetzungen und Fair Use](billing.md#eligibility-and-fair-use).

## Sicherheitslücke melden

Bitte schreib an security@cisave.com. Wir reagieren schnell und schätzen eine verantwortungsvolle Offenlegung.
