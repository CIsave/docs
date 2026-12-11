# 故障排查

## 任务一直卡在 "Waiting for a runner to pick up this job"

- 检查标签拼写是否与 [Runner 规格](runners.md) 中完全一致（例如 `cisave-4vcpu-ubuntu-2404`）。
- 确认该仓库已安装 CIsave GitHub App（**控制台 → GitHub**）。
- 免费层最多同时运行 2 个任务，其余任务会在队列中等待。
- 查看控制台的 **任务** 页面，那里会显示任务未被接受的原因。

## 提示 "Free tier not available" / 任务被拒绝

- 验证邮箱并关联你的 GitHub 账号。
- 8 核及以上 Runner 需要绑定支付方式。
- 本月 1,500 分钟免费额度可能已用完——请查看 **账单**。
- 来自未经批准的公开 Fork 的 Pull Request 不会在免费层运行。
- 无活动记录的新 GitHub 账号可能需要绑定银行卡。

## 任务意外终止

- 免费层任务的时长上限较短；绑卡后任务最长可运行 6 小时。建议显式设置 `timeout-minutes:`。
- 内存不足？请选择内存更大的规格（例如 `cisave-4vcpu-ubuntu-2404` 配备 16 GB）。
- 疑似加密货币挖矿的任务会被自动终止。
- 可能已达到月度消费上限——请查看 **账单 → 限额**。

## 找不到命令

镜像已包含常用工具链（[列表](runners.md#preinstalled-toolchains)）。其他工具请使用对应的 `actions/setup-*` Action，或执行 `sudo apt-get install` 安装。

## ARM64 上的架构错误

`exec format error` 表示在 ARM64 Runner 上运行了 x86_64 二进制文件。请下载 `arm64`/`aarch64` 版本，或为该任务改用 x86_64 标签。

## 缓存未命中

- 缓存键必须完全匹配；可以打印 `hashFiles(...)` 进行排查。
- 长期未使用的缓存会被保留策略清理。参见 [缓存加速](caching.md)。

## API 返回 401 / 403

- 401：Token 缺失、输入有误或已被吊销——请在 **设置 → API Tokens** 中重新创建。
- 403：该 Token 属于其他组织。

## 仍未解决？

请将 **任务** 页面中的任务 ID 发送至 support@cisave.com。
