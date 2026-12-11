# Migrating your workflows

Moving to CIsave is a `runs-on:` change. Nothing else in your workflow needs to change.

## The one-line change

```yaml
# Before
runs-on: ubuntu-latest

# After (x86_64, 4 vCPU)
runs-on: cisave-4vcpu-ubuntu-2404

# Or ARM64 for an extra ~10% savings
runs-on: cisave-4vcpu-arm64-ubuntu-2404
```

See all labels in [Runners](runners.md).

## Matrix builds

Test on both architectures in parallel:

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

Or make the runner size a matrix dimension to find the best balance of speed and cost.

## Migration PR wizard (one click)

Don't want to edit files by hand? In the console go to **GitHub → Migrate workflows**:

1. Pick a repository.
2. Preview: CIsave scans `.github/workflows/` and shows every `runs-on: ubuntu-*` line with the suggested CIsave label and estimated monthly savings.
3. Adjust labels if you like, then click **Create pull request**.

CIsave opens a pull request in your repository. Review it, let CI run on CIsave, and merge.

## Gradual rollout tips

- Start with one busy workflow (tests on every push) to see savings fast.
- Keep jobs that need macOS or Windows on GitHub-hosted runners — CIsave runners are Ubuntu 24.04.
- Jobs with `services:` containers and Docker builds work out of the box.

## Rolling back

Change `runs-on:` back to `ubuntu-latest`. There is no lock-in.
