# Runner

CIsave führt deine GitHub-Actions-Jobs auf frischen Ubuntu-24.04-Maschinen aus, die nur ein einziges Mal verwendet werden. Label auswählen, in `runs-on:` eintragen – fertig. Jeder Job wird **sekundengenau** abgerechnet, ohne Aufrunden auf volle Minuten.

## Runner-Katalog

22 Labels für **x86_64** und **ARM64**. ARM64-Runner sind rund 20 % günstiger als ihre x86_64-Pendants – ideal für Go, Rust, Node.js und Container-Builds.

Der „Free-Tier-Faktor“ gibt an, wie viele Freiminuten eine echte Laufzeitminute verbraucht (das Freikontingent wird in Minuten als 2-vCPU-Äquivalent gemessen).

| Label | vCPU | Arbeitsspeicher | Festplatte | Architektur | Preis / Min. | Preis / Std. | Free-Tier-Faktor | Free Tier |
|---|---|---|---|---|---|---|---|---|
| `cisave-1vcpu-1gb-ubuntu-2404` | 1 | 1 GB | 40 GB | x86_64 | $0.0006 | $0.036 | 1× | ✅ |
| `cisave-1vcpu-1gb-arm64-ubuntu-2404` | 1 | 1 GB | 40 GB | ARM64 | $0.0005 | $0.029 | 1× | ✅ |
| `cisave-2vcpu-2gb-ubuntu-2404` | 2 | 2 GB | 50 GB | x86_64 | $0.0011 | $0.065 | 1× | ✅ |
| `cisave-2vcpu-2gb-arm64-ubuntu-2404` | 2 | 2 GB | 50 GB | ARM64 | $0.0008 | $0.050 | 1× | ✅ |
| `cisave-2vcpu-4gb-ubuntu-2404` | 2 | 4 GB | 60 GB | x86_64 | $0.0014 | $0.086 | 1× | ✅ |
| `cisave-2vcpu-4gb-arm64-ubuntu-2404` | 2 | 4 GB | 60 GB | ARM64 | $0.0011 | $0.068 | 1× | ✅ |
| `cisave-2vcpu-ubuntu-2404` | 2 | 8 GB | 75 GB | x86_64 | $0.0018 | $0.108 | 1× | ✅ |
| `cisave-2vcpu-arm64-ubuntu-2404` | 2 | 8 GB | 75 GB | ARM64 | $0.0014 | $0.086 | 1× | ✅ |
| `cisave-4vcpu-8gb-ubuntu-2404` | 4 | 8 GB | 100 GB | x86_64 | $0.0028 | $0.166 | 2× | ✅ |
| `cisave-4vcpu-8gb-arm64-ubuntu-2404` | 4 | 8 GB | 100 GB | ARM64 | $0.0022 | $0.133 | 2× | ✅ |
| `cisave-4vcpu-ubuntu-2404` | 4 | 16 GB | 120 GB | x86_64 | $0.0035 | $0.209 | 2× | ✅ |
| `cisave-4vcpu-arm64-ubuntu-2404` | 4 | 16 GB | 120 GB | ARM64 | $0.0028 | $0.166 | 2× | ✅ |
| `cisave-8vcpu-16gb-ubuntu-2404` | 8 | 16 GB | 150 GB | x86_64 | $0.0056 | $0.338 | 4× | — |
| `cisave-8vcpu-16gb-arm64-ubuntu-2404` | 8 | 16 GB | 150 GB | ARM64 | $0.0045 | $0.270 | 4× | — |
| `cisave-8vcpu-ubuntu-2404` | 8 | 32 GB | 200 GB | x86_64 | $0.0070 | $0.421 | 4× | — |
| `cisave-8vcpu-arm64-ubuntu-2404` | 8 | 32 GB | 200 GB | ARM64 | $0.0056 | $0.335 | 4× | — |
| `cisave-16vcpu-32gb-ubuntu-2404` | 16 | 32 GB | 250 GB | x86_64 | $0.0112 | $0.673 | 8× | — |
| `cisave-16vcpu-32gb-arm64-ubuntu-2404` | 16 | 32 GB | 250 GB | ARM64 | $0.0090 | $0.540 | 8× | — |
| `cisave-16vcpu-ubuntu-2404` | 16 | 64 GB | 300 GB | x86_64 | $0.0140 | $0.839 | 8× | — |
| `cisave-16vcpu-arm64-ubuntu-2404` | 16 | 64 GB | 300 GB | ARM64 | $0.0112 | $0.670 | 8× | — |
| `cisave-32vcpu-64gb-ubuntu-2404` | 32 | 64 GB | 400 GB | x86_64 | $0.0224 | $1.346 | 16× | — |
| `cisave-32vcpu-64gb-arm64-ubuntu-2404` | 32 | 64 GB | 400 GB | ARM64 | $0.0179 | $1.076 | 16× | — |

Die Minutenpreise sind für die Anzeige gerundet; berechnet wird der exakte Sekundenpreis. Den aktuellen Katalog bekommst du jederzeit über die [REST-API](api.md) (`GET /api/v1/runners/profiles`) und den [A2A](a2a.md)-Skill `list_runner_profiles`.

> Das monatliche Freikontingent gilt für die Größen mit 1–4 vCPU. Runner ab 8 vCPU werden ab der ersten Sekunde berechnet. Siehe [Abrechnung](billing.md).

## Die richtige Größe wählen

- **2 vCPU** – Linting, Unit-Tests, kleine Services. Die günstigste Art, `ubuntu-latest` zu ersetzen.
- **4 vCPU** – typische App-Builds und Testsuites. Meist ~2× schneller fertig als eine 2-Kern-Maschine, bei ähnlichen Kosten pro Job.
- **8–32 vCPU** – große Rust-/C++-Builds, Monorepos, Docker-Image-Builds, umfangreiche parallele Testsuites.
- **ARM64** – native Builds für ARM-Server und Apple-Silicon-nahe Zielplattformen, dazu der niedrigste Preis pro Kern.

<a id="preinstalled-toolchains"></a>
## Vorinstallierte Toolchains

Jeder Runner startet aus demselben Golden Image mit Ubuntu 24.04 – die meisten Workflows laufen daher ohne zusätzliche Setup-Schritte:

| Ökosystem | Enthalten |
|---|---|
| Go | Go toolchain |
| Rust | rustup, stable toolchain, cargo |
| JavaScript / TypeScript | Node.js, TypeScript, pnpm, bun |
| PHP | PHP, Composer |
| Python | Python 3, uv |
| C / C++ | GCC, Clang, CMake, build-essential |
| Containers | Docker, BuildKit |
| Build-Caching | sccache |
| Cloud | AWS CLI |

Brauchst du eine bestimmte Version, funktionieren `actions/setup-*`-Actions weiterhin.

## Nächste Schritte

- [Workflows migrieren](migration.md)
- [Mit Caching beschleunigen](caching.md)
