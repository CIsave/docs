# 缓存加速

构建提速的关键，在于不做重复的工作。CIsave 让你现有的缓存更快，并为缓存提供充足的空间。

## `actions/cache` 无感加速

继续使用 `actions/cache`、带 `cache: pnpm` 的 `actions/setup-node`、`Swatinem/rust-cache` 等 Action 即可。在 CIsave Runner 上，缓存的保存与恢复会自动由紧邻 Runner 的 CIsave 缓存存储提供服务——**无需修改工作流**。

```yaml
- uses: actions/cache@v4
  with:
    path: ~/.cache/go-build
    key: go-${{ runner.os }}-${{ hashFiles('**/go.sum') }}
```

你可以期待：大型依赖与构建缓存的恢复速度更快，也不再受每个仓库 10 GB 的上限困扰。

## 每个组织 100 GB 免费

- 每个组织（个人账号或 GitHub 组织）均享 **100 GB 免费缓存存储**。
- 超出部分按实际用量计费，**$0.08 / GB / 月**。
- 流量费 **$0**——恢复缓存永远不产生传输费用。

## 内容去重

相同的内容只存储一份。即使多个分支或任务保存了同一份依赖树，也只计算一次存储用量。

## 保留策略

长期未使用的缓存会被自动清理，避免陈旧分支占用你的额度。你可以在控制台的 **存储** 页面查看用量并调整保留策略（也可以调用 `PUT /api/v1/orgs/{orgID}/storage/policy`，参见 [REST API](api.md)）。

## 编译缓存

Runner 预装了 `sccache`。搭配 `actions/cache` 使用，可大幅加速 Rust 与 C/C++ 构建：

```yaml
env:
  RUSTC_WRAPPER: sccache
  SCCACHE_DIR: ~/.cache/sccache
```

另请参阅：[账单与计费](billing.md)，了解存储如何计费。
