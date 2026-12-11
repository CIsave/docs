# ワークフローの移行

CIsave への移行は `runs-on:` を変更するだけです。ワークフローのそれ以外の部分は一切変更する必要がありません。

## 1 行だけの変更

```yaml
# Before
runs-on: ubuntu-latest

# After (x86_64, 4 vCPU)
runs-on: cisave-4vcpu-ubuntu-2404

# Or ARM64 for an extra ~10% savings
runs-on: cisave-4vcpu-arm64-ubuntu-2404
```

すべてのラベルは [ランナー](runners.md) で確認できます。

## マトリックスビルド

両方のアーキテクチャで並行してテストできます。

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

ランナーのサイズをマトリックスの軸にして、速度とコストの最適なバランスを探ることもできます。

## 移行 PR ウィザード（ワンクリック）

ファイルを手作業で編集したくない場合は、コンソールで **GitHub → ワークフローを移行** を開きます。

1. リポジトリを選びます。
2. プレビュー: CIsave が `.github/workflows/` をスキャンし、すべての `runs-on: ubuntu-*` 行について、推奨される CIsave ラベルと月間の推定節約額を表示します。
3. 必要に応じてラベルを調整し、**プルリクエストを作成** をクリックします。

CIsave がリポジトリにプルリクエストを作成します。内容を確認し、CIsave 上で CI を実行してからマージしてください。

## 段階的に移行するコツ

- まずは実行回数の多いワークフロー（プッシュのたびに走るテストなど）1 つから始めると、節約効果をすぐに実感できます。
- macOS や Windows が必要なジョブは GitHub ホストランナーのまま残してください。CIsave のランナーは Ubuntu 24.04 です。
- `services:` コンテナを使うジョブや Docker ビルドは、そのまま動作します。

## 元に戻す

`runs-on:` を `ubuntu-latest` に戻すだけです。ロックインはありません。
