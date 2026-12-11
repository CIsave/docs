# Runners

CIsave runs your GitHub Actions jobs on fresh, single-use Ubuntu 24.04 machines. Pick a label, put it in `runs-on:`, and you're done. Every job is billed **per second** — no rounding up to the minute.

## Runner catalog

22 labels across **x86_64** and **ARM64**. ARM64 runners are about 10% cheaper than their x86_64 twins — a great fit for Go, Rust, Node.js and container builds.

"Free-tier multiplier" means how many free minutes one wall-clock minute consumes (the free allowance is measured in 2-vCPU-normalized minutes).

| Label | vCPU | Memory | Disk | Arch | Price / min | Price / hour | Free-tier multiplier | Free tier |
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

Per-minute prices are rounded for display; you are charged the exact per-second rate. The live catalog is always available from the [REST API](api.md) (`GET /api/v1/runners/profiles`) and the [A2A](a2a.md) `list_runner_profiles` skill.

> The free monthly allowance covers the 1–4 vCPU sizes. 8 vCPU and larger runners are billed from the first second. See [Billing](billing.md).

## Choosing a size

- **2 vCPU** — linting, unit tests, small services. The cheapest way to replace `ubuntu-latest`.
- **4 vCPU** — typical app builds and test suites. Usually finishes ~2× faster than a 2-core machine for a similar cost per job.
- **8–32 vCPU** — large Rust/C++ builds, monorepos, Docker image builds, heavy parallel test suites.
- **ARM64** — native builds for ARM servers and Apple-silicon-adjacent targets, and the lowest price per core.

## Preinstalled toolchains

Every runner boots from the same golden Ubuntu 24.04 image, so most workflows run without extra setup steps:

| Ecosystem | Included |
|---|---|
| Go | Go toolchain |
| Rust | rustup, stable toolchain, cargo |
| JavaScript / TypeScript | Node.js, TypeScript, pnpm, bun |
| PHP | PHP, Composer |
| Python | Python 3, uv |
| C / C++ | GCC, Clang, CMake, build-essential |
| Containers | Docker, BuildKit |
| Build caching | sccache |
| Cloud | AWS CLI |

`actions/setup-*` actions still work if you need a specific version.

## Next steps

- [Migrate your workflows](migration.md)
- [Speed up with caching](caching.md)
