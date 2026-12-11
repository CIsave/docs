# 安全

你的代码和密钥，每次都值得一台干净的机器。

## 一次性 Runner

- 每个任务都会获得一台从洁净镜像启动的 **全新机器**。
- 任务结束后，机器即被 **销毁**。文件、凭据、Docker 镜像层、进程——任何东西都不会遗留到下一个任务。
- 机器从不在任务、仓库或客户之间共享。

## 隔离

- 每个 Runner 都是独立的虚拟机，拥有独立的内核、磁盘和网络栈——而不是共享容器。
- 注册到你组织的 Runner 只会接收你组织的任务。

## 密钥

- GitHub Actions 密钥由 GitHub 在任务运行时下发给 Runner，与 GitHub 托管 Runner 完全一致。CIsave 不会存储你的仓库密钥。
- 与往常一样，Actions Runner 会在日志中自动屏蔽密钥。
- 云端部署请使用 GitHub 的 OIDC（`id-token: write`）代替长期密钥——它在 CIsave Runner 上同样可用。

## 缓存数据

缓存按组织隔离，只有你的任务可以读取。参见 [缓存加速](caching.md)。

## 账号与 API 访问

- 使用 GitHub OAuth 登录；CIsave 只申请必需的权限。
- API Token 可在 **设置 → API Tokens** 中即时吊销。
- 银行卡数据由 Stripe 处理，从不经过 CIsave 服务器。
- 重要的账号操作都会记录在 **审计日志** 中。

## 防滥用

自动检测机制会拦截加密货币挖矿等滥用行为，让平台对每个人都保持快速可靠。参见 [账单与计费 → 免费资格与公平使用规则](billing.md#eligibility-and-fair-use)。

## 报告安全漏洞

请发送邮件至 security@cisave.com。我们会尽快响应，并感谢你负责任地披露漏洞。
