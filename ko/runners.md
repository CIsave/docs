# 러너

CIsave는 GitHub Actions 작업을 매번 새로 만들어지는 일회용 Ubuntu 24.04 머신에서 실행합니다. 라벨을 골라 `runs-on:`에 넣기만 하면 끝입니다. 모든 작업은 **1초 단위**로 과금되며, 분 단위 올림이 없습니다.

## 러너 카탈로그

**x86_64**와 **ARM64**에 걸쳐 22개 라벨을 제공합니다. ARM64 러너는 같은 사양의 x86_64 러너보다 약 10% 저렴해 Go, Rust, Node.js, 컨테이너 빌드에 특히 잘 맞습니다.

"무료 차감 배수"는 실제 1분 실행 시 무료 시간이 몇 분 차감되는지를 뜻합니다(무료 할당량은 2 vCPU 기준으로 환산한 분 단위로 계산됩니다).

| 라벨 | vCPU | 메모리 | 디스크 | 아키텍처 | 분당 요금 | 시간당 요금 | 무료 차감 배수 | 무료 적용 |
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

분당 요금은 표시용으로 반올림한 값이며, 실제로는 정확한 초당 요금으로 청구됩니다. 최신 카탈로그는 언제든 [REST API](api.md)(`GET /api/v1/runners/profiles`)와 [A2A](a2a.md) `list_runner_profiles` 스킬로 확인할 수 있습니다.

> 월간 무료 할당량은 1–4 vCPU 사양에 적용됩니다. 8 vCPU 이상 러너는 첫 1초부터 과금됩니다. [결제](billing.md)를 참고하세요.

## 사양 고르기

- **2 vCPU** — 린트, 단위 테스트, 소규모 서비스. `ubuntu-latest`를 대체하는 가장 저렴한 선택입니다.
- **4 vCPU** — 일반적인 앱 빌드와 테스트 스위트. 작업당 비용은 비슷하면서 보통 2코어 머신보다 약 2배 빨리 끝납니다.
- **8–32 vCPU** — 대규모 Rust/C++ 빌드, 모노레포, Docker 이미지 빌드, 무거운 병렬 테스트 스위트.
- **ARM64** — ARM 서버 및 Apple Silicon 계열 타깃용 네이티브 빌드, 그리고 코어당 최저가.

<a id="preinstalled-toolchains"></a>
## 사전 설치된 툴체인

모든 러너는 동일한 표준 Ubuntu 24.04 이미지로 부팅되므로, 대부분의 워크플로는 추가 설정 스텝 없이 바로 실행됩니다.

| 생태계 | 포함 항목 |
|---|---|
| Go | Go 툴체인 |
| Rust | rustup, stable 툴체인, cargo |
| JavaScript / TypeScript | Node.js, TypeScript, pnpm, bun |
| PHP | PHP, Composer |
| Python | Python 3, uv |
| C / C++ | GCC, Clang, CMake, build-essential |
| 컨테이너 | Docker, BuildKit |
| 빌드 캐시 | sccache |
| 클라우드 | AWS CLI |

특정 버전이 필요하다면 `actions/setup-*` 액션도 그대로 사용할 수 있습니다.

## 다음 단계

- [워크플로 마이그레이션](migration.md)
- [캐시로 속도 높이기](caching.md)
