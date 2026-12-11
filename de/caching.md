# Caching

Schnellere Builds entstehen, wenn dieselbe Arbeit nicht zweimal erledigt wird. CIsave beschleunigt deine bestehenden Caches und gibt dir reichlich Platz dafür.

## Transparente Beschleunigung für `actions/cache`

Nutze weiterhin `actions/cache`, `actions/setup-node` mit `cache: pnpm`, `Swatinem/rust-cache` und ähnliche Actions. Auf CIsave-Runnern werden Speichern und Wiederherstellen des Caches automatisch über den CIsave-Cache-Speicher direkt bei den Runnern abgewickelt – **ohne Änderungen am Workflow**.

```yaml
- uses: actions/cache@v4
  with:
    path: ~/.cache/go-build
    key: go-${{ runner.os }}-${{ hashFiles('**/go.sum') }}
```

Was du erwarten kannst: schnellere Wiederherstellung großer Abhängigkeits- und Build-Caches – und keine 10-GB-Grenze pro Repository, die dich ausbremst.

## 100 GB kostenlos pro Organisation

- Jede Organisation (persönlich oder GitHub-Organisation) erhält **100 GB Cache-Speicher kostenlos**.
- Darüber hinaus kostet Speicher **$0.08 pro GB und Monat**, abgerechnet nach tatsächlicher Nutzung.
- **$0 Traffic** – das Wiederherstellen von Caches verursacht nie Übertragungsgebühren.

## Deduplizierung

Identische Inhalte werden nur einmal gespeichert. Wenn viele Branches oder Jobs denselben Abhängigkeitsbaum sichern, zählt er nur einmal für deinen Speicher.

## Aufbewahrung

Caches, die eine Weile nicht genutzt wurden, werden automatisch bereinigt – so fressen veraltete Branches nicht dein Kontingent auf. Die Nutzung prüfen und die Aufbewahrungsrichtlinie anpassen kannst du in der Konsole unter **Speicher** (oder über `PUT /api/v1/orgs/{orgID}/storage/policy`, siehe [REST-API](api.md)).

## Compiler-Caches

Die Runner bringen `sccache` mit. In Kombination mit `actions/cache` beschleunigt das Rust- und C/C++-Builds enorm:

```yaml
env:
  RUSTC_WRAPPER: sccache
  SCCACHE_DIR: ~/.cache/sccache
```

Siehe auch: [Abrechnung](billing.md) – so wird Speicher berechnet.
