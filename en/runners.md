# Runners

CIsave runs your GitHub Actions jobs on fresh, single-use Ubuntu 24.04 machines. Pick a label, put it in `runs-on:`, and you're done. Every job is billed **per second** — no rounding up to the minute.

## Runner catalog

22 labels across **x86_64** and **ARM64**. ARM64 runners are about 20% cheaper than their x86_64 twins — a great fit for Go, Rust, Node.js and container builds.

"Free-tier multiplier" means how many free minutes one wall-clock minute consumes (the free allowance is measured in 2-vCPU-normalized minutes).

| Label | vCPU | Memory | Disk | Arch | Price / min | Price / hour | Free-tier multiplier | Free tier |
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
