# 常见问题

**能省多少钱？**
CIsave Runner 的价格只有 GitHub 托管 Runner 的一小部分，按秒计费而非按分钟取整，ARM64 Runner 还能再省约 10%。可以在 https://cisave.com 上的计算器，或通过 A2A 的 `estimate_cost` 技能（[A2A](a2a.md)）代入你自己的数据测算。

**开始使用需要绑定信用卡吗？**
不需要。验证邮箱并关联 GitHub，即可每月获得 1,500 分钟免费额度。参见 [账单与计费](billing.md)。

**哪些 Runner 适用免费额度？**
1–4 核 Runner。8 核及以上规格需付费。在 4 核 Runner 上运行 1 分钟扣减 2 分钟免费额度。

**需要重写工作流吗？**
不需要——只改 `runs-on:` 即可。参见 [工作流迁移](migration.md)。

**有 macOS 或 Windows Runner 吗？**
目前还没有。CIsave Runner 运行 Ubuntu 24.04，支持 x86_64 与 ARM64。

**`actions/cache` 能用吗？**
能用，而且在 CIsave 上更快，每个组织还享 100 GB 免费存储。参见 [缓存加速](caching.md)。

**有流量费或数据传输费吗？**
没有。流量费 $0。

**可以使用 Docker 和 `services:` 容器吗？**
可以。Docker 与 BuildKit 均已预装。

**我的代码安全吗？**
每个任务都运行在全新的隔离机器上，任务结束后机器即被销毁。参见 [安全](security.md)。

**可以设置预算吗？**
可以——在 **账单 → 限额** 中设置消费上限与告警。

**如何停用？**
把 `runs-on:` 改回去，再卸载 GitHub App 即可。无合约，无绑定。

**AI 智能体能使用 CIsave 吗？**
能，通过 [A2A 协议](a2a.md) 或 [REST API](api.md) 即可。
