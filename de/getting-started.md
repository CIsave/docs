# Erste Schritte

In etwa fünf Minuten von null zum ersten CIsave-Job. Keine Kreditkarte nötig.

## 1. Konto erstellen

1. Öffne https://cisave.com und klicke auf **Registrieren**.
2. Registriere dich mit **GitHub** (empfohlen) oder mit E-Mail und Passwort.
3. Falls du dich per E-Mail registriert hast, klicke auf den Link in der Bestätigungs-E-Mail.

Um die **1.500 Freiminuten pro Monat** freizuschalten, braucht dein Konto eine **verifizierte E-Mail-Adresse** und ein **verknüpftes GitHub-Konto**. Mit der Anmeldung über GitHub ist beides erledigt.

## 2. CIsave GitHub App installieren

Öffne in der Konsole (https://cisave.com/de/dashboard) den Bereich **GitHub** und klicke auf **GitHub App installieren**. Wähle dein persönliches Konto oder eine GitHub-Organisation und entscheide, ob alle Repositories oder nur die gewünschten beschleunigt werden sollen.

## 3. Eine Zeile ändern

Ersetze in einem beliebigen Workflow unter `.github/workflows/` den Runner:

```yaml
jobs:
  build:
-   runs-on: ubuntu-latest
+   runs-on: cisave-4vcpu-ubuntu-2404
    steps:
      - uses: actions/checkout@v4
      - run: make test
```

Committen, pushen – fertig. Deine bestehenden Steps, Actions und Secrets funktionieren weiter wie gewohnt.

## 4. Beim Laufen zusehen

Öffne in der Konsole **Jobs**: Dort siehst du die Job-Warteschlange, Live-Logs, die Laufzeit und die exakten Kosten jedes Laufs. Dein Workflow erscheint wie gewohnt auch im Tab **Actions** auf GitHub.

## Wie geht es weiter?

- Wähle unter [Runner](runners.md) die passende Größe.
- Migriere viele Repositories auf einmal mit dem [Migrations-PR-Assistenten](migration.md).
- Erfahre unter [Abrechnung](billing.md), wie Free Tier und Mehrverbrauch funktionieren.
