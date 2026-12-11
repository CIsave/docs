# 快速开始

从零到跑通第一个 CIsave 任务，大约只需五分钟，无需绑定信用卡。

## 1. 创建账号

1. 打开 https://cisave.com，点击 **注册**。
2. 使用 **GitHub** 注册（推荐），或使用邮箱和密码注册。
3. 如果使用邮箱注册，请点击验证邮件中的链接。

要激活 **每月 1,500 分钟免费额度**，账号需要 **验证邮箱** 并 **关联 GitHub 账号**。使用 GitHub 登录可一步满足这两个条件。

## 2. 安装 CIsave GitHub App

在控制台（https://cisave.com/zh-CN/dashboard）中打开 **GitHub**，点击 **安装 GitHub App**。选择你的个人账号或某个 GitHub 组织，然后选择全部仓库，或只选择需要加速的仓库。

## 3. 改一行配置

在 `.github/workflows/` 下任意工作流中替换 Runner：

```yaml
jobs:
  build:
-   runs-on: ubuntu-latest
+   runs-on: cisave-4vcpu-ubuntu-2404
    steps:
      - uses: actions/checkout@v4
      - run: make test
```

提交并推送，大功告成——现有的步骤、Action 和密钥都照常可用。

## 4. 查看运行情况

在控制台打开 **任务**，即可查看任务队列、实时日志、运行时长以及每次运行的精确费用。你的工作流也会照常出现在 GitHub 的 **Actions** 标签页中。

## 下一步

- 在 [Runner 规格](runners.md) 中挑选合适的规格。
- 使用 [迁移 PR 向导](migration.md) 一次性迁移多个仓库。
- 在 [账单与计费](billing.md) 中了解免费额度和超额计费规则。
