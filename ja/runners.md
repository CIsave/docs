# ランナー

CIsave は、GitHub Actions のジョブを毎回新しく起動する使い捨ての Ubuntu 24.04 マシンで実行します。ラベルを選んで `runs-on:` に書くだけで準備完了です。すべてのジョブは **1 秒単位** で課金され、分単位の切り上げはありません。

## ランナーカタログ

**x86_64** と **ARM64** で合計 22 種類のラベルを用意しています。ARM64 ランナーは同スペックの x86_64 ランナーより約 10% 安く、Go、Rust、Node.js、コンテナのビルドに最適です。

「無料枠換算倍率」とは、実時間 1 分あたりに消費される無料枠の分数を表します（無料枠は 2 vCPU 換算の分数で計測されます）。

| ラベル | vCPU | メモリ | ディスク | アーキテクチャ | 1分あたり料金 | 1時間あたり料金 | 無料枠換算倍率 | 無料枠 |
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

1 分あたりの料金は表示用に丸めた値で、実際には正確な 1 秒あたりの単価で課金されます。最新のカタログは [REST API](api.md)（`GET /api/v1/runners/profiles`）と [A2A](a2a.md) の `list_runner_profiles` スキルからいつでも取得できます。

> 毎月の無料枠の対象は 1〜4 vCPU のサイズです。8 vCPU 以上のランナーは最初の 1 秒から課金されます。[料金・請求](billing.md) をご覧ください。

## サイズの選び方

- **2 vCPU** — Lint、ユニットテスト、小規模なサービス向け。`ubuntu-latest` を置き換える最も安価な選択肢です。
- **4 vCPU** — 一般的なアプリのビルドやテストスイート向け。2 コアのマシンと比べてジョブあたりのコストはほぼ同じまま、通常は約 2 倍速く完了します。
- **8〜32 vCPU** — 大規模な Rust/C++ ビルド、モノレポ、Docker イメージのビルド、並列度の高いテストスイート向け。
- **ARM64** — ARM サーバーや Apple シリコンに近いターゲット向けのネイティブビルドに。コアあたりの料金も最安です。

<a id="preinstalled-toolchains"></a>
## プリインストール済みツールチェーン

すべてのランナーは同じ Ubuntu 24.04 のゴールデンイメージから起動するため、ほとんどのワークフローは追加のセットアップなしで動作します。

| エコシステム | 含まれるもの |
|---|---|
| Go | Go ツールチェーン |
| Rust | rustup、stable ツールチェーン、cargo |
| JavaScript / TypeScript | Node.js、TypeScript、pnpm、bun |
| PHP | PHP、Composer |
| Python | Python 3、uv |
| C / C++ | GCC、Clang、CMake、build-essential |
| コンテナ | Docker、BuildKit |
| ビルドキャッシュ | sccache |
| クラウド | AWS CLI |

特定のバージョンが必要な場合は、`actions/setup-*` アクションもこれまでどおり使えます。

## 次のステップ

- [ワークフローを移行する](migration.md)
- [キャッシュで高速化する](caching.md)
