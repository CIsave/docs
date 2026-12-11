# Caching

Faster builds come from not doing the same work twice. CIsave makes your existing caches faster and gives you plenty of room for them.

## Transparent `actions/cache` acceleration

Keep using `actions/cache`, `actions/setup-node` with `cache: pnpm`, `Swatinem/rust-cache` and similar actions. On CIsave runners, cache save and restore are automatically served by CIsave's cache storage, close to the runners — **no workflow changes required**.

```yaml
- uses: actions/cache@v4
  with:
    path: ~/.cache/go-build
    key: go-${{ runner.os }}-${{ hashFiles('**/go.sum') }}
```

Results you can expect: faster restores for large dependency and build caches, and no 10 GB per-repo cap getting in the way.

## 100 GB free per organization

- Every organization (personal or GitHub org) gets **100 GB of cache storage free**.
- Above that, storage costs **$0.08 per GB-month**, billed by actual usage.
- **$0 egress** — restoring caches never costs you transfer fees.

## Deduplication

Identical content is stored once. If many branches or jobs save the same dependency tree, it only counts once toward your storage.

## Retention

Caches that haven't been used for a while are cleaned up automatically, so stale branches don't eat your quota. You can review usage and adjust the retention policy under **Storage** in the console (or via `PUT /api/v1/orgs/{orgID}/storage/policy`, see [REST API](api.md)).

## Compiler caches

Runners ship with `sccache`. Combine it with `actions/cache` for big Rust and C/C++ speedups:

```yaml
env:
  RUSTC_WRAPPER: sccache
  SCCACHE_DIR: ~/.cache/sccache
```

See also: [Billing](billing.md) for how storage is charged.
