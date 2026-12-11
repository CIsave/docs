# REST API

通过 REST API，在脚本和 CI 中自动化管理 CIsave。

- Base URL：`https://cisave.com/api/v1`
- 数据格式：JSON
- 认证方式：`Authorization: Bearer <API token>`

## API Token

在 **控制台 → 设置 → API Tokens** 中创建 Token。Token 仅显示一次，请妥善保存到密钥管理工具中。Token 可随时吊销。

```bash
export CISAVE_TOKEN=...   # your token
export ORG=...            # organization ID, shown in Settings
```

## 主要接口

### 账号

| 方法 | 路径 | 说明 |
|---|---|---|
| GET | `/auth/me` | 当前用户及所属组织 |

### Runner（公开）

| 方法 | 路径 | 说明 |
|---|---|---|
| GET | `/runners/profiles` | Runner 规格目录及价格 |
| POST | `/runners/yaml` | 为指定标签生成 `runs-on:` 配置片段 |

### 任务

| 方法 | 路径 | 说明 |
|---|---|---|
| GET | `/orgs/{orgID}/jobs` | 列出任务 |
| POST | `/orgs/{orgID}/jobs` | 触发任务 |
| GET | `/orgs/{orgID}/jobs/{jobID}` | 任务详情 |
| POST | `/orgs/{orgID}/jobs/{jobID}/cancel` | 取消任务 |
| POST | `/orgs/{orgID}/jobs/{jobID}/rerun` | 重新运行任务 |
| GET | `/orgs/{orgID}/jobs/{jobID}/logs/stream` | 实时日志（Server-Sent Events） |

### 总览、存储与账单

| 方法 | 路径 | 说明 |
|---|---|---|
| GET | `/orgs/{orgID}/overview` | 控制台总览数据 |
| GET | `/orgs/{orgID}/storage` | 缓存存储用量 |
| PUT | `/orgs/{orgID}/storage/policy` | 更新缓存保留策略 |
| GET | `/orgs/{orgID}/billing` | 用量、剩余免费分钟数与费用 |
| PUT | `/orgs/{orgID}/billing/limits` | 设置消费上限与告警 |
| POST | `/orgs/{orgID}/billing/share-links` | 创建只读分享链接 |
| GET | `/orgs/{orgID}/billing/export.csv` | 导出用量明细 |

### GitHub 与迁移

| 方法 | 路径 | 说明 |
|---|---|---|
| GET | `/orgs/{orgID}/github` | GitHub 接入状态 |
| POST | `/orgs/{orgID}/github/migration-preview` | 预览工作流迁移 |
| POST | `/orgs/{orgID}/github/migration-pr` | 创建迁移 Pull Request |

### Token 与审计

| 方法 | 路径 | 说明 |
|---|---|---|
| GET | `/orgs/{orgID}/tokens` | 列出 API Token |
| POST | `/orgs/{orgID}/tokens` | 创建 Token |
| DELETE | `/orgs/{orgID}/tokens/{tokenID}` | 吊销 Token |
| GET | `/orgs/{orgID}/audit-logs` | 审计日志 |

## 示例

```bash
# Runner catalog (no token needed)
curl -s https://cisave.com/api/v1/runners/profiles

# Recent jobs
curl -s -H "Authorization: Bearer $CISAVE_TOKEN" \
  https://cisave.com/api/v1/orgs/$ORG/jobs

# Billing summary
curl -s -H "Authorization: Bearer $CISAVE_TOKEN" \
  https://cisave.com/api/v1/orgs/$ORG/billing

# Follow logs live
curl -N -H "Authorization: Bearer $CISAVE_TOKEN" \
  https://cisave.com/api/v1/orgs/$ORG/jobs/$JOB_ID/logs/stream
```

## 错误处理

出错时返回非 2xx 状态码，以及包含 `error` 信息的 JSON 响应体。`401` 表示 Token 缺失或无效；`403` 表示该 Token 无权访问此组织；`429` 表示请求过于频繁，请稍后重试。

想用 AI 智能体来构建？请参阅 [A2A 协议](a2a.md)。
