# 迁移工作流

迁移到 CIsave 只需修改 `runs-on:`，工作流的其他部分无需任何改动。

## 只改一行

```yaml
# Before
runs-on: ubuntu-latest

# After (x86_64, 4 vCPU)
runs-on: cisave-4vcpu-ubuntu-2404

# Or ARM64 for an extra ~20% savings
runs-on: cisave-4vcpu-arm64-ubuntu-2404
```

全部标签请见 [Runner 规格](runners.md)。

## 矩阵构建

在两种架构上并行测试：

```yaml
jobs:
  test:
    strategy:
      matrix:
        runner:
          - cisave-4vcpu-ubuntu-2404
          - cisave-4vcpu-arm64-ubuntu-2404
    runs-on: ${{ matrix.runner }}
    steps:
      - uses: actions/checkout@v4
      - run: go test ./...
```

也可以把 Runner 规格作为矩阵的一个维度，找到速度与成本的最佳平衡点。

## 迁移 PR 向导（一键完成）

不想手动改文件？在控制台中进入 **GitHub → 迁移工作流**：

1. 选择一个仓库。
2. 预览：CIsave 会扫描 `.github/workflows/`，列出每一行 `runs-on: ubuntu-*`，并给出推荐的 CIsave 标签及预计每月节省金额。
3. 按需调整标签，然后点击 **创建 Pull Request**。

CIsave 会在你的仓库中创建一个 Pull Request。审阅后，让 CI 在 CIsave 上跑一遍，再合并即可。

## 渐进式迁移建议

- 先从一个高频工作流（例如每次推送都跑的测试）入手，快速看到节省效果。
- 需要 macOS 或 Windows 的任务请继续使用 GitHub 托管 Runner——CIsave Runner 运行的是 Ubuntu 24.04。
- 使用 `services:` 容器的任务和 Docker 构建开箱即用。

## 回滚

把 `runs-on:` 改回 `ubuntu-latest` 即可，没有任何绑定。
