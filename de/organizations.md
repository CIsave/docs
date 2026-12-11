# Organisationen

Alles in CIsave – Runner, Jobs, Cache-Speicher, Abrechnung – gehört zu einer **Organisation**.

## Persönliches Konto vs. GitHub-Organisation

| | Persönlich | GitHub-Organisation |
|---|---|---|
| Erstellt | Automatisch bei der Registrierung | Bei der Installation der CIsave GitHub App in einer GitHub-Organisation |
| Repositories | Deine persönlichen Repos | Die Repos der Organisation |
| Abrechnung | Deine eigene | Gemeinsam für die Organisation |
| Cache-Speicher | 100 GB kostenlos | 100 GB kostenlos |

Über die Organisationsauswahl oben in der Konsole wechselst du zwischen Organisationen.

## Mit GitHub anmelden

Klicke auf der Anmeldeseite auf **Weiter mit GitHub**. CIsave nutzt GitHub OAuth und fragt nur die Berechtigungen an, die nötig sind, um dich zu identifizieren und deine Organisationen aufzulisten. Mit der Anmeldung über GitHub wird außerdem deine E-Mail-Adresse für den [Free Tier](billing.md) verifiziert.

## GitHub-Organisation verbinden

1. Öffne in der Konsole **GitHub → GitHub App installieren**.
2. Wähle die GitHub-Organisation (dafür musst du Owner sein oder einen Owner um Freigabe bitten).
3. Wähle die Repositories aus.

Jobs aus diesen Repositories, die ein `cisave-*`-Label verwenden, laufen ab sofort auf CIsave und werden dieser Organisation in Rechnung gestellt.

## Mitglieder

Mitglieder der GitHub-Organisation, die sich bei CIsave anmelden, sehen die Jobs und die Nutzung der Organisation. Owner verwalten Abrechnung, API-Tokens und Einstellungen. Alle wichtigen Aktionen werden im **Audit-Log** festgehalten.

## Freiminuten und mehrere Organisationen

Das Freikontingent gilt pro Person, nicht pro Organisation: Persönliche Organisationen und GitHub-Organisationen derselben Person teilen sich ein gemeinsames Monatskontingent. Siehe [Abrechnung](billing.md).
