# REST API

REST API を使えば、スクリプトや CI から CIsave を自動化できます。

- ベース URL: `https://cisave.com/api/v1`
- 形式: JSON
- 認証: `Authorization: Bearer <API token>`

## API トークン

トークンは **コンソール → 設定 → API トークン** で作成します。トークンは一度しか表示されないため、シークレットマネージャーに保存してください。トークンはいつでも失効させられます。

```bash
export CISAVE_TOKEN=...   # your token
export ORG=...            # organization ID, shown in Settings
```

## 主なエンドポイント

### アカウント

| メソッド | パス | 説明 |
|---|---|---|
| GET | `/auth/me` | 現在のユーザーと所属組織 |

### ランナー（公開）

| メソッド | パス | 説明 |
|---|---|---|
| GET | `/runners/profiles` | 料金付きのランナーカタログ |
| POST | `/runners/yaml` | ラベルに対応する `runs-on:` スニペットを生成 |

### ジョブ

| メソッド | パス | 説明 |
|---|---|---|
| GET | `/orgs/{orgID}/jobs` | ジョブ一覧 |
| POST | `/orgs/{orgID}/jobs` | ジョブを実行 |
| GET | `/orgs/{orgID}/jobs/{jobID}` | ジョブの詳細 |
| POST | `/orgs/{orgID}/jobs/{jobID}/cancel` | ジョブをキャンセル |
| POST | `/orgs/{orgID}/jobs/{jobID}/rerun` | ジョブを再実行 |
| GET | `/orgs/{orgID}/jobs/{jobID}/logs/stream` | ライブログ（Server-Sent Events） |

### 概要・ストレージ・請求

| メソッド | パス | 説明 |
|---|---|---|
| GET | `/orgs/{orgID}/overview` | ダッシュボードの概要 |
| GET | `/orgs/{orgID}/storage` | キャッシュストレージの使用量 |
| PUT | `/orgs/{orgID}/storage/policy` | キャッシュ保持ポリシーを更新 |
| GET | `/orgs/{orgID}/billing` | 使用量、無料枠の残り時間、請求額 |
| PUT | `/orgs/{orgID}/billing/limits` | 利用上限とアラートを設定 |
| POST | `/orgs/{orgID}/billing/share-links` | 閲覧専用の共有リンクを作成 |
| GET | `/orgs/{orgID}/billing/export.csv` | 使用量のエクスポート |

### GitHub と移行

| メソッド | パス | 説明 |
|---|---|---|
| GET | `/orgs/{orgID}/github` | GitHub の連携状況 |
| POST | `/orgs/{orgID}/github/migration-preview` | ワークフロー移行のプレビュー |
| POST | `/orgs/{orgID}/github/migration-pr` | 移行用のプルリクエストを作成 |

### トークンと監査

| メソッド | パス | 説明 |
|---|---|---|
| GET | `/orgs/{orgID}/tokens` | API トークン一覧 |
| POST | `/orgs/{orgID}/tokens` | トークンを作成 |
| DELETE | `/orgs/{orgID}/tokens/{tokenID}` | トークンを失効 |
| GET | `/orgs/{orgID}/audit-logs` | 監査ログ |

## 使用例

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

## エラー

エラー時は 2xx 以外のステータスと、`error` メッセージを含む JSON ボディが返されます。`401` はトークンがない、または無効であること、`403` はそのトークンで対象の組織にアクセスできないこと、`429` はリクエストが多すぎるため間隔を空けて再試行すべきことを意味します。

AI エージェントと連携する場合は [A2A プロトコル](a2a.md) をご覧ください。
