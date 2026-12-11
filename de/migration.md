# Workflows migrieren

Der Umstieg auf CIsave ist eine Änderung an `runs-on:`. Sonst muss sich an deinem Workflow nichts ändern.

## Die Ein-Zeilen-Änderung

```yaml
# Before
runs-on: ubuntu-latest

# After (x86_64, 4 vCPU)
runs-on: cisave-4vcpu-ubuntu-2404

# Or ARM64 for an extra ~20% savings
runs-on: cisave-4vcpu-arm64-ubuntu-2404
```

Alle Labels findest du unter [Runner](runners.md).

## Matrix-Builds

Teste parallel auf beiden Architekturen:

```yaml
jobs:
  test:
    strategy:
      matrix:
        runner:
          - cisave-4vcpu-ubuntu-2404
          - cisave-4vcpu-arm64-ubuntu-2404
    runs-on: ${{ matrix.runner }}
    steps:
      - uses: actions/checkout@v4
      - run: go test ./...
```

Oder mach die Runner-Größe zu einer Matrix-Dimension, um die beste Balance aus Geschwindigkeit und Kosten zu finden.

## Migrations-PR-Assistent (ein Klick)

Keine Lust, Dateien von Hand zu bearbeiten? Öffne in der Konsole **GitHub → Workflows migrieren**:

1. Wähle ein Repository.
2. Vorschau: CIsave durchsucht `.github/workflows/` und zeigt jede `runs-on: ubuntu-*`-Zeile mit dem vorgeschlagenen CIsave-Label und der geschätzten monatlichen Ersparnis.
3. Passe die Labels bei Bedarf an und klicke auf **Pull Request erstellen**.

CIsave öffnet einen Pull Request in deinem Repository. Prüfe ihn, lass die CI auf CIsave laufen und merge.

## Tipps für die schrittweise Einführung

- Starte mit einem viel genutzten Workflow (Tests bei jedem Push), um die Ersparnis schnell zu sehen.
- Jobs, die macOS oder Windows brauchen, bleiben auf GitHub-gehosteten Runnern – CIsave-Runner laufen mit Ubuntu 24.04.
- Jobs mit `services:`-Containern und Docker-Builds funktionieren sofort.

## Zurückwechseln

Setze `runs-on:` wieder auf `ubuntu-latest`. Es gibt keinen Lock-in.
