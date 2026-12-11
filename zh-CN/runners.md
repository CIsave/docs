# Runner 规格

CIsave 在全新、一次性的 Ubuntu 24.04 机器上运行你的 GitHub Actions 任务。选一个标签填进 `runs-on:`，就完成了。每个任务都 **按秒** 计费——不会向上取整到分钟。

## Runner 规格目录

共 22 个标签，覆盖 **x86_64** 与 **ARM64**。ARM64 Runner 比同规格的 x86_64 便宜约 10%，非常适合 Go、Rust、Node.js 与容器构建。

“免费额度倍率”指实际运行 1 分钟会消耗多少分钟免费额度（免费额度按 2 核等效分钟计算）。

| 标签 | vCPU | 内存 | 磁盘 | 架构 | 每分钟价格 | 每小时价格 | 免费额度倍率 | 免费额度 |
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

每分钟价格为展示用的近似值，实际按精确的每秒单价计费。最新的规格目录可随时通过 [REST API](api.md)（`GET /api/v1/runners/profiles`）及 [A2A](a2a.md) 的 `list_runner_profiles` 技能获取。

> 每月免费额度覆盖 1–4 核规格。8 核及以上 Runner 从第一秒起计费。参见 [账单与计费](billing.md)。

## 如何选择规格

- **2 核**——代码检查、单元测试、小型服务。替换 `ubuntu-latest` 最省钱的选择。
- **4 核**——常规应用构建与测试套件。通常比 2 核机器快约 2 倍，而单次任务成本相近。
- **8–32 核**——大型 Rust/C++ 构建、Monorepo、Docker 镜像构建、高并行测试套件。
- **ARM64**——为 ARM 服务器及与 Apple 芯片相近的目标平台进行原生构建，单核价格最低。

<a id="preinstalled-toolchains"></a>
## 预装工具链

所有 Runner 都基于同一个标准 Ubuntu 24.04 镜像启动，大多数工作流无需额外的安装步骤即可运行：

| 生态 | 已包含 |
|---|---|
| Go | Go 工具链 |
| Rust | rustup、stable 工具链、cargo |
| JavaScript / TypeScript | Node.js、TypeScript、pnpm、bun |
| PHP | PHP、Composer |
| Python | Python 3、uv |
| C / C++ | GCC、Clang、CMake、build-essential |
| 容器 | Docker、BuildKit |
| 构建缓存 | sccache |
| 云 | AWS CLI |

如需特定版本，`actions/setup-*` 系列 Action 依然可用。

## 下一步

- [迁移工作流](migration.md)
- [用缓存加速构建](caching.md)
