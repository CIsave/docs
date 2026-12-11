# FAQ

**Wie viel kann ich sparen?**
CIsave-Runner kosten nur einen Bruchteil der GitHub-gehosteten Runner, werden sekundengenau statt nach aufgerundeten Minuten abgerechnet, und ARM64-Runner sparen noch einmal rund 10 %. Rechne mit deinen eigenen Zahlen im Rechner auf https://cisave.com oder mit dem A2A-Skill `estimate_cost` ([A2A](a2a.md)).

**Brauche ich zum Start eine Kreditkarte?**
Nein. Verifiziere deine E-Mail-Adresse und verknüpfe GitHub – dann bekommst du jeden Monat 1.500 Freiminuten. Siehe [Abrechnung](billing.md).

**Welche Runner deckt der Free Tier ab?**
Runner mit 1–4 vCPU. Ab 8 vCPU sind sie kostenpflichtig. Eine Minute auf 4 vCPU verbraucht 2 Freiminuten.

**Muss ich meine Workflows umschreiben?**
Nein – ändere einfach `runs-on:`. Siehe [Migration](migration.md).

**Gibt es macOS- oder Windows-Runner?**
Derzeit nicht. CIsave-Runner laufen mit Ubuntu 24.04 auf x86_64 und ARM64.

**Funktioniert `actions/cache`?**
Ja – und auf CIsave ist es schneller, mit 100 GB kostenlosem Speicher pro Organisation. Siehe [Caching](caching.md).

**Fallen Gebühren für Traffic oder Datenübertragung an?**
Nein. $0 Traffic.

**Kann ich Docker und `services:`-Container nutzen?**
Ja. Docker und BuildKit sind vorinstalliert.

**Ist mein Code sicher?**
Jeder Job läuft auf einer frischen, isolierten Maschine, die danach gelöscht wird. Siehe [Sicherheit](security.md).

**Kann ich ein Budget festlegen?**
Ja – mit Ausgabenlimits und Benachrichtigungen unter **Abrechnung → Limits**.

**Wie kündige ich?**
Setze `runs-on:` zurück und deinstalliere die GitHub App. Keine Verträge, kein Lock-in.

**Können KI-Agenten CIsave nutzen?**
Ja, über das [A2A-Protokoll](a2a.md) oder die [REST-API](api.md).
