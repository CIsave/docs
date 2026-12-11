# Fehlerbehebung

## Mein Job hängt bei „Waiting for a runner to pick up this job“

- Prüfe, ob das Label exakt so geschrieben ist wie unter [Runner](runners.md) (z. B. `cisave-4vcpu-ubuntu-2404`).
- Stelle sicher, dass die CIsave GitHub App für dieses Repository installiert ist (**Konsole → GitHub**).
- Im Free Tier laufen höchstens 2 Jobs gleichzeitig – weitere warten in der Warteschlange.
- Sieh in der Konsole auf der Seite **Jobs** nach; dort steht, warum ein Job nicht angenommen wurde.

## „Free tier not available“ / Job abgelehnt

- Verifiziere deine E-Mail-Adresse und verknüpfe dein GitHub-Konto.
- Runner ab 8 vCPU benötigen eine Zahlungsmethode.
- Möglicherweise hast du die 1.500 Freiminuten dieses Monats aufgebraucht – sieh unter **Abrechnung** nach.
- Pull Requests aus nicht freigegebenen öffentlichen Forks laufen im Free Tier nicht.
- Bei neuen GitHub-Konten ohne Aktivität kann eine hinterlegte Karte nötig sein.

## Job wurde unerwartet gestoppt

- Jobs im Free Tier haben kürzere Zeitlimits; mit hinterlegter Karte dürfen Jobs bis zu 6 Stunden laufen. Setze `timeout-minutes:` explizit.
- Speicher voll? Wähle eine Größe mit mehr RAM (z. B. hat `cisave-4vcpu-ubuntu-2404` 16 GB).
- Jobs, die nach Kryptomining aussehen, werden automatisch gestoppt.
- Eventuell wurde dein monatliches Ausgabenlimit erreicht – siehe **Abrechnung → Limits**.

## Befehl nicht gefunden

Das Image enthält gängige Toolchains ([Liste](runners.md#preinstalled-toolchains)). Für alles andere nutze die passende `actions/setup-*`-Action oder `sudo apt-get install`.

## Architekturfehler auf ARM64

`exec format error` bedeutet: Ein x86_64-Binary läuft auf einem ARM64-Runner. Lade den `arm64`/`aarch64`-Build herunter oder verwende für diesen Job ein x86_64-Label.

## Cache-Misses

- Cache-Keys müssen exakt übereinstimmen; gib zum Debuggen `hashFiles(...)` aus.
- Lange ungenutzte Caches werden durch die Aufbewahrungsrichtlinie bereinigt. Siehe [Caching](caching.md).

## API liefert 401 / 403

- 401: Token fehlt, ist falsch geschrieben oder wurde widerrufen – erstelle unter **Einstellungen → API-Tokens** ein neues.
- 403: Das Token gehört zu einer anderen Organisation.

## Immer noch nicht gelöst?

Schreib an support@cisave.com und gib die Job-ID von der Seite **Jobs** an.
