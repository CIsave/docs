# Runners

CIsave ejecuta tus jobs de GitHub Actions en máquinas Ubuntu 24.04 nuevas y de un solo uso. Elige una etiqueta, ponla en `runs-on:` y listo. Cada job se factura **por segundo**, sin redondeo al minuto.

## Catálogo de runners

22 etiquetas entre **x86_64** y **ARM64**. Los runners ARM64 son alrededor de un 10% más económicos que sus equivalentes x86_64: ideales para compilaciones de Go, Rust, Node.js y contenedores.

El "factor del plan gratuito" indica cuántos minutos gratis consume un minuto de tiempo real (la cuota gratuita se mide en minutos normalizados a 2 vCPU).

| Etiqueta | vCPU | Memoria | Disco | Arquitectura | Precio / min | Precio / hora | Factor del plan gratuito | Plan gratuito |
|---|---|---|---|---|---|---|---|---|
| `cisave-1vcpu-1gb-ubuntu-2404` | 1 | 1 GB | 40 GB | x86_64 | $0.00036 | $0.022 | 1× | ✅ |
| `cisave-1vcpu-1gb-arm64-ubuntu-2404` | 1 | 1 GB | 40 GB | ARM64 | $0.0003 | $0.018 | 1× | ✅ |
| `cisave-2vcpu-2gb-ubuntu-2404` | 2 | 2 GB | 50 GB | x86_64 | $0.00072 | $0.043 | 1× | ✅ |
| `cisave-2vcpu-2gb-arm64-ubuntu-2404` | 2 | 2 GB | 50 GB | ARM64 | $0.00066 | $0.040 | 1× | ✅ |
| `cisave-2vcpu-4gb-ubuntu-2404` | 2 | 4 GB | 60 GB | x86_64 | $0.00096 | $0.058 | 1× | ✅ |
| `cisave-2vcpu-4gb-arm64-ubuntu-2404` | 2 | 4 GB | 60 GB | ARM64 | $0.00084 | $0.050 | 1× | ✅ |
| `cisave-2vcpu-ubuntu-2404` | 2 | 8 GB | 75 GB | x86_64 | $0.0012 | $0.072 | 1× | ✅ |
| `cisave-2vcpu-arm64-ubuntu-2404` | 2 | 8 GB | 75 GB | ARM64 | $0.00108 | $0.065 | 1× | ✅ |
| `cisave-4vcpu-8gb-ubuntu-2404` | 4 | 8 GB | 100 GB | x86_64 | $0.00192 | $0.115 | 2× | ✅ |
| `cisave-4vcpu-8gb-arm64-ubuntu-2404` | 4 | 8 GB | 100 GB | ARM64 | $0.00174 | $0.104 | 2× | ✅ |
| `cisave-4vcpu-ubuntu-2404` | 4 | 16 GB | 120 GB | x86_64 | $0.0024 | $0.144 | 2× | ✅ |
| `cisave-4vcpu-arm64-ubuntu-2404` | 4 | 16 GB | 120 GB | ARM64 | $0.00216 | $0.130 | 2× | ✅ |
| `cisave-8vcpu-16gb-ubuntu-2404` | 8 | 16 GB | 150 GB | x86_64 | $0.00396 | $0.238 | 4× | — |
| `cisave-8vcpu-16gb-arm64-ubuntu-2404` | 8 | 16 GB | 150 GB | ARM64 | $0.00354 | $0.212 | 4× | — |
| `cisave-8vcpu-ubuntu-2404` | 8 | 32 GB | 200 GB | x86_64 | $0.00492 | $0.295 | 4× | — |
| `cisave-8vcpu-arm64-ubuntu-2404` | 8 | 32 GB | 200 GB | ARM64 | $0.00444 | $0.266 | 4× | — |
| `cisave-16vcpu-32gb-ubuntu-2404` | 16 | 32 GB | 250 GB | x86_64 | $0.0072 | $0.432 | 8× | — |
| `cisave-16vcpu-32gb-arm64-ubuntu-2404` | 16 | 32 GB | 250 GB | ARM64 | $0.00648 | $0.389 | 8× | — |
| `cisave-16vcpu-ubuntu-2404` | 16 | 64 GB | 300 GB | x86_64 | $0.0090 | $0.540 | 8× | — |
| `cisave-16vcpu-arm64-ubuntu-2404` | 16 | 64 GB | 300 GB | ARM64 | $0.0081 | $0.486 | 8× | — |
| `cisave-32vcpu-64gb-ubuntu-2404` | 32 | 64 GB | 400 GB | x86_64 | $0.0180 | $1.080 | 16× | — |
| `cisave-32vcpu-64gb-arm64-ubuntu-2404` | 32 | 64 GB | 400 GB | ARM64 | $0.0162 | $0.972 | 16× | — |

Los precios por minuto se redondean para mostrarlos; se te cobra la tarifa exacta por segundo. El catálogo actualizado siempre está disponible en la [API REST](api.md) (`GET /api/v1/runners/profiles`) y en la skill `list_runner_profiles` de [A2A](a2a.md).

> La cuota mensual gratuita cubre los tamaños de 1–4 vCPU. Los runners de 8 vCPU o más se facturan desde el primer segundo. Consulta [Facturación](billing.md).

## Cómo elegir el tamaño

- **2 vCPU**: linting, pruebas unitarias, servicios pequeños. La forma más económica de reemplazar `ubuntu-latest`.
- **4 vCPU**: compilaciones y suites de pruebas típicas de aplicaciones. Suele terminar ~2× más rápido que una máquina de 2 núcleos con un costo por job similar.
- **8–32 vCPU**: compilaciones grandes de Rust/C++, monorepos, imágenes Docker y suites de pruebas muy paralelas.
- **ARM64**: compilaciones nativas para servidores ARM y objetivos cercanos a Apple Silicon, con el precio por núcleo más bajo.

<a id="preinstalled-toolchains"></a>
## Toolchains preinstaladas

Todos los runners arrancan desde la misma imagen base de Ubuntu 24.04, así que la mayoría de los workflows funcionan sin pasos de configuración adicionales:

| Ecosistema | Incluye |
|---|---|
| Go | Toolchain de Go |
| Rust | rustup, toolchain stable, cargo |
| JavaScript / TypeScript | Node.js, TypeScript, pnpm, bun |
| PHP | PHP, Composer |
| Python | Python 3, uv |
| C / C++ | GCC, Clang, CMake, build-essential |
| Contenedores | Docker, BuildKit |
| Caché de compilación | sccache |
| Nube | AWS CLI |

Las acciones `actions/setup-*` siguen funcionando si necesitas una versión específica.

## Siguientes pasos

- [Migra tus workflows](migration.md)
- [Acelera con caché](caching.md)
